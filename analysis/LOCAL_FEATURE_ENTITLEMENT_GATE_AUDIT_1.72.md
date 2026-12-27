# Sensor Logger Android 1.72 — local-feature entitlement gate audit

**Scope:** recording admission, stored-recording limits, sensor/Bluetooth selection, local filters/Rule Engine, and local export options.
**Target:** original Android Sensor Logger 1.72 only. No 1.71 offsets or evidence are used.
**Method:** scan the complete reconstructed 1.72 Hermes pseudo-source for executable-looking references to the app's entitlement helpers and local limit fields. This is a navigation/extraction report, not a claim that every keyword hit is an executed feature gate.
**Caution:** reconstructed pseudo-source is not original JavaScript. Line labels are source positions, not raw HBC byte offsets. Check ambiguous branches against raw HBC before treating decompiler register flow as definitive.

- Input: analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz
- Pseudo-source lines: 1,552,155

## 1. Gate-call-site census

The groups below distinguish helper definitions from references/call sites. Function markers are nearby decompiler labels and may describe an enclosing closure rather than the complete logical React component.

### subscriptionNag property references

Matches: 43

#### Hit cluster 1: pseudo-source lines 676544–676544

Nearby function markers: onPress (line 676534)

~~~text
  676537:                             r2 = _closure1_slot5;
  676538:                             r0 = undefined;
  676539:                             r2 = r2.bind(r0)();
  676540:                             r2 = _closure1_slot4;
  676541:                             if(!r2) { _fun26197_ip = 97; continue _fun26197 }
  676542: case 20:
  676543:                             r3 = _closure0_slot31;
  676544:                             r6 = r3.subscriptionNag;
  676545:                             r5 = _closure1_slot1;
  676546:                             r12 = _closure1_slot3;
  676547:                             r2 = _closure0_slot29;
  676548:                             r8 = r2.i18n;
  676549:                             r7 = r8.t;
  676550:                             r3 = 'about.reservedColours';
  676551:                             r10 = r7.bind(r8)(r3);
  676552:                             r8 = r2.i18n;
  676553:                             r7 = r8.t;
~~~

#### Hit cluster 2: pseudo-source lines 1057547–1057547

Nearby function markers: AppIconScreen (line 1057355); onPress (line 1057488); onPress (line 1057535)

~~~text
 1057540:                                 r8 = _closure1_slot1;
 1057541:                                 r0 = undefined;
 1057542:                                 r3 = r3.bind(r0)(r8);
 1057543:                                 r1 = null;
 1057544:                                 if(!(r3 == r1)) { _fun34898_ip = 102; continue _fun34898 }
 1057545: case 33:
 1057546:                                 r3 = _closure0_slot6;
 1057547:                                 r7 = r3.subscriptionNag;
 1057548:                                 r14 = _closure1_slot0;
 1057549:                                 r3 = _closure0_slot4;
 1057550:                                 r10 = r3.i18n;
 1057551:                                 r9 = r10.t;
 1057552:                                 r5 = 'appIconScreen.customIcons';
 1057553:                                 r12 = r9.bind(r10)(r5);
 1057554:                                 r10 = r3.i18n;
 1057555:                                 r9 = r10.t;
 1057556:                                 r3 = 'appIconScreen.customIconsMessage';
~~~

#### Hit cluster 3: pseudo-source lines 1166866–1166866

Nearby function markers: onPress (line 1166830)

~~~text
 1166859:                             r9 = 'You can have at most 4 reminders. If you have needs for more advanced reminder scheduling, please contact me.';
 1166860:                             r8 = 'Too Many Reminders';
 1166861:                             r8 = r10.bind(r13)(r8, r9);
 1166862:                             r2 = false;
 1166863:                             _fun28774_ip = 150; continue _fun28774;
 1166864: case 111:
 1166865:                             r7 = _closure0_slot10;
 1166866:                             r10 = r7.subscriptionNag;
 1166867:                             r14 = true;
 1166868:                             r15 = 'You need to be subscribed to the Pro or Ultimate tier to set up custom reminders.';
 1166869:                             r16 = 'Custom Reminders';
 1166870:                             r17 = function() {
 1166871:                                 r0 = undefined;
 1166872:                                 return r0;
 1166873:                             };
 1166874:                             r20 = undefined;
 1166875:                             r19 = r12;
~~~

#### Hit cluster 4: pseudo-source lines 1167166–1167166

Nearby function markers: setValue (line 1166922); onPress (line 1167037); onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088)

~~~text
 1167159:                                     _closure2_slot3 = r8;
 1167160: case 227: // try_end2
 1167161:                                     r8 = {'value': null, 'done': false};
 1167162:                                     r8[0] = r9;
 1167163:                                     return r8;
 1167164: case 239: // try_start_3
 1167165:                                     r7 = _closure1_slot10;
 1167166:                                     r11 = r7.subscriptionNag;
 1167167:                                     r18 = _closure1_slot0;
 1167168:                                     r14 = true;
 1167169:                                     r15 = 'You need to be subscribed to the Ultimate tier to add a logo to your Study.';
 1167170:                                     r16 = 'Study Logo';
 1167171:                                     r17 = null;
 1167172:                                     r20 = undefined;
 1167173:                                     r19 = r12;
 1167174:                                     r5 = r21[r11](r20, r19, r18, r17, r16, r15, r14);
 1167175:                                     r2 = r6;
~~~

#### Hit cluster 5: pseudo-source lines 1167291–1167291

Nearby function markers: onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088); onChange (line 1167261)

~~~text
 1167284:                             r7 = copyDataProperties(r14, r13);
 1167285:                             r6 = _closure1_slot0;
 1167286:                             r0 = null;
 1167287:                             r4[6] = r0;
 1167288:                             r4 = r5.bind(r1)(r4);
 1167289: case 99:
 1167290:                             r3 = _closure0_slot10;
 1167291:                             r7 = r3.subscriptionNag;
 1167292:                             r13 = _closure1_slot4;
 1167293:                             r12 = _closure1_slot0;
 1167294:                             r8 = true;
 1167295:                             r9 = 'You need to be subscribed to the Ultimate tier to customise your Study identifier.';
 1167296:                             r10 = 'Custom Study Identifier';
 1167297:                             r11 = function() { // Environment: r2
 1167298:                                 r2 = _closure1_slot26;
 1167299:                                 r0 = false;
 1167300:                                 r1 = undefined;
~~~

#### Hit cluster 6: pseudo-source lines 1168368–1168368

Nearby function markers: setSelected (line 1168130); onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
 1168361:                                 r10 = r2.title;
 1168362:                                 r9 = 'Bluetooth';
 1168363:                                 if(!(r10 !== r9)) { _fun35256_ip = 85; continue _fun35256 }
 1168364: case 83:
 1168365:                                 return r0;
 1168366: case 85:
 1168367:                                 r8 = _closure0_slot10;
 1168368:                                 r11 = r8.subscriptionNag;
 1168369:                                 r15 = _closure1_slot0;
 1168370:                                 r12 = 'Upgrade to unlock recording all Bluetooth sensors. Your Study participants will inherit this for free for recordings they perform for your Study.';
 1168371:                                 r13 = 'All Bluetooth Sensors';
 1168372:                                 r14 = function() { // Environment: r4
 1168373:                                     r2 = _closure1_slot5;
 1168374:                                     r0 = undefined;
 1168375:                                     r1 = function(a0) { // Environment: r1
 1168376:                                         r2 = _closure0_slot6;
 1168377:                                         r4 = r2.setSensorEnabled;
~~~

#### Hit cluster 7: pseudo-source lines 1168860–1168860

Nearby function markers: onPress (line 1168789); onSave (line 1168797); questionnaireNag (line 1168858)

~~~text
 1168853:                     r8 = r10.bind(r2)(r9, r8);
 1168854:                     return r8;
 1168855:                 }
 1168856:             };
 1168857:             var _closure0_slot43 = r7;
 1168858:             r7 = function(a0, a1) { // Original name: questionnaireNag, environment: r3
 1168859:                 r2 = _closure0_slot10;
 1168860:                 r7 = r2.subscriptionNag;
 1168861:                 r8 = true;
 1168862:                 r9 = 'You need to be subscribed to set up a questionnaire with more than one question. Different paid tiers have different limits. Tap Upgrade to learn more.';
 1168863:                 r10 = 'Custom Questionnaire';
 1168864:                 r0 = undefined;
 1168865:                 r11 = function() {
 1168866:                     r0 = undefined;
 1168867:                     return r0;
 1168868:                 };
 1168869:                 r12 = a1;
~~~

#### Hit cluster 8: pseudo-source lines 1170686–1170686

Nearby function markers: renderItem (line 1170473); renderSectionFooter (line 1170508); ListFooterComponent (line 1170521); onPress (line 1170568); onPress (line 1170594); onPress (line 1170620)

~~~text
 1170679:                                     r3 = _closure0_slot6;
 1170680:                                     r3 = r3.getSubscription;
 1170681:                                     r5 = r3.bind(r0)(r10);
 1170682:                                     r3 = 'ultimate';
 1170683:                                     if(!(r5 !== r3)) { _fun35273_ip = 255; continue _fun35273 }
 1170684: case 219:
 1170685:                                     r3 = _closure0_slot10;
 1170686:                                     r7 = r3.subscriptionNag;
 1170687:                                     r17 = true;
 1170688:                                     r18 = 'You need to be subscribed to the Ultimate tier to add a logo to your Study. Remove the logo under Customise to continue.';
 1170689:                                     r19 = 'Study Logo';
 1170690:                                     r23 = undefined;
 1170691:                                     r22 = r10;
 1170692:                                     r21 = r9;
 1170693:                                     r20 = null;
 1170694:                                     r3 = r24[r7](r23, r22, r21, r20, r19, r18, r17);
 1170695:                                     return r0;
~~~

#### Hit cluster 9: pseudo-source lines 1170926–1170926

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1170919:                                     r9 = 'pro';
 1170920:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170921: case 912:
 1170922:                                     r9 = 'ultimate';
 1170923:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170924: case 920:
 1170925:                                     r9 = _closure0_slot10;
 1170926:                                     r16 = r9.subscriptionNag;
 1170927:                                     r21 = _closure1_slot0;
 1170928:                                     r17 = true;
 1170929:                                     r18 = 'Selecting a specific storage location is only available with Pro and Ultimate subscriptions.';
 1170930:                                     r19 = 'Storage Location';
 1170931:                                     r20 = function() {
 1170932:                                         r0 = undefined;
 1170933:                                         return r0;
 1170934:                                     };
 1170935:                                     r23 = undefined;
~~~

#### Hit cluster 10: pseudo-source lines 1171234–1171234

Nearby function markers: validateUploadReminders (line 1171212)

~~~text
 1171227:                     if(!(r4 === r3)) { _fun18635_ip = 49; continue _fun18635 }
 1171228: case 45:
 1171229:                     r1 = true;
 1171230:                     return r1;
 1171231: case 49:
 1171232:                     r12 = a2;
 1171233:                     r2 = _closure0_slot10;
 1171234:                     r5 = r2.subscriptionNag;
 1171235:                     r8 = true;
 1171236:                     r9 = 'You need to be subscribed to the Pro or Ultimate tier to set up upload reminders.';
 1171237:                     r10 = 'Upload Reminder';
 1171238:                     r11 = function() {
 1171239:                         r0 = undefined;
 1171240:                         return r0;
 1171241:                     };
 1171242:                     r14 = undefined;
 1171243:                     r13 = r7;
~~~

#### Hit cluster 11: pseudo-source lines 1171287–1171287

Nearby function markers: validateUploadReminders (line 1171212); validateReminders (line 1171250)

~~~text
 1171280:                     r4 = 'Too Many Reminders';
 1171281:                     r4 = r6.bind(r7)(r4, r5);
 1171282:                     r1 = false;
 1171283:                     return r1;
 1171284: case 101:
 1171285:                     r13 = a2;
 1171286:                     r3 = _closure0_slot10;
 1171287:                     r6 = r3.subscriptionNag;
 1171288:                     r9 = true;
 1171289:                     r10 = 'You need to be subscribed to the Pro or Ultimate tier to set up custom reminders.';
 1171290:                     r11 = 'Custom Reminders';
 1171291:                     r12 = /* fn#28800 already emitted */;
 1171292:                     r15 = undefined;
 1171293:                     r14 = r8;
 1171294:                     r3 = r16[r6](r15, r14, r13, r12, r11, r10, r9);
 1171295:                     r1 = false;
 1171296:                     return r1;
~~~

#### Hit cluster 12: pseudo-source lines 1176174–1176174

Nearby function markers: keyExtractor (line 1175981); onDragEnd (line 1175987); OrderCameraLenses (line 1176009); renderItem (line 1176048); keyExtractor (line 1176143); onDragEnd (line 1176153)

~~~text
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
~~~

#### Hit cluster 13: pseudo-source lines 1178007–1178007

Nearby function markers: MqttSubscription (line 1177886); saveTopics (line 1177949); onValueChange (line 1177989)

~~~text
 1178000:                             r10 = _closure1_slot0;
 1178001:                             r11 = r3;
 1178002:                             r7 = copyDataProperties(r12, r11);
 1178003:                             r3['subscribeEnabled'] = r6;
 1178004:                             r0 = undefined;
 1178005:                             r3 = r5.bind(r0)(r4, r3);
 1178006:                             r3 = _closure0_slot28;
 1178007:                             r6 = r3.subscriptionNag;
 1178008:                             r11 = _closure1_slot1;
 1178009:                             r10 = _closure1_slot4;
 1178010:                             r8 = 'Enable MQTT Subscription';
 1178011:                             r9 = function() { // Environment: r2
 1178012:                                 r1 = _closure0_slot26;
 1178013:                                 r3 = r1.setMqtt;
 1178014:                                 r2 = _closure1_slot2;
 1178015:                                 r1 = {};
 1178016:                                 r5 = _closure1_slot0;
~~~

#### Hit cluster 14: pseudo-source lines 1178701–1178701

Nearby function markers: UserIdCallout (line 1178481); MqttSettings (line 1178540); onValueChange (line 1178683)

~~~text
 1178694:                             r10 = _closure1_slot0;
 1178695:                             r11 = r3;
 1178696:                             r7 = copyDataProperties(r12, r11);
 1178697:                             r3['enabled'] = r6;
 1178698:                             r0 = undefined;
 1178699:                             r3 = r5.bind(r0)(r4, r3);
 1178700:                             r3 = _closure0_slot28;
 1178701:                             r6 = r3.subscriptionNag;
 1178702:                             r11 = _closure1_slot1;
 1178703:                             r10 = _closure1_slot3;
 1178704:                             r8 = 'Enable MQTT';
 1178705:                             r9 = function() { // Environment: r2
 1178706:                                 r1 = _closure0_slot26;
 1178707:                                 r3 = r1.setMqtt;
 1178708:                                 r2 = _closure1_slot2;
 1178709:                                 r1 = {};
 1178710:                                 r5 = _closure1_slot0;
~~~

#### Hit cluster 15: pseudo-source lines 1179170–1179170

Nearby function markers: onChange (line 1178924); onSubmit (line 1178971); onSubmit (line 1179027); onSubmit (line 1179050); onChange (line 1179092); onValueChange (line 1179152)

~~~text
 1179163:                             r15 = _closure1_slot0;
 1179164:                             r16 = r4;
 1179165:                             r8 = copyDataProperties(r17, r16);
 1179166:                             r4['skip'] = r7;
 1179167:                             r0 = undefined;
 1179168:                             r4 = r6.bind(r0)(r5, r4);
 1179169:                             r4 = _closure0_slot28;
 1179170:                             r8 = r4.subscriptionNag;
 1179171:                             r7 = _closure1_slot1;
 1179172:                             r15 = _closure1_slot3;
 1179173:                             r4 = _closure0_slot36;
 1179174:                             r10 = r4.i18n;
 1179175:                             r9 = r10.t;
 1179176:                             r5 = 'settings.skipWritingTitle';
 1179177:                             r13 = r9.bind(r10)(r5);
 1179178:                             r10 = r4.i18n;
 1179179:                             r9 = r10.t;
~~~

#### Hit cluster 16: pseudo-source lines 1179268–1179268

Nearby function markers: onSubmit (line 1179027); onSubmit (line 1179050); onChange (line 1179092); onValueChange (line 1179152); setValue (line 1179255)

~~~text
 1179261:                         r15 = r4;
 1179262:                         r7 = copyDataProperties(r16, r15);
 1179263:                         r7 = a0;
 1179264:                         r4['sendPhotos'] = r7;
 1179265:                         r0 = undefined;
 1179266:                         r4 = r6.bind(r0)(r5, r4);
 1179267:                         r4 = _closure0_slot28;
 1179268:                         r7 = r4.subscriptionNag;
 1179269:                         r6 = _closure1_slot1;
 1179270:                         r14 = _closure1_slot3;
 1179271:                         r3 = _closure0_slot36;
 1179272:                         r9 = r3.i18n;
 1179273:                         r8 = r9.t;
 1179274:                         r4 = 'settings.sendPhotos';
 1179275:                         r12 = r8.bind(r9)(r4);
 1179276:                         r9 = r3.i18n;
 1179277:                         r8 = r9.t;
~~~

#### Hit cluster 17: pseudo-source lines 1179415–1179415

Nearby function markers: setValue (line 1179255); NtpTime (line 1179319); setSelectedClock (line 1179395)

~~~text
 1179408:                             r12 = r1;
 1179409:                             r4 = copyDataProperties(r13, r12);
 1179410:                             r0 = true;
 1179411:                             r1['enabled'] = r0;
 1179412:                             r0 = undefined;
 1179413:                             r1 = r2.bind(r0)(r1);
 1179414:                             r2 = _closure0_slot28;
 1179415:                             r7 = r2.subscriptionNag;
 1179416:                             r6 = _closure1_slot4;
 1179417:                             r11 = _closure1_slot3;
 1179418:                             r1 = _closure0_slot36;
 1179419:                             r4 = r1.i18n;
 1179420:                             r2 = r4.t;
 1179421:                             r1 = 'settings.clock.ntpSubscription';
 1179422:                             r8 = r2.bind(r4)(r1);
 1179423:                             r9 = 'NTP Time';
 1179424:                             r10 = function() { // Environment: r3
~~~

#### Hit cluster 18: pseudo-source lines 1179775–1179775

Nearby function markers: ?anon_0_onTest (line 1179526); ?anon_0_onTest (line 1179530); StreamSettings (line 1179674); setValue (line 1179729); setValue (line 1179762)

~~~text
 1179768:                     r15 = r4;
 1179769:                     r7 = copyDataProperties(r16, r15);
 1179770:                     r7 = a0;
 1179771:                     r4['sendPhotos'] = r7;
 1179772:                     r0 = undefined;
 1179773:                     r4 = r6.bind(r0)(r5, r4);
 1179774:                     r4 = _closure0_slot28;
 1179775:                     r7 = r4.subscriptionNag;
 1179776:                     r6 = _closure1_slot0;
 1179777:                     r14 = _closure1_slot2;
 1179778:                     r3 = _closure0_slot36;
 1179779:                     r9 = r3.i18n;
 1179780:                     r8 = r9.t;
 1179781:                     r4 = 'settings.sendPhotos';
 1179782:                     r12 = r8.bind(r9)(r4);
 1179783:                     r9 = r3.i18n;
 1179784:                     r8 = r9.t;
~~~

#### Hit cluster 19: pseudo-source lines 1180210–1180210

Nearby function markers: HttpSettings (line 1180022); onValueChange (line 1180079); onSubmit (line 1180127); onChange (line 1180190)

~~~text
 1180203:                             r6 = copyDataProperties(r12, r11);
 1180204:                             r6 = _closure1_slot5;
 1180205:                             r6 = r6[r7];
 1180206:                             r3['batchPeriod'] = r6;
 1180207:                             r0 = undefined;
 1180208:                             r3 = r5.bind(r0)(r4, r3);
 1180209:                             r3 = _closure0_slot28;
 1180210:                             r6 = r3.subscriptionNag;
 1180211:                             r11 = _closure1_slot1;
 1180212:                             r10 = _closure1_slot3;
 1180213:                             r8 = 'Batch Period';
 1180214:                             r9 = function() { // Environment: r2
 1180215:                                 r1 = _closure0_slot26;
 1180216:                                 r3 = r1.setHttpPush;
 1180217:                                 r2 = _closure1_slot2;
 1180218:                                 r1 = {};
 1180219:                                 r5 = _closure1_slot0;
~~~

#### Hit cluster 20: pseudo-source lines 1180330–1180330

Nearby function markers: onSubmit (line 1180127); onChange (line 1180190); onSubmit (line 1180253); onValueChange (line 1180312)

~~~text
 1180323:                             r15 = _closure1_slot0;
 1180324:                             r16 = r4;
 1180325:                             r8 = copyDataProperties(r17, r16);
 1180326:                             r4['skip'] = r7;
 1180327:                             r0 = undefined;
 1180328:                             r4 = r6.bind(r0)(r5, r4);
 1180329:                             r4 = _closure0_slot28;
 1180330:                             r8 = r4.subscriptionNag;
 1180331:                             r7 = _closure1_slot1;
 1180332:                             r15 = _closure1_slot3;
 1180333:                             r4 = _closure0_slot36;
 1180334:                             r10 = r4.i18n;
 1180335:                             r9 = r10.t;
 1180336:                             r5 = 'settings.skipWritingTitle';
 1180337:                             r13 = r9.bind(r10)(r5);
 1180338:                             r10 = r4.i18n;
 1180339:                             r9 = r10.t;
~~~

#### Hit cluster 21: pseudo-source lines 1180429–1180429

Nearby function markers: onChange (line 1180190); onSubmit (line 1180253); onValueChange (line 1180312); setValue (line 1180416)

~~~text
 1180422:                         r15 = r4;
 1180423:                         r7 = copyDataProperties(r16, r15);
 1180424:                         r7 = a0;
 1180425:                         r4['sendPhotos'] = r7;
 1180426:                         r0 = undefined;
 1180427:                         r4 = r6.bind(r0)(r5, r4);
 1180428:                         r4 = _closure0_slot28;
 1180429:                         r7 = r4.subscriptionNag;
 1180430:                         r6 = _closure1_slot1;
 1180431:                         r14 = _closure1_slot3;
 1180432:                         r3 = _closure0_slot36;
 1180433:                         r9 = r3.i18n;
 1180434:                         r8 = r9.t;
 1180435:                         r4 = 'settings.sendPhotos';
 1180436:                         r12 = r8.bind(r9)(r4);
 1180437:                         r9 = r3.i18n;
 1180438:                         r8 = r9.t;
~~~

#### Hit cluster 22: pseudo-source lines 1183825–1183825

Nearby function markers: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741)

~~~text
 1183818:                                     _closure2_slot1 = r8;
 1183819: case 243: // try_end3
 1183820:                                     r8 = {'value': null, 'done': false};
 1183821:                                     r8[0] = r9;
 1183822:                                     return r8;
 1183823: case 255: // try_start_4
 1183824:                                     r8 = _closure1_slot28;
 1183825:                                     r9 = r8.subscriptionNag;
 1183826:                                     r16 = _closure1_slot0;
 1183827:                                     r7 = _closure1_slot36;
 1183828:                                     r13 = r7.i18n;
 1183829:                                     r12 = r13.t;
 1183830:                                     r7 = 'settings.sectionTitle.pushInterruptions';
 1183831:                                     r14 = r12.bind(r13)(r7);
 1183832:                                     r15 = function() { // Environment: r5
 1183833:                                         r1 = _closure0_slot26;
 1183834:                                         r2 = r1.setPushInterruptions;
~~~

#### Hit cluster 23: pseudo-source lines 1184044–1184044

Nearby function markers: setValue (line 1183978); setValue (line 1184015)

~~~text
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
~~~

#### Hit cluster 24: pseudo-source lines 1184361–1184361

Nearby function markers: setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342)

~~~text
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
~~~

#### Hit cluster 25: pseudo-source lines 1184517–1184517

Nearby function markers: setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488)

~~~text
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
~~~

#### Hit cluster 26: pseudo-source lines 1184598–1184598

Nearby function markers: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563)

~~~text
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
~~~

#### Hit cluster 27: pseudo-source lines 1184673–1184673

Nearby function markers: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644)

~~~text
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
~~~

#### Hit cluster 28: pseudo-source lines 1184794–1184794

Nearby function markers: setValue (line 1184563); setValue (line 1184644); setValue (line 1184758)

~~~text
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
~~~

#### Hit cluster 29: pseudo-source lines 1184955–1184955

Nearby function markers: setValue (line 1184758); setValue (line 1184941)

~~~text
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
~~~

#### Hit cluster 30: pseudo-source lines 1185518–1185518

Nearby function markers: setValue (line 1185279); setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506)

~~~text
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
~~~

#### Hit cluster 31: pseudo-source lines 1185627–1185627

Nearby function markers: setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615)

~~~text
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
~~~

#### Hit cluster 32: pseudo-source lines 1185885–1185885

Nearby function markers: onPress (line 1185671); setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811); setValue (line 1185841)

~~~text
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
~~~

#### Hit cluster 33: pseudo-source lines 1185973–1185973

Nearby function markers: onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931)

~~~text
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
~~~

#### Hit cluster 34: pseudo-source lines 1186136–1186136

Nearby function markers: setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121)

~~~text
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
~~~

#### Hit cluster 35: pseudo-source lines 1186295–1186295

Nearby function markers: onPress (line 1186064); setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227); setValue (line 1186272)

~~~text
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
~~~

#### Hit cluster 36: pseudo-source lines 1186687–1186687

Nearby function markers: setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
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
~~~

#### Hit cluster 37: pseudo-source lines 1345440–1345440

Nearby function markers: onValueChange (line 1345420)

~~~text
 1345433:                             r7 = copyDataProperties(r12, r11);
 1345434:                             r4['enabled'] = r3;
 1345435:                             r0 = undefined;
 1345436:                             r4 = r6.bind(r0)(r5, r4);
 1345437:                             if(!r3) { _fun29790_ip = 93; continue _fun29790 }
 1345438: case 60:
 1345439:                             r3 = _closure0_slot14;
 1345440:                             r6 = r3.subscriptionNag;
 1345441:                             r11 = _closure1_slot0;
 1345442:                             r10 = _closure1_slot3;
 1345443:                             r8 = 'Enable Meshtastic';
 1345444:                             r9 = function() { // Environment: r2
 1345445:                                 r1 = _closure0_slot13;
 1345446:                                 r3 = r1.setMeshtastic;
 1345447:                                 r2 = _closure1_slot1;
 1345448:                                 r1 = {};
 1345449:                                 r5 = _closure1_slot5;
~~~

#### Hit cluster 38: pseudo-source lines 1374210–1374210

Nearby function markers: get (line 1373963); RenderSection (line 1374060); onPress (line 1374174)

~~~text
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
~~~

#### Hit cluster 39: pseudo-source lines 1374412–1374412

Nearby function markers: onPress (line 1374174); onPress (line 1374327)

~~~text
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
~~~

#### Hit cluster 40: pseudo-source lines 1451187–1451187

Nearby function markers: setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171)

~~~text
 1451180:                                     r15[1] = r16;
 1451181:                                     r10[1] = r15;
 1451182:                                     r10 = r13.bind(r14)(r12, r11, r10);
 1451183: case 427:
 1451184:                                     return r1;
 1451185: case 429:
 1451186:                                     r10 = _closure0_slot51;
 1451187:                                     r14 = r10.subscriptionNag;
 1451188:                                     r22 = _closure1_slot0;
 1451189:                                     r10 = _closure0_slot29;
 1451190:                                     r15 = r10.i18n;
 1451191:                                     r12 = r15.t;
 1451192:                                     r11 = 'logger.allBluetoothSensors';
 1451193:                                     r20 = r12.bind(r15)(r11);
 1451194:                                     r15 = r10.i18n;
 1451195:                                     r11 = r15.t;
 1451196:                                     r10 = 'logger.bluetoothUpgradeMessage';
~~~

#### Hit cluster 41: pseudo-source lines 1451221–1451221

Nearby function markers: onPress (line 1451158); onPress (line 1451171)

~~~text
 1451214:                                     };
 1451215:                                     r24 = undefined;
 1451216:                                     r23 = r6;
 1451217:                                     r10 = r25[r14](r24, r23, r22, r21, r20, r19);
 1451218:                                     return r1;
 1451219: case 501:
 1451220:                                     r9 = _closure0_slot51;
 1451221:                                     r12 = r9.subscriptionNag;
 1451222:                                     r22 = _closure1_slot0;
 1451223:                                     r19 = 'Upgrade to unlock more than 5 Bluetooth sensors at once.';
 1451224:                                     r20 = 'Maximum Bluetooth Sensors Reached';
 1451225:                                     r21 = function() { // Environment: r5
 1451226:                                         r2 = _closure1_slot24;
 1451227:                                         r0 = undefined;
 1451228:                                         r1 = function(a0) { // Environment: r1
 1451229:                                             r2 = _closure0_slot38;
 1451230:                                             r4 = r2.setSensorEnabled;
~~~

#### Hit cluster 42: pseudo-source lines 1520390–1520390

Nearby function markers: isAsyncIterable (line 1520173); ensureAsyncIterable (line 1520185); StorageLocationScreen (line 1520217); setSelected (line 1520347)

~~~text
 1520383:                             r1 = undefined;
 1520384:                             r4 = r4.bind(r1)(r5);
 1520385:                             r4 = _closure1_slot1;
 1520386:                             r4 = r4.bind(r1)(r5);
 1520387:                             return r1;
 1520388: case 119:
 1520389:                             r3 = _closure0_slot5;
 1520390:                             r6 = r3.subscriptionNag;
 1520391:                             r12 = _closure1_slot0;
 1520392:                             r8 = true;
 1520393:                             r9 = 'Selecting a specific storage location is only available with Pro and Ultimate subscriptions.';
 1520394:                             r10 = 'Storage Location';
 1520395:                             r11 = function() {
 1520396:                                 r0 = undefined;
 1520397:                                 return r0;
 1520398:                             };
 1520399:                             r14 = undefined;
~~~

#### Hit cluster 43: pseudo-source lines 1526830–1526830

Nearby function markers: RulesEditorScreen (line 1526596)

~~~text
 1526823: case 128:
 1526824:                             r6 = r6.length;
 1526825:                             r5 = r5.freeTierLimits;
 1526826:                             r5 = r5.rules;
 1526827:                             if(!(r6 > r5)) { _fun30933_ip = 193; continue _fun30933 }
 1526828: case 149:
 1526829:                             r5 = _closure0_slot10;
 1526830:                             r7 = r5.subscriptionNag;
 1526831:                             r14 = false;
 1526832:                             r15 = 'Multiple rules are only available to subscribers, either subscribe or delete your existing rule to add a new one';
 1526833:                             r16 = 'Multiple Rules';
 1526834:                             r20 = undefined;
 1526835:                             r19 = r9;
 1526836:                             r18 = r8;
 1526837:                             r17 = null;
 1526838:                             r5 = r21[r7](r20, r19, r18, r17, r16, r15, r14);
 1526839:                             r3 = function(a0) { // Environment: r3
~~~

### getSubscription property references

Matches: 26

#### Hit cluster 1: pseudo-source lines 674374–674374

Nearby function markers: onPress (line 674325); onPress (line 674352)

~~~text
  674367:                             r37[4] = r40;
  674368:                             r37 = r39.bind(r1)(r38, r37);
  674369:                             r36[4] = r37;
  674370:                             r7[1] = r36;
  674371:                             r4 = r35.bind(r1)(r12, r7);
  674372:                             _fun26168_ip = 3697; continue _fun26168;
  674373: case 1451:
  674374:                             r7 = r6.getSubscription;
  674375:                             r12 = r7.bind(r1)(r9);
  674376:                             r7 = 'pro';
  674377:                             if(!(r12 !== r7)) { _fun26168_ip = 1494; continue _fun26168 }
  674378: case 1470:
  674379:                             r6 = r6.getSubscription;
  674380:                             r7 = r6.bind(r1)(r9);
  674381:                             r6 = 'ultimate';
  674382:                             r4 = undefined;
  674383:                             if(!(r7 === r6)) { _fun26168_ip = 3697; continue _fun26168 }
~~~

#### Hit cluster 2: pseudo-source lines 674379–674379

Nearby function markers: onPress (line 674325); onPress (line 674352)

~~~text
  674372:                             _fun26168_ip = 3697; continue _fun26168;
  674373: case 1451:
  674374:                             r7 = r6.getSubscription;
  674375:                             r12 = r7.bind(r1)(r9);
  674376:                             r7 = 'pro';
  674377:                             if(!(r12 !== r7)) { _fun26168_ip = 1494; continue _fun26168 }
  674378: case 1470:
  674379:                             r6 = r6.getSubscription;
  674380:                             r7 = r6.bind(r1)(r9);
  674381:                             r6 = 'ultimate';
  674382:                             r4 = undefined;
  674383:                             if(!(r7 === r6)) { _fun26168_ip = 3697; continue _fun26168 }
  674384: case 1494:
  674385:                             r6 = _closure0_slot34;
  674386:                             r12 = r6.jsx;
  674387:                             r7 = _closure0_slot58;
  674388:                             r6 = {'accentColor': null, 'icon': null, 'text': null, 'subtext': null, 'onPress': null};
~~~

#### Hit cluster 3: pseudo-source lines 674406–674406

Nearby function markers: onPress (line 674325); onPress (line 674352); onPress (line 674404)

~~~text
  674399:                             r37 = r35.i18n;
  674400:                             r36 = r37.t;
  674401:                             r35 = 'about.emailSubtext';
  674402:                             r35 = r36.bind(r37)(r35);
  674403:                             r6[3] = r35;
  674404:                             r34 = function() { // Original name: onPress, environment: r34
  674405:                                 r3 = _closure0_slot30;
  674406:                                 r4 = r3.getSubscription;
  674407:                                 r3 = _closure1_slot1;
  674408:                                 r0 = undefined;
  674409:                                 r3 = r4.bind(r0)(r3);
  674410:                                 var _closure1_slot0 = r3;
  674411:                                 r2 = _closure0_slot64;
  674412:                                 r3 = r2.bind(r0)();
  674413:                                 r2 = r3.then;
  674414:                                 r1 = function(a0) { // Environment: r1
  674415:                                     r3 = _closure0_slot6;
~~~

#### Hit cluster 4: pseudo-source lines 685702–685702

Nearby function markers: SectionHeader (line 685458); getStudyMeta (line 685543); aggregateSamplingDiagnosis (line 685593); subscriptionNag (line 685694)

~~~text
  685695:                 _fun15505: for(var _fun15505_ip = 0; ; ) switch(_fun15505_ip) {
  685696: case 0:
  685697:                     r3 = a1;
  685698:                     var _closure1_slot0 = r3;
  685699:                     r3 = a3;
  685700:                     var _closure1_slot1 = r3;
  685701:                     r5 = _closure0_slot9;
  685702:                     r6 = r5.getSubscription;
  685703:                     r1 = undefined;
  685704:                     r5 = a0;
  685705:                     r6 = r6.bind(r1)(r5);
  685706:                     r2 = null;
  685707:                     if(!(r6 != r2)) { _fun15505_ip = 69; continue _fun15505 }
  685708: case 49:
  685709:                     r5 = a5;
  685710:                     if(!r5) { _fun15505_ip = 192; continue _fun15505 }
  685711: case 58:
~~~

#### Hit cluster 5: pseudo-source lines 1057539–1057539

Nearby function markers: AppIconScreen (line 1057355); onPress (line 1057488); onPress (line 1057535)

~~~text
 1057532:                         r14 = r14.default;
 1057533:                         r14 = r14.grey5;
 1057534:                         r10[2] = r14;
 1057535:                         r13 = function() { // Original name: onPress, environment: r13
 1057536:                             _fun34898: for(var _fun34898_ip = 0; ; ) switch(_fun34898_ip) {
 1057537: case 0:
 1057538:                                 r2 = _closure0_slot5;
 1057539:                                 r3 = r2.getSubscription;
 1057540:                                 r8 = _closure1_slot1;
 1057541:                                 r0 = undefined;
 1057542:                                 r3 = r3.bind(r0)(r8);
 1057543:                                 r1 = null;
 1057544:                                 if(!(r3 == r1)) { _fun34898_ip = 102; continue _fun34898 }
 1057545: case 33:
 1057546:                                 r3 = _closure0_slot6;
 1057547:                                 r7 = r3.subscriptionNag;
 1057548:                                 r14 = _closure1_slot0;
~~~

#### Hit cluster 6: pseudo-source lines 1149798–1149798

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1149791:                     r18 = undefined;
 1149792:                     if(r4) { _fun18514_ip = 1089; continue _fun18514 }
 1149793: case 1083:
 1149794:                     r18 = r21.studyId;
 1149795: case 1089:
 1149796:                     r8 = r18 === r28;
 1149797:                     _closure1_slot36 = r8;
 1149798:                     r15 = r15.getSubscription;
 1149799:                     r18 = r15.bind(r3)(r41);
 1149800:                     r15 = 'ultimate';
 1149801:                     r9 = r18 === r15;
 1149802:                     _closure1_slot37 = r9;
 1149803:                     r15 = _closure0_slot0;
 1149804:                     r15 = r15.useActionSheet;
 1149805:                     r15 = r15.bind(r3)();
 1149806:                     r42 = r15.showActionSheetWithOptions;
 1149807:                     _closure1_slot38 = r42;
~~~

#### Hit cluster 7: pseudo-source lines 1151814–1151814

Nearby function markers: InfoSection (line 1151592); onPress (line 1151660); onSave (line 1151668); ActivationButtons (line 1151713); onPress (line 1151743); onPress (line 1151775); ReactivateStudyButton (line 1151796)

~~~text
 1151807:                     var _closure1_slot2 = r5;
 1151808:                     r3 = r3.navigation;
 1151809:                     var _closure1_slot3 = r3;
 1151810:                     r1 = undefined;
 1151811:                     var _closure1_slot4 = r1;
 1151812:                     var _closure1_slot5 = r1;
 1151813:                     r3 = _closure0_slot17;
 1151814:                     r3 = r3.getSubscription;
 1151815:                     r3 = r3.bind(r1)(r4);
 1151816:                     _closure1_slot4 = r3;
 1151817:                     r3 = _closure0_slot7;
 1151818:                     r4 = r3.default;
 1151819:                     r3 = r4.useState;
 1151820:                     r0 = false;
 1151821:                     r4 = r3.bind(r4)(r0);
 1151822:                     r5 = r4;
 1151823:                     r3 = r5[Symbol.iterator];
~~~

#### Hit cluster 8: pseudo-source lines 1166837–1166837

Nearby function markers: onPress (line 1166830)

~~~text
 1166830:                     r62 = function() { // Original name: onPress, environment: r23
 1166831:                         _fun28774: for(var _fun28774_ip = 0; ; ) switch(_fun28774_ip) {
 1166832: case 0:
 1166833:                             r6 = _closure1_slot25;
 1166834:                             r12 = _closure1_slot4;
 1166835:                             r11 = _closure1_slot0;
 1166836:                             r8 = _closure0_slot6;
 1166837:                             r8 = r8.getSubscription;
 1166838:                             r3 = undefined;
 1166839:                             r9 = r8.bind(r3)(r12);
 1166840:                             r8 = r6.length;
 1166841:                             r0 = 0;
 1166842:                             if(!(r8 > r0)) { _fun28774_ip = 62; continue _fun28774 }
 1166843: case 46:
 1166844:                             r8 = 'ultimate';
 1166845:                             if(!(r9 !== r8)) { _fun28774_ip = 62; continue _fun28774 }
 1166846: case 54:
~~~

#### Hit cluster 9: pseudo-source lines 1167148–1167148

Nearby function markers: setValue (line 1166922); onPress (line 1167037); onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088)

~~~text
 1167141:                                     throw r0;
 1167142: case 151:
 1167143:                                     var _closure2_slot1 = r5;
 1167144:                                     var _closure2_slot0 = r7;
 1167145:                                     r13 = undefined;
 1167146:                                     var _closure3_slot0 = r13;
 1167147:                                     r8 = _closure1_slot6;
 1167148:                                     r8 = r8.getSubscription;
 1167149:                                     r12 = _closure1_slot4;
 1167150:                                     r9 = r8.bind(r13)(r12);
 1167151:                                     r8 = 'ultimate';
 1167152:                                     if(!(r9 === r8)) { _fun37864_ip = 239; continue _fun37864 }
 1167153: case 205:
 1167154:                                     r8 = _closure1_slot26;
 1167155:                                     r9 = r8.bind(r13)();
 1167156:                                     r8 = 1;
 1167157:                                     _closure2_slot2 = r8;
~~~

#### Hit cluster 10: pseudo-source lines 1168092–1168092

Nearby function markers: setValue (line 1167945); onPress (line 1168012); onPress (line 1168031); setValue (line 1168050)

~~~text
 1168085:                     r12 = r17.bind(r2)(r15, r12);
 1168086:                     r11[3] = r12;
 1168087:                     r8[1] = r11;
 1168088:                     r8 = r10.bind(r2)(r9, r8);
 1168089:                     return r8;
 1168090: case 4453:
 1168091:                     r8 = _closure0_slot6;
 1168092:                     r8 = r8.getSubscription;
 1168093:                     r8 = r8.bind(r2)(r33);
 1168094:                     if(!(r8 == r4)) { _fun18629_ip = 4476; continue _fun18629 }
 1168095: case 4472:
 1168096:                     r8 = 'free';
 1168097: case 4476:
 1168098:                     _closure1_slot28 = r8;
 1168099:                     r12 = _closure0_slot19;
 1168100:                     r10 = r12.jsxs;
 1168101:                     r11 = _closure0_slot4;
~~~

#### Hit cluster 11: pseudo-source lines 1168885–1168885

Nearby function markers: onPress (line 1168789); onSave (line 1168797); questionnaireNag (line 1168858); validateQuestionnaire (line 1168876)

~~~text
 1168878: case 0:
 1168879:                     r5 = a0;
 1168880:                     var _closure1_slot0 = r5;
 1168881:                     r4 = a1;
 1168882:                     r0 = undefined;
 1168883:                     r2 = undefined;
 1168884:                     r6 = _closure0_slot6;
 1168885:                     r6 = r6.getSubscription;
 1168886:                     r7 = r6.bind(r0)(r4);
 1168887:                     r6 = null;
 1168888:                     if(!(r7 == r6)) { _fun18631_ip = 56; continue _fun18631 }
 1168889: case 41:
 1168890:                     r8 = r5.length;
 1168891:                     r6 = 1;
 1168892:                     if(!(!(r8 > r6))) { _fun18631_ip = 224; continue _fun18631 }
 1168893: case 56:
 1168894:                     r6 = 'plus';
~~~

#### Hit cluster 12: pseudo-source lines 1170680–1170680

Nearby function markers: renderItem (line 1170473); renderSectionFooter (line 1170508); ListFooterComponent (line 1170521); onPress (line 1170568); onPress (line 1170594); onPress (line 1170620)

~~~text
 1170673:                                     r13 = null;
 1170674:                                     if(!(r3 != r13)) { _fun35273_ip = 255; continue _fun35273 }
 1170675: case 189:
 1170676:                                     r3 = _closure1_slot10;
 1170677:                                     if(r3) { _fun35273_ip = 255; continue _fun35273 }
 1170678: case 196:
 1170679:                                     r3 = _closure0_slot6;
 1170680:                                     r3 = r3.getSubscription;
 1170681:                                     r5 = r3.bind(r0)(r10);
 1170682:                                     r3 = 'ultimate';
 1170683:                                     if(!(r5 !== r3)) { _fun35273_ip = 255; continue _fun35273 }
 1170684: case 219:
 1170685:                                     r3 = _closure0_slot10;
 1170686:                                     r7 = r3.subscriptionNag;
 1170687:                                     r17 = true;
 1170688:                                     r18 = 'You need to be subscribed to the Ultimate tier to add a logo to your Study. Remove the logo under Customise to continue.';
 1170689:                                     r19 = 'Study Logo';
~~~

#### Hit cluster 13: pseudo-source lines 1170914–1170914

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1170907: case 866:
 1170908:                                     if(r6) { _fun35273_ip = 960; continue _fun35273 }
 1170909: case 869:
 1170910:                                     r12 = r10.deliveryMechanism;
 1170911:                                     r9 = 'Sensor Logger Cloud';
 1170912:                                     if(!(r12 === r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170913: case 883:
 1170914:                                     r9 = r5.getSubscription;
 1170915:                                     r12 = r9.bind(r0)(r7);
 1170916:                                     r9 = r10.storageRegion;
 1170917:                                     if(!(r9 != r13)) { _fun35273_ip = 960; continue _fun35273 }
 1170918: case 904:
 1170919:                                     r9 = 'pro';
 1170920:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170921: case 912:
 1170922:                                     r9 = 'ultimate';
 1170923:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
~~~

#### Hit cluster 14: pseudo-source lines 1171217–1171217

Nearby function markers: validateUploadReminders (line 1171212)

~~~text
 1171210:             };
 1171211:             var _closure0_slot48 = r7;
 1171212:             r7 = function(a0, a1, a2) { // Original name: validateUploadReminders, environment: r3
 1171213:                 _fun18635: for(var _fun18635_ip = 0; ; ) switch(_fun18635_ip) {
 1171214: case 0:
 1171215:                     r7 = a1;
 1171216:                     r3 = _closure0_slot6;
 1171217:                     r3 = r3.getSubscription;
 1171218:                     r0 = undefined;
 1171219:                     r4 = r3.bind(r0)(r7);
 1171220:                     r3 = a0;
 1171221:                     if(!r3) { _fun18635_ip = 45; continue _fun18635 }
 1171222: case 29:
 1171223:                     r3 = 'ultimate';
 1171224:                     if(!(r4 !== r3)) { _fun18635_ip = 45; continue _fun18635 }
 1171225: case 37:
 1171226:                     r3 = 'pro';
~~~

#### Hit cluster 15: pseudo-source lines 1171256–1171256

Nearby function markers: validateUploadReminders (line 1171212); validateReminders (line 1171250)

~~~text
 1171249:             var _closure0_slot49 = r7;
 1171250:             r7 = function(a0, a1, a2) { // Original name: validateReminders, environment: r3
 1171251:                 _fun18636: for(var _fun18636_ip = 0; ; ) switch(_fun18636_ip) {
 1171252: case 0:
 1171253:                     r4 = a0;
 1171254:                     r8 = a1;
 1171255:                     r5 = _closure0_slot6;
 1171256:                     r5 = r5.getSubscription;
 1171257:                     r2 = undefined;
 1171258:                     r6 = r5.bind(r2)(r8);
 1171259:                     r5 = r4.length;
 1171260:                     r0 = 0;
 1171261:                     if(!(r5 > r0)) { _fun18636_ip = 53; continue _fun18636 }
 1171262: case 37:
 1171263:                     r5 = 'ultimate';
 1171264:                     if(!(r6 !== r5)) { _fun18636_ip = 53; continue _fun18636 }
 1171265: case 45:
~~~

#### Hit cluster 16: pseudo-source lines 1177313–1177313

Nearby function markers: onChange (line 1177100); onPress (line 1177170); onPress (line 1177202); onPress (line 1177217); GlobalSensorSettings (line 1177251)

~~~text
 1177306:                     r16 = r6.hintMessage;
 1177307:                     _closure1_slot5 = r16;
 1177308:                     r6 = r6.isInStudy;
 1177309:                     _closure1_slot6 = r6;
 1177310:                     r6 = r3.getAccentColor;
 1177311:                     r15 = r6.bind(r0)(r5);
 1177312:                     _closure1_slot7 = r15;
 1177313:                     r3 = r3.getSubscription;
 1177314:                     r3 = r3.bind(r0)(r5);
 1177315:                     _closure1_slot8 = r3;
 1177316:                     r1 = null;
 1177317:                     r2 = r4 == r1;
 1177318:                     r5 = undefined;
 1177319:                     if(r2) { _fun18708_ip = 248; continue _fun18708 }
 1177320: case 228:
 1177321:                     r3 = r4.params;
 1177322:                     r2 = r3 == r1;
~~~

#### Hit cluster 17: pseudo-source lines 1180040–1180040

Nearby function markers: ManageStreams (line 1179818); refresh (line 1179903); StreamTips (line 1179948); HttpSettings (line 1180022)

~~~text
 1180033:                     r27 = r3.navigation;
 1180034:                     var _closure1_slot3 = r27;
 1180035:                     r12 = r3.isInStudy;
 1180036:                     var _closure1_slot4 = r12;
 1180037:                     r1 = undefined;
 1180038:                     var _closure1_slot5 = r1;
 1180039:                     r3 = _closure0_slot26;
 1180040:                     r3 = r3.getSubscription;
 1180041:                     r26 = r3.bind(r1)(r4);
 1180042:                     r21 = [100, 200, 1000, 5000];
 1180043:                     _closure1_slot5 = r21;
 1180044:                     r20 = r15.batchPeriod;
 1180045:                     r8 = _closure0_slot42;
 1180046:                     r5 = r8.jsxs;
 1180047:                     r4 = r8.Fragment;
 1180048:                     r10 = r8.jsx;
 1180049:                     r9 = _closure0_slot6;
~~~

#### Hit cluster 18: pseudo-source lines 1181722–1181722

Nearby function markers: RenderSectionInternal (line 1181634)

~~~text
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
~~~

#### Hit cluster 19: pseudo-source lines 1183806–1183806

Nearby function markers: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741)

~~~text
 1183799:                                     r17 = r8;
 1183800:                                     r11 = copyDataProperties(r18, r17);
 1183801:                                     r11 = true;
 1183802:                                     r8['notify'] = r11;
 1183803:                                     r11 = undefined;
 1183804:                                     r8 = r10.bind(r11)(r9, r8);
 1183805:                                     r8 = _closure1_slot26;
 1183806:                                     r8 = r8.getSubscription;
 1183807:                                     r10 = _closure1_slot4;
 1183808:                                     r9 = r8.bind(r11)(r10);
 1183809:                                     r8 = null;
 1183810:                                     if(!(r9 != r8)) { _fun37882_ip = 255; continue _fun37882 }
 1183811: case 215:
 1183812:                                     r8 = _closure1_slot22;
 1183813:                                     r8 = r8.requestNotificationPermissionsIfNecessary;
 1183814:                                     r9 = r8.bind(r11)();
 1183815:                                     r8 = 1;
~~~

#### Hit cluster 20: pseudo-source lines 1374084–1374084

Nearby function markers: get (line 1373933); get (line 1373943); get (line 1373953); get (line 1373963); RenderSection (line 1374060)

~~~text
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
~~~

#### Hit cluster 21: pseudo-source lines 1374614–1374614

Nearby function markers: AggregationOptions (line 1374464); onPress (line 1374479); SectionHeader (line 1374604)

~~~text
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
~~~

#### Hit cluster 22: pseudo-source lines 1442342–1442342

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1442335:                                 return r0;
 1442336:                             };
 1442337:                             r58 = r59.bind(r60)(r58);
 1442338: case 3788:
 1442339:                             r58 = _closure1_slot19;
 1442340:                             r60 = _closure1_slot20;
 1442341:                             r59 = _env_r60_slot38;
 1442342:                             r61 = r59.getSubscription;
 1442343:                             r59 = _closure0_slot1;
 1442344:                             r59 = r61.bind(r55)(r59);
 1442345:                             _closure0_slot37 = r59;
 1442346:                             r59 = _env_r60_slot38;
 1442347:                             r61 = r59.getCustomerId;
 1442348:                             r59 = _closure0_slot1;
 1442349:                             r59 = r61.bind(r55)(r59);
 1442350:                             _closure0_slot38 = r59;
 1442351:                             r59 = _env_r60_slot38;
~~~

#### Hit cluster 23: pseudo-source lines 1453244–1453244

Nearby function markers: CounterButton (line 1453026); allowToRecord (line 1453239)

~~~text
 1453237:             };
 1453238:             var _closure0_slot174 = r7;
 1453239:             r7 = function(a0) { // Original name: allowToRecord, environment: r6
 1453240:                 _fun21635: for(var _fun21635_ip = 0; ; ) switch(_fun21635_ip) {
 1453241: case 0:
 1453242:                     r7 = a0;
 1453243:                     r6 = _closure0_slot38;
 1453244:                     r4 = r6.getSubscription;
 1453245:                     r2 = undefined;
 1453246:                     r5 = r4.bind(r2)(r7);
 1453247:                     r4 = r7.recordings;
 1453248:                     r6 = r6.getActiveStudy;
 1453249:                     r7 = r6.bind(r2)(r7);
 1453250:                     r1 = null;
 1453251:                     r3 = r7 == r1;
 1453252:                     r6 = undefined;
 1453253:                     if(r3) { _fun21635_ip = 56; continue _fun21635 }
~~~

#### Hit cluster 24: pseudo-source lines 1475925–1475925

Nearby function markers: headerRight (line 1475773); onPress (line 1475783)

~~~text
 1475918:                     r2 = r12 == r2;
 1475919:                     r9 = undefined;
 1475920:                     if(r2) { _fun21821_ip = 693; continue _fun21821 }
 1475921: case 687:
 1475922:                     r9 = r12.productIdentifier;
 1475923: case 693:
 1475924:                     _closure1_slot12 = r9;
 1475925:                     r5 = r5.getSubscription;
 1475926:                     r5 = r5.bind(r0)(r6);
 1475927:                     _closure1_slot13 = r5;
 1475928:                     r5 = _closure0_slot18;
 1475929:                     r6 = r5.jsx;
 1475930:                     if(r4) { _fun21821_ip = 833; continue _fun21821 }
 1475931: case 724:
 1475932:                     r4 = _closure0_slot7;
 1475933:                     r5 = r4.SectionList;
 1475934:                     r4 = {'automaticallyAdjustsScrollIndicatorInsets': false, 'style': null, 'contentContainerStyle': null, 'sections': null, 'keyExtractor': null, 'initialNumToRender': 20, 'renderItem': null, 'renderSectionHeader': null, 'renderSectionFooter': null, 'stickySectionHeadersEnabled': true, 'ListFooterComponent': null};
~~~

#### Hit cluster 25: pseudo-source lines 1520372–1520372

Nearby function markers: isAsyncIterable (line 1520173); ensureAsyncIterable (line 1520185); StorageLocationScreen (line 1520217); setSelected (line 1520347)

~~~text
 1520365:                             if(!r2) { _fun30864_ip = 53; continue _fun30864 }
 1520366: case 48:
 1520367:                             r5 = r2.value;
 1520368: case 53:
 1520369:                             if(!(r5 !== r0)) { _fun30864_ip = 97; continue _fun30864 }
 1520370: case 60:
 1520371:                             r4 = _closure0_slot4;
 1520372:                             r4 = r4.getSubscription;
 1520373:                             r7 = _closure1_slot2;
 1520374:                             r0 = undefined;
 1520375:                             r6 = r4.bind(r0)(r7);
 1520376:                             r4 = 'pro';
 1520377:                             if(!(r6 !== r4)) { _fun30864_ip = 97; continue _fun30864 }
 1520378: case 89:
 1520379:                             r4 = 'ultimate';
 1520380:                             if(!(r6 === r4)) { _fun30864_ip = 119; continue _fun30864 }
 1520381: case 97:
~~~

#### Hit cluster 26: pseudo-source lines 1526818–1526818

Nearby function markers: RulesEditorScreen (line 1526596)

~~~text
 1526811:                                 return r2;
 1526812:                             };
 1526813:                             r7 = r4.bind(r0)(r7);
 1526814: case 102:
 1526815:                             if(r5) { _fun30933_ip = 193; continue _fun30933 }
 1526816: case 105:
 1526817:                             r5 = _closure0_slot11;
 1526818:                             r7 = r5.getSubscription;
 1526819:                             r0 = undefined;
 1526820:                             r7 = r7.bind(r0)(r9);
 1526821:                             r1 = null;
 1526822:                             if(!(r7 == r1)) { _fun30933_ip = 193; continue _fun30933 }
 1526823: case 128:
 1526824:                             r6 = r6.length;
 1526825:                             r5 = r5.freeTierLimits;
 1526826:                             r5 = r5.rules;
 1526827:                             if(!(r6 > r5)) { _fun30933_ip = 193; continue _fun30933 }
~~~

### isPaidSubscriber property references

Matches: 1

#### Hit cluster 1: pseudo-source lines 696000–696000

Nearby function markers: ?anon_0_onPress (line 695752); promptNotificationsForConfig (line 695939); ?anon_0_promptNotificationsForConfig (line 695945); ?anon_0_promptNotificationsForConfig (line 695953)

~~~text
  695993: case 115:
  695994:                             r12 = _closure1_slot0;
  695995:                             r10 = _closure1_slot1;
  695996:                             r9 = _closure0_slot2;
  695997:                             r11 = r9.decodeConfig;
  695998:                             r8 = undefined;
  695999:                             r11 = r11.bind(r8)(r12);
  696000:                             r9 = r9.isPaidSubscriber;
  696001:                             r9 = r9.bind(r8)(r10);
  696002:                             r10 = r11;
  696003:                             if(r9) { _fun32923_ip = 181; continue _fun32923 }
  696004: case 160:
  696005:                             r9 = {};
  696006:                             r14 = r9;
  696007:                             r13 = r11;
  696008:                             r11 = copyDataProperties(r15, r14);
  696009:                             r9['pushInterruptions'] = r8;
~~~

### freeTierLimits property references

Matches: 3

#### Hit cluster 1: pseudo-source lines 1182361–1182361

Nearby function markers: setDialog (line 1182208); onSubmit (line 1182221); onPress (line 1182352)

~~~text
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
~~~

#### Hit cluster 2: pseudo-source lines 1526825–1526825

Nearby function markers: RulesEditorScreen (line 1526596)

~~~text
 1526818:                             r7 = r5.getSubscription;
 1526819:                             r0 = undefined;
 1526820:                             r7 = r7.bind(r0)(r9);
 1526821:                             r1 = null;
 1526822:                             if(!(r7 == r1)) { _fun30933_ip = 193; continue _fun30933 }
 1526823: case 128:
 1526824:                             r6 = r6.length;
 1526825:                             r5 = r5.freeTierLimits;
 1526826:                             r5 = r5.rules;
 1526827:                             if(!(r6 > r5)) { _fun30933_ip = 193; continue _fun30933 }
 1526828: case 149:
 1526829:                             r5 = _closure0_slot10;
 1526830:                             r7 = r5.subscriptionNag;
 1526831:                             r14 = false;
 1526832:                             r15 = 'Multiple rules are only available to subscribers, either subscribe or delete your existing rule to add a new one';
 1526833:                             r16 = 'Multiple Rules';
 1526834:                             r20 = undefined;
~~~

#### Hit cluster 3: pseudo-source lines 1526843–1526843

Nearby function markers: RulesEditorScreen (line 1526596)

~~~text
 1526836:                             r18 = r8;
 1526837:                             r17 = null;
 1526838:                             r5 = r21[r7](r20, r19, r18, r17, r16, r15, r14);
 1526839:                             r3 = function(a0) { // Environment: r3
 1526840:                                 r3 = a0;
 1526841:                                 r2 = r3.slice;
 1526842:                                 r1 = _closure0_slot11;
 1526843:                                 r1 = r1.freeTierLimits;
 1526844:                                 r1 = r1.rules;
 1526845:                                 r0 = 0;
 1526846:                                 r1 = r2.bind(r3)(r0, r1);
 1526847:                                 return r1;
 1526848:                             };
 1526849:                             r3 = r4.bind(r0)(r3);
 1526850: case 193:
 1526851:                             r0 = undefined;
 1526852:                             return r0;
~~~

### Recording-limit symbols and strings

Matches: 15

#### Hit cluster 1: pseudo-source lines 565330–565330

Nearby function markers: get (line 565099); get (line 565137); addLocaleListener (line 565144); addCalendarListener (line 565153); removeSubscription (line 565163); get (line 565197); get (line 565207)

~~~text
  565323:         r2[14] = r1;
  565324:         r1 = {'sectionCustomise': 'Customise', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Resources', 'sectionReferences': 'References', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Colours', 'subscribe': 'Subscribe', 'subscribeSubtext': 'Additional paid features', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'For Studies, Stories & Backup', 'appIcon': 'App Icon', 'appIconSubtext': 'Change the Icon', 'language': 'Language', 'languageSubtext': 'Change the Language', 'helpMe': 'Help Me!', 'helpSubtext': 'Useful documentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Help improve Sensor Logger', 'resources': 'Resources', 'resourcesSubtext': 'Tutorials & sample code', 'whatsNew': "What's New", 'whatsNewSubtext': 'Release notes', 'healthCheck': 'Health Check', 'healthCheckSubtext': 'Diagnose Recording Issues', 'privacy': 'Privacy', 'privacy
  565325:         r2[15] = r1;
  565326:         r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'samples': 'Samples', 'connectingDevice': 'Connecting to device for additional data.', 'totalAccelerationWarning': 'Sensor Logger is showing total acceleration (including gravity) as your device lacks the sensors to record acceleration without gravity.', 'compassCalibrationWarning': "Both 'Compass Calibration' and 'Motion Calibration & Distance' need to be enabled in Settings > Privacy & Security > Location Services > System Services, else data will be reported as 0 or files will be empty.", 'latestReadings': 'Latest Readings', 'waitingForSensor': 'Waiting to receive data from sensor...', 'liveReadings':
  565327:         r2[16] = r1;
  565328:         r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Sampling at 1:%{stride}.', 'samplingCutOff': 'Showing first %{percent}% of data.', 'samplingCutOffThinned': 'Showing first %{percent}% of data. Sampling at 1:%{stride}.', 'samplingInfoTitle': 'Sampled data', 'samplingInfo': 'To keep plotting fast, the plot shows 1 in every %{stride} samples. Export the recording to get every sample.', 'samplingLoadAll': 'Tap to load all.', 'samplingMetricsFootnote': 'These metrics are calculated from the samples shown.', 'exportPlot': 'Export Plot', 'secondsElapsed': 'Seconds Elapsed', 'buildDashboard': 'Build Dashboard', 'stopPlaying': 'Stop Playing', 'startPlaying': 'Start Playing', 'noImages': 'No Images', 'noImage
  565329:         r2[17] = r1;
  565330:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Loc
  565331:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565332:         r1[93] = r3;
  565333:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565334:         r1[94] = r3;
  565335:         r2[18] = r1;
  565336:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards y
  565337:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565338:         r1[12] = r3;
  565339:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'strea
~~~

#### Hit cluster 2: pseudo-source lines 565611–565611

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565604:         r3 = {'newest': 'Más Reciente', 'oldest': 'Más Antiguo', 'longestDuration': 'Mayor Duración', 'shortestDuration': 'Menor Duración', 'nameAZ': 'Nombre (A-Z)', 'nameZA': 'Nombre (Z-A)'};
  565605:         r1[15] = r3;
  565606:         r2[14] = r1;
  565607:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Mejoras', 'sectionResources': 'Recursos', 'sectionReferences': 'Referencias', 'sectionSupport': 'Soporte', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Colores', 'subscribe': 'Suscripción', 'subscribeSubtext': 'Funciones premium', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudios, Historias y Respaldo', 'appIcon': 'Icono de la app', 'appIconSubtext': 'Cambiar el Icono', 'helpMe': 'Ayuda', 'helpSubtext': 'Documentación útil', 'feedback': 'Comentarios', 'feedbackSubtext': 'Ayuda a mejorar Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriales y código', 'whatsNew': 'Novedades', 'whatsNewSubtext': 'Notas de la versión', 'privacy': 'Privacidad', 'privacySubtext': 'tldr: Tus datos son privados', 'terms': 'Términos del Servicio', 'termsSubtext': 'tldr: La letra pequeña', 'aboutItem': 'Ac
  565608:         r2[15] = r1;
  565609:         r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar Datos', 'samples': 'Muestras', 'connectingDevice': 'Conectando al dispositivo para datos adicionales.', 'totalAccelerationWarning': 'Sensor Logger muestra aceleración total (incluida gravedad) ya que tu dispositivo carece de sensores para aceleración sin gravedad.', 'compassCalibrationWarning': "'Calibración de Brújula' y 'Calibración de Movimiento y Distancia' deben estar habilitadas en Ajustes > Privacidad > Servicios de Ubicación > Servicios del Sistema, sino se reportarán como 0 o los archivos estarán vacíos.", 'latestReadings': 'Últimas Lecturas', 'waitingForSensor': 'Esperando datos del sensor...', 'liveReadings': '
  565610:         r2[16] = r1;
  565611:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'l
  565612:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565613:         r1[93] = r3;
  565614:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565615:         r1[94] = r3;
  565616:         r2[17] = r1;
  565617:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enl
  565618:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565619:         r1[12] = r3;
  565620:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips':
~~~

#### Hit cluster 3: pseudo-source lines 565896–565896

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565889:         r2[14] = r1;
  565890:         r1 = {'sectionCustomise': '自定义', 'sectionUpgrades': '升级', 'sectionResources': '资源', 'sectionReferences': '参考', 'sectionSupport': '支持', 'sectionInfo': '信息', 'theme': '主题', 'colours': '颜色', 'subscribe': '订阅', 'subscribeSubtext': '付费功能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '用于研究、故事和备份', 'appIcon': '应用图标', 'appIconSubtext': '更改图标', 'language': '语言', 'languageSubtext': '更改语言', 'helpMe': '帮助！', 'helpSubtext': '有用的文档', 'feedback': '反馈', 'feedbackSubtext': '帮助改进 Sensor Logger', 'resources': '资源', 'resourcesSubtext': '教程和示例代码', 'whatsNew': '新功能', 'whatsNewSubtext': '版本说明', 'privacy': '隐私', 'privacySubtext': '简而言之：您的数据是私密的', 'terms': '服务条款', 'termsSubtext': '简而言之：细则', 'aboutItem': '关于', 'aboutSubtext': 'Sensor Logger 网站', 'loggerLabsSubtext': '探索其他应用', 'unitReference': '单位参考', 'unitSubtext': '单位指南', 'coordinateReference': '坐标参考', 'coordinateSubtext': '轴定义指南', 'samplingReference
  565891:         r2[15] = r1;
  565892:         r1 = {'waitingForData': '等待数据', 'waitingForDataSubtitle': '等待传感器报告数值。', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'selectData': '选择数据', 'samples': '样本', 'connectingDevice': '正在连接设备以获取额外数据。', 'totalAccelerationWarning': 'Sensor Logger显示总加速度（包括重力），因为您的设备缺少记录不含重力加速度的传感器。', 'compassCalibrationWarning': '需要在"设置">"隐私与安全">"定位服务">"系统服务"中启用"指南针校准"和"运动校准与距离"，否则数据将报告为0或文件将为空。', 'latestReadings': '最新读数', 'waitingForSensor': '等待传感器数据...', 'liveReadings': '此传感器的实时读数。', 'decodedData': '解码数据', 'waitingForAdditional': '等待额外数据...', 'decodedInfo': '已解码信息。点击复制。', 'deviceInformation': '设备信息', 'deviceInformationDescription': '从已连接的设备读取。', 'sensorInformation': '传感器信息', 'sensorInfoDescription': '设备制造商提供的传感器信息。点击复制。', 'bluetoothResources': '蓝牙资源', 'analysisResources': '分析资源', 'cameraPermission': '等待相机。如果问题持续，请在设置中检查 Sensor Logger 的相机权限。', 'instantaneous': '瞬时', 'rollingA
  565893:         r2[16] = r1;
  565894:         r1 = {'annotationHint': '要在记录过程中添加注释，请点击日志屏幕上的铅笔图标。按住可控制持续时间。', 'loadingData': '正在加载 %{progress}%', 'samplingThinned': '显示全部数据。抽样 1:%{stride}。', 'samplingCutOff': '显示数据的前 %{percent}%。', 'samplingCutOffThinned': '显示数据的前 %{percent}%。抽样 1:%{stride}。', 'samplingInfoTitle': '抽样数据', 'samplingInfo': '为保持绘图流畅，图表每 %{stride} 个样本显示 1 个。导出记录即可获取全部样本。', 'samplingLoadAll': '点击加载全部。', 'samplingMetricsFootnote': '这些指标基于所显示的样本计算。', 'exportPlot': '导出图表', 'secondsElapsed': '经过秒数', 'buildDashboard': '构建故事', 'stopPlaying': '停止播放', 'startPlaying': '开始播放', 'noImages': '无图片', 'noImagesSubtitle': '此次记录期间未拍摄任何图片。要拍摄图片，相机取景框必须在屏幕上可见且手机屏幕必须开启。', 'tapToExpand': '点击图片展开', 'showingFiles': '显示 %{count} 个文件', 'imageN': '图片 %{n}', 'noData': '无数据', 'noMqttData': '此次记录期间未收到 MQTT 消息，可能是因为未发送消息或无法连接到代理。', 'noSensorData': '此传感器未报告任何数据。可能是因为缺少传感器权限或采样频率过低。', 'noSensorDataExtended': '此传感器未报告任何数据。可能是因为缺少权限、采样频率过低或此设备不支持该
  565895:         r2[17] = r1;
  565896:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording
  565897:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565898:         r1[93] = r3;
  565899:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565900:         r1[94] = r3;
  565901:         r2[18] = r1;
  565902:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null,
  565903:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565904:         r1[12] = r3;
  565905:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
~~~

#### Hit cluster 4: pseudo-source lines 566179–566179

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566172:         r2[14] = r1;
  566173:         r1 = {'sectionCustomise': '自定', 'sectionUpgrades': '升級', 'sectionResources': '資源', 'sectionReferences': '參考', 'sectionSupport': '支援', 'sectionInfo': '資訊', 'theme': '主題', 'colours': '顏色', 'subscribe': '訂閱', 'subscribeSubtext': '付費功能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '用於研究、故事和備份', 'appIcon': '應用圖標', 'appIconSubtext': '更改圖標', 'language': '語言', 'languageSubtext': '更改語言', 'helpMe': '幫助！', 'helpSubtext': '有用的檔案', 'feedback': '反饋', 'feedbackSubtext': '幫助改進 Sensor Logger', 'resources': '資源', 'resourcesSubtext': '教程和示例代碼', 'whatsNew': '新功能', 'whatsNewSubtext': '版本說明', 'privacy': '隱私', 'privacySubtext': '簡而言之：您的數據是私密的', 'terms': '服務條款', 'termsSubtext': '簡而言之：細則', 'aboutItem': '關於', 'aboutSubtext': 'Sensor Logger 網站', 'loggerLabsSubtext': '探索其他應用程式', 'unitReference': '單位參考', 'unitSubtext': '單位指南', 'coordinateReference': '座標參考', 'coordinateSubtext': '軸定義指南', 'samplingReferenc
  566174:         r2[15] = r1;
  566175:         r1 = {'waitingForData': '等待數據', 'waitingForDataSubtitle': '等待感測器報告數值。', 'noPlottableData': '無可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製字段。', 'selectData': '選擇數據', 'samples': '樣本', 'connectingDevice': '正在連接裝置以獲取額外數據。', 'totalAccelerationWarning': 'Sensor Logger顯示總加速度（包括重力），因為您的裝置缺少記錄不含重力加速度的感測器。', 'compassCalibrationWarning': '需要在"設定">"隱私與安全">"定位服務">"系統服務"中啟用"指南針校準"和"運動校準與距離"，否則數據將報告為0或檔案將為空。', 'latestReadings': '最新讀數', 'waitingForSensor': '等待感測器數據...', 'liveReadings': '此感測器的即時讀數。', 'decodedData': '解碼數據', 'waitingForAdditional': '等待額外數據...', 'decodedInfo': '已解碼資訊。點擊複製。', 'deviceInformation': '裝置資訊', 'deviceInformationDescription': '從已連接的裝置讀取。', 'sensorInformation': '感測器資訊', 'sensorInfoDescription': '裝置製造商提供的感測器資訊。點擊複製。', 'bluetoothResources': '藍牙資源', 'analysisResources': '分析資源', 'cameraPermission': '等待相機。如果問題持續，請在設定中檢查 Sensor Logger 的相機權限。', 'instantaneous': '瞬時', 'rollingA
  566176:         r2[16] = r1;
  566177:         r1 = {'annotationHint': '要在記錄過程中新增標註，請點擊日誌螢幕上的鉛筆圖標。按住可控制持續時間。', 'loadingData': '正在載入 %{progress}%', 'samplingThinned': '顯示全部數據。抽樣 1:%{stride}。', 'samplingCutOff': '顯示數據的首 %{percent}%。', 'samplingCutOffThinned': '顯示數據的首 %{percent}%。抽樣 1:%{stride}。', 'samplingInfoTitle': '抽樣數據', 'samplingInfo': '為保持繪圖流暢，圖表每 %{stride} 個樣本顯示 1 個。匯出記錄即可取得全部樣本。', 'samplingLoadAll': '點擊載入全部。', 'samplingMetricsFootnote': '這些指標根據所顯示的樣本計算。', 'exportPlot': '匯出圖表', 'secondsElapsed': '經過秒數', 'buildDashboard': '建立故事', 'stopPlaying': '停止播放', 'startPlaying': '開始播放', 'noImages': '沒有圖片', 'noImagesSubtitle': '此次記錄期間未拍攝任何圖片。要拍攝圖片，相機觀景窗必須在螢幕上可見且手機螢幕必須開啟。', 'tapToExpand': '點擊圖片展開', 'showingFiles': '顯示 %{count} 個檔案', 'imageN': '圖片 %{n}', 'noData': '沒有數據', 'noMqttData': '此次記錄期間未收到 MQTT 訊息，可能是因為未發送訊息或無法連接到代理伺服器。', 'noSensorData': '此感測器未回報任何數據。可能是因為缺少感測器權限或取樣頻率過低。', 'noSensorDataExtended': '此感測器未回報任何數據。可能是因為缺少權限、取樣頻率過低或此裝
  566178:         r2[17] = r1;
  566179:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': 
  566180:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566181:         r1[93] = r3;
  566182:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566183:         r1[94] = r3;
  566184:         r2[18] = r1;
  566185:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': n
  566186:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566187:         r1[12] = r3;
  566188:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
~~~

#### Hit cluster 5: pseudo-source lines 566462–566462

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566455:         r2[14] = r1;
  566456:         r1 = {'sectionCustomise': 'カスタマイズ', 'sectionUpgrades': 'アップグレード', 'sectionResources': 'リソース', 'sectionReferences': 'リファレンス', 'sectionSupport': 'サポート', 'sectionInfo': '情報', 'theme': 'テーマ', 'colours': 'カラー', 'subscribe': '購読', 'subscribeSubtext': '追加の有料機能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '研究、ストーリー、バックアップのために', 'appIcon': 'アプリアイコン', 'appIconSubtext': 'アイコンを変更', 'language': '言語', 'languageSubtext': '言語を変更', 'helpMe': 'ヘルプ！', 'helpSubtext': '役立つドキュメント', 'feedback': 'フィードバック', 'feedbackSubtext': 'Sensor Loggerの改善にご協力ください', 'resources': 'リソース', 'resourcesSubtext': 'チュートリアルとサンプルコード', 'whatsNew': '新機能', 'whatsNewSubtext': 'リリースノート', 'privacy': 'プライバシー', 'privacySubtext': '要約：データは非公開', 'terms': '利用規約', 'termsSubtext': '要約：細かい規定', 'aboutItem': 'について', 'aboutSubtext': 'Sensor Loggerウェブサイト', 'loggerLabsSubtext': '他のアプリを探す', 'unitReference': '単位リファレンス', 'unitSubtext': '単位のガイド'
  566457:         r2[15] = r1;
  566458:         r1 = {'waitingForData': 'データ待機中', 'waitingForDataSubtitle': 'センサーからの値を待っています。', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'selectData': 'データを選択', 'samples': 'サンプル', 'connectingDevice': '追加データのためにデバイスに接続中。', 'totalAccelerationWarning': 'デバイスに重力なしの加速度を記録するセンサーがないため、Sensor Loggerは総加速度（重力を含む）を表示しています。', 'compassCalibrationWarning': '設定 > プライバシーとセキュリティ > 位置情報サービス > システムサービスで「コンパスの調整」と「モーションの調整と距離」の両方を有効にする必要があります。そうしないとデータが0として報告されるか、ファイルが空になります。', 'latestReadings': '最新の測定値', 'waitingForSensor': 'センサーからのデータ受信を待っています...', 'liveReadings': 'このセンサーからのライブ測定値が以下に表示されます。', 'decodedData': 'デコードされたデータ', 'waitingForAdditional': 'センサーからの追加データを待っています...', 'decodedInfo': '次の情報をデコードしました。タップしてコピーします。', 'deviceInformation': 'デバイス情報', 'deviceInformationDescription': '接続されたデバイスから読み取りました。', 'sensorInformation': 'センサー情報', 'sensorInfoDescriptio
  566459:         r2[16] = r1;
  566460:         r1 = {'annotationHint': '記録セッション中に注釈を追加するには、ロガー画面の鉛筆アイコンをタップしてください。長押しで持続時間を制御できます。', 'loadingData': '読み込み中 %{progress}%', 'samplingThinned': 'すべてのデータを表示中。サンプリング 1:%{stride}。', 'samplingCutOff': 'データの最初の%{percent}%を表示中。', 'samplingCutOffThinned': 'データの最初の%{percent}%を表示中。サンプリング 1:%{stride}。', 'samplingInfoTitle': 'サンプリングされたデータ', 'samplingInfo': 'プロットを高速に保つため、%{stride}サンプルごとに1つを表示しています。すべてのサンプルを取得するには記録をエクスポートしてください。', 'samplingLoadAll': 'タップしてすべて読み込みます。', 'samplingMetricsFootnote': 'これらの指標は表示中のサンプルから計算されています。', 'exportPlot': 'グラフをエクスポート', 'secondsElapsed': '経過秒数', 'buildDashboard': 'ストーリーを作成', 'stopPlaying': '再生停止', 'startPlaying': '再生開始', 'noImages': '画像なし', 'noImagesSubtitle': 'このセッション中に画像は記録されませんでした。画像を撮影するには、カメラのファインダーが画面に表示され、スマートフォンの画面がオンになっている必要があります。', 'tapToExpand': '画像をタップして拡大', 'showingFiles': '%{count} 個のファイルを表示', 'imageN': '画像 %{n}', 'noData': 'データなし', 'noMqttData': '
  566461:         r2[17] = r1;
  566462:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効'
  566463:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566464:         r1[93] = r3;
  566465:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566466:         r1[94] = r3;
  566467:         r2[18] = r1;
  566468:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTit
  566469:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566470:         r1[12] = r3;
  566471:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
~~~

#### Hit cluster 6: pseudo-source lines 566743–566743

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566736:         r3 = {'newest': 'Neueste', 'oldest': 'Älteste', 'longestDuration': 'Längste Dauer', 'shortestDuration': 'Kürzeste Dauer', 'nameAZ': 'Name (A-Z)', 'nameZA': 'Name (Z-A)'};
  566737:         r1[15] = r3;
  566738:         r2[14] = r1;
  566739:         r1 = {'sectionCustomise': 'Anpassen', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Ressourcen', 'sectionReferences': 'Referenzen', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Farben', 'subscribe': 'Abonnieren', 'subscribeSubtext': 'Zusätzliche kostenpflichtige Funktionen', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Für Studien, Stories & Backup', 'appIcon': 'App-Symbol', 'appIconSubtext': 'Symbol ändern', 'helpMe': 'Hilfe!', 'helpSubtext': 'Nützliche Dokumentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Helfen Sie, Sensor Logger zu verbessern', 'resources': 'Ressourcen', 'resourcesSubtext': 'Tutorials & Beispielcode', 'whatsNew': 'Neuigkeiten', 'whatsNewSubtext': 'Versionshinweise', 'privacy': 'Datenschutz', 'privacySubtext': 'Kurz gesagt: Ihre Daten bleiben privat', 'terms': 'Nutzungsbedingungen', 'termsSubtext': 'Kurz ges
  566740:         r2[15] = r1;
  566741:         r1 = {'waitingForData': 'Warten auf Daten', 'waitingForDataSubtitle': 'Warten auf Werte von den Sensoren.', 'noPlottableData': 'Keine darstellbaren Daten', 'noPlottableDataSubtitle': 'Diese Bluetooth-Daten enthalten keine darstellbaren Felder.', 'selectData': 'Daten auswählen', 'samples': 'Proben', 'connectingDevice': 'Verbinde Gerät für zusätzliche Daten.', 'totalAccelerationWarning': 'Sensor Logger zeigt die Gesamtbeschleunigung (einschließlich Schwerkraft) an, da Ihrem Gerät die Sensoren fehlen, um die Beschleunigung ohne Schwerkraft aufzuzeichnen.', 'compassCalibrationWarning': "Sowohl 'Kompass-Kalibrierung' als auch 'Bewegungs-Kalibrierung & Entfernung' müssen in Einstellungen > Datenschutz & Sicherheit > Ortungsdienste > Systemdienste aktiviert sein, sonst werden Daten als 0 gemeldet oder die Dateien sind leer.", 'latestReadings': 'Neueste Messwerte', 'waitingForSensor': 'W
  566742:         r2[16] = r1;
  566743:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': '
  566744:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566745:         r1[93] = r3;
  566746:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566747:         r1[94] = r3;
  566748:         r2[17] = r1;
  566749:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubt
  566750:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566751:         r1[12] = r3;
  566752:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageSt
~~~

#### Hit cluster 7: pseudo-source lines 567026–567026

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567019:         r3 = {'newest': 'Plus récent', 'oldest': 'Plus ancien', 'longestDuration': 'Durée la plus longue', 'shortestDuration': 'Durée la plus courte', 'nameAZ': 'Nom (A-Z)', 'nameZA': 'Nom (Z-A)'};
  567020:         r1[15] = r3;
  567021:         r2[14] = r1;
  567022:         r1 = {'sectionCustomise': 'Personnaliser', 'sectionUpgrades': 'Mises à niveau', 'sectionResources': 'Ressources', 'sectionReferences': 'Références', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Thème', 'colours': 'Couleurs', 'subscribe': "S'abonner", 'subscribeSubtext': 'Fonctionnalités payantes supplémentaires', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Pour les études, histoires et sauvegarde', 'appIcon': "Icône de l'application", 'appIconSubtext': "Changer l'icône", 'helpMe': 'Aidez-moi !', 'helpSubtext': 'Documentation utile', 'feedback': 'Commentaires', 'feedbackSubtext': 'Aidez à améliorer Sensor Logger', 'resources': 'Ressources', 'resourcesSubtext': 'Tutoriels et exemples de code', 'whatsNew': 'Nouveautés', 'whatsNewSubtext': 'Notes de version', 'privacy': 'Confidentialité', 'privacySubtext': 'tldr : Vos données restent privées', 'terms': "Conditio
  567023:         r2[15] = r1;
  567024:         r1 = {'waitingForData': 'En attente de données', 'waitingForDataSubtitle': 'En attente des valeurs rapportées par les capteurs.', 'noPlottableData': 'Aucune donnée traçable', 'noPlottableDataSubtitle': 'Ces données Bluetooth ne contiennent aucun champ traçable.', 'selectData': 'Sélectionner les données', 'samples': 'Échantillons', 'connectingDevice': "Connexion à l'appareil pour des données supplémentaires.", 'totalAccelerationWarning': "Sensor Logger affiche l'accélération totale (y compris la gravité) car votre appareil n'a pas les capteurs nécessaires pour enregistrer l'accélération sans gravité.", 'compassCalibrationWarning': "'Calibration de la boussole' et 'Calibration du mouvement et distance' doivent être activés dans Réglages > Confidentialité et sécurité > Services de localisation > Services système, sinon les données seront rapportées comme 0 ou les fichiers seront vid
  567025:         r2[16] = r1;
  567026:         r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdues', 'skipWriting': "Diffusion Uniquement, Pas d'Enregistrement Local", 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push : Données perdues', 'pushInterruptionNotificationBody': 'Les données ne passent pas. Vérifiez votre connexion et votre serveur.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (dernier envoi %{time})', 'coordinatesCloaked': 'Coordonnées masquées', 'checkpointEnabledHour': 'Checkpoint activé toutes les heures', 'checkpointEnabledHours': 'Checkpoint activé toutes les %{value} heures', 'checkpointEnabledSchedule': 'Checkpoint activé : 
  567027:         r3 = {'studyActive': 'Étude active', 'studyActiveMessage': 'Participation à "%{studyName}". Les paramètres sont prescrits. Appuyez pour plus d\'informations.', 'studySettingsLocked': "La configuration ici est prescrite par l'investigateur. Quittez l'étude pour modifier ces paramètres.", 'exporting': "Exportation de l'enregistrement...", 'uploading': "Téléchargement de l'enregistrement : %{progress}%", 'keepAppOpen': "Gardez l'application ouverte jusqu'à ce que le téléchargement soit terminé."};
  567028:         r1[93] = r3;
  567029:         r3 = {'inertialSensors': 'Capteurs inertiels', 'nonInertialSensors': 'Capteurs non inertiels', 'vision': 'Vision', 'watch': 'Montre', 'otherSensors': 'Autres capteurs', 'deviceProperties': "Propriétés de l'appareil", 'bluetoothBeacons': 'Balises Bluetooth'};
  567030:         r1[94] = r3;
  567031:         r2[17] = r1;
  567032:         r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défaut', 'restoreSettingsMessage': 'Voulez-vous vraiment restaurer tous les paramètres par défaut ? Les données collectées ne seront pas affectées.', 'restore': 'Restaurer', 'sendPhotos': 'Envoyer les images', 'sendPhotosSubtitle': "Inclure les images dans les données lorsque la caméra est activée. Images encodées en chaîne base64 des octets JPEG. Le mode vidéo n'est pas pris en charge.", 'streamDescription': "Pendant l'enregistrement, les données sont diffusées vers Sensor Logger Cloud, où vous pouvez les suivre en direct dans Mission Control et les télécharger sous forme de fichiers zip horaires, pendant et après l'enregistrement.", 'streamEnableS
  567033:         r3 = {'enable': 'Activer Stream', 'storageExplanation': 'Les Streams stockés sont décomptés de votre stockage cloud.', 'tipAccess': 'Regardez en direct en ligne dans Mission Control. Téléchargez les fichiers horaires ou accédez à tout avec une API.', 'tipPrivacy': "Les Streams sont privés, mais toute personne disposant du lien peut les voir, pendant et après. Réinitialisez le lien pour révoquer l'accès.", 'tipStorage': "Si votre stockage cloud est plein, la diffusion s'arrête mais votre enregistrement continue.", 'tipConnection': 'Si la connexion est perdue, quelques minutes de données sont mises en tampon et envoyées à son retour. La copie locale est toujours complète.', 'learnMore': 'En savoir plus sur les Streams'};
  567034:         r1[12] = r3;
  567035:         r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Bluetooth', 'customDecoders': 'Décodeurs personnalisés', 'additionalData': 'Données supplémentaires', 'camera': 'Caméra', 'watch': 'Apple Watch', 'checkpoint': 'Point de contrôle', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publication MQTT', 'mqttSubscription': 'Abonnement MQTT', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': "Fréquences d'échantillonnage", 'samplingReference': "Référence d'échantillonnage", 'sensorSections': 'Sections de capteurs', 'annotationPresets': "Préréglages d'annotations", 'exportShareRestore': 'Exporter, partager et restaurer', 'deviceSettings
~~~

#### Hit cluster 8: pseudo-source lines 567309–567309

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567302:         r3 = {'newest': 'Mais Recente', 'oldest': 'Mais Antigo', 'longestDuration': 'Maior Duração', 'shortestDuration': 'Menor Duração', 'nameAZ': 'Nome (A-Z)', 'nameZA': 'Nome (Z-A)'};
  567303:         r1[15] = r3;
  567304:         r2[14] = r1;
  567305:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Atualizações', 'sectionResources': 'Recursos', 'sectionReferences': 'Referências', 'sectionSupport': 'Suporte', 'sectionInfo': 'Informações', 'theme': 'Tema', 'colours': 'Cores', 'subscribe': 'Assinar', 'subscribeSubtext': 'Recursos pagos adicionais', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudos, Histórias e Backup', 'appIcon': 'Ícone do App', 'appIconSubtext': 'Alterar o Ícone', 'helpMe': 'Me Ajude!', 'helpSubtext': 'Documentação útil', 'feedback': 'Feedback', 'feedbackSubtext': 'Ajude a melhorar o Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriais e código de exemplo', 'whatsNew': 'Novidades', 'whatsNewSubtext': 'Notas de versão', 'privacy': 'Privacidade', 'privacySubtext': 'tldr: Seus dados permanecem privados', 'terms': 'Termos de Serviço', 'termsSubtext': 'tldr: As letras miúd
  567306:         r2[15] = r1;
  567307:         r1 = {'waitingForData': 'Aguardando Dados', 'waitingForDataSubtitle': 'Aguardando valores serem reportados pelos sensores.', 'noPlottableData': 'Nenhum Dado Plotável', 'noPlottableDataSubtitle': 'Estes dados Bluetooth não contêm campos plotáveis.', 'selectData': 'Selecionar Dados', 'samples': 'Amostras', 'connectingDevice': 'Conectando ao dispositivo para dados adicionais.', 'totalAccelerationWarning': 'O Sensor Logger está mostrando aceleração total (incluindo gravidade) pois seu dispositivo não possui os sensores para registrar aceleração sem gravidade.', 'compassCalibrationWarning': "Tanto 'Calibração da Bússola' quanto 'Calibração de Movimento e Distância' precisam estar habilitadas em Configurações > Privacidade e Segurança > Serviços de Localização > Serviços do Sistema, caso contrário os dados serão reportados como 0 ou os arquivos ficarão vazios.", 'latestReadings': 'Leit
  567308:         r2[16] = r1;
  567309:         r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'skipWriting': 'Apenas Transmitir, Sem Gravação Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Dados descartados', 'pushInterruptionNotificationBody': 'Os dados não estão chegando. Verifique sua conexão e seu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envio %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint ativado a cada hora', 'checkpointEnabledHours': 'Checkpoint ativado a cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint ativado: %{value}', 'ntpEnabled': 'NTP ativ
  567310:         r3 = {'studyActive': 'Estudo Ativo', 'studyActiveMessage': 'Participando em "%{studyName}". As configurações são prescritas. Toque para mais.', 'studySettingsLocked': 'A configuração aqui é prescrita pelo investigador. Saia do estudo para alterar estas definições.', 'exporting': 'Exportando Gravação...', 'uploading': 'Enviando Gravação: %{progress}%', 'keepAppOpen': 'Mantenha o app aberto até que o upload seja concluído.'};
  567311:         r1[93] = r3;
  567312:         r3 = {'inertialSensors': 'Sensores Inerciais', 'nonInertialSensors': 'Sensores Não Inerciais', 'vision': 'Visão', 'watch': 'Relógio', 'otherSensors': 'Outros Sensores', 'deviceProperties': 'Propriedades do Dispositivo', 'bluetoothBeacons': 'Beacons Bluetooth'};
  567313:         r1[94] = r3;
  567314:         r2[17] = r1;
  567315:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreSettingsMessage': 'Tem certeza de que deseja restaurar todas as configurações para os padrões? Os dados coletados não serão afetados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imagens', 'sendPhotosSubtitle': 'Incluir imagens nos dados quando a câmera estiver ativada. Imagens codificadas em string base64 dos bytes JPEG. O modo de vídeo não é suportado.', 'streamDescription': 'Durante a gravação, os dados são transmitidos para o Sensor Logger Cloud, onde você pode acompanhá-los ao vivo no Mission Control e baixá-los como arquivos zip por hora, durante e depois da gravação.', 'streamEnableSubtitle': 'Cada gravação recebe um link privado para 
  567316:         r3 = {'enable': 'Ativar Stream', 'storageExplanation': 'Os Streams armazenados contam para o seu armazenamento em nuvem.', 'tipAccess': 'Assista ao vivo online no Mission Control. Baixe os arquivos por hora ou acesse tudo com uma API.', 'tipPrivacy': 'Os Streams são privados, mas qualquer pessoa com o link pode vê-los, durante e depois. Redefina o link para revogar o acesso.', 'tipStorage': 'Se o seu armazenamento em nuvem encher, a transmissão para, mas sua gravação continua.', 'tipConnection': 'Se a conexão cair, alguns minutos de dados ficam em buffer e são enviados quando ela voltar. A cópia local está sempre completa.', 'learnMore': 'Saiba mais sobre Streams'};
  567317:         r1[12] = r3;
  567318:         r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores Personalizados', 'additionalData': 'Dados Adicionais', 'camera': 'Câmera', 'watch': 'Apple Watch', 'checkpoint': 'Ponto de Verificação', 'standardisation': 'Padronização', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publicação MQTT', 'mqttSubscription': 'Assinatura MQTT', 'pushInterruptions': 'Interrupções', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frequências de Amostragem', 'samplingReference': 'Referência de Amostragem', 'sensorSections': 'Seções de Sensores', 'annotationPresets': 'Predefinições de Anotações', 'exportShareRestore': 'Exportar, Compartilhar e Restaurar', 'deviceSettings': 'Configurações
~~~

#### Hit cluster 9: pseudo-source lines 567594–567594

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567587:         r2[14] = r1;
  567588:         r1 = {'sectionCustomise': '사용자 지정', 'sectionUpgrades': '업그레이드', 'sectionResources': '리소스', 'sectionReferences': '참조', 'sectionSupport': '지원', 'sectionInfo': '정보', 'theme': '테마', 'colours': '색상', 'subscribe': '구독', 'subscribeSubtext': '추가 유료 기능', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '연구, 스토리 및 백업용', 'appIcon': '앱 아이콘', 'appIconSubtext': '아이콘 변경', 'language': '언어', 'languageSubtext': '언어 변경', 'helpMe': '도움말!', 'helpSubtext': '유용한 문서', 'feedback': '피드백', 'feedbackSubtext': 'Sensor Logger 개선에 도움 주기', 'resources': '리소스', 'resourcesSubtext': '튜토리얼 및 샘플 코드', 'whatsNew': '새로운 기능', 'whatsNewSubtext': '릴리스 노트', 'privacy': '개인정보', 'privacySubtext': '요약: 데이터는 비공개로 유지됩니다', 'terms': '서비스 약관', 'termsSubtext': '요약: 세부 약관', 'aboutItem': '정보', 'aboutSubtext': 'Sensor Logger 웹사이트', 'loggerLabsSubtext': '다른 앱 둘러보기', 'unitReference': '단위 참조', 'unitSubtext': '단위 안내', 'coordinateReference': 
  567589:         r2[15] = r1;
  567590:         r1 = {'waitingForData': '데이터 대기 중', 'waitingForDataSubtitle': '센서에서 값을 보고하기를 기다리고 있습니다.', 'noPlottableData': '플롯 가능한 데이터 없음', 'noPlottableDataSubtitle': '이 블루투스 데이터에는 플롯 가능한 필드가 포함되어 있지 않습니다.', 'selectData': '데이터 선택', 'samples': '샘플', 'connectingDevice': '추가 데이터를 위해 장치에 연결 중입니다.', 'totalAccelerationWarning': '장치에 중력 없이 가속도를 기록할 센서가 없어 Sensor Logger가 총 가속도(중력 포함)를 표시하고 있습니다.', 'compassCalibrationWarning': "설정 > 개인정보 보호 및 보안 > 위치 서비스 > 시스템 서비스에서 '나침반 보정'과 '모션 보정 및 거리'를 모두 활성화해야 하며, 그렇지 않으면 데이터가 0으로 보고되거나 파일이 비어 있게 됩니다.", 'latestReadings': '최신 측정값', 'waitingForSensor': '센서로부터 데이터를 수신하기를 기다리고 있습니다...', 'liveReadings': '이 센서의 실시간 측정값이 아래에 표시됩니다.', 'decodedData': '디코딩된 데이터', 'waitingForAdditional': '센서로부터 추가 데이터를 기다리고 있습니다...', 'decodedInfo': '다음 정보를 디코딩했습니다. 복사하려면 탭하세요.', 'deviceInformation': '장치 정보', 'deviceInformationDescription': '연결된 장치에서 읽었습니다.', 'sensorInformation': '센서 정보', 'se
  567591:         r2[16] = r1;
  567592:         r1 = {'annotationHint': '녹화 세션 중에 주석을 추가하려면 로거 화면에서 연필 아이콘을 탭하세요. 길게 누르면 지속 시간을 조절할 수 있습니다.', 'loadingData': '불러오는 중 %{progress}%', 'samplingThinned': '전체 데이터 표시 중. 샘플링 1:%{stride}.', 'samplingCutOff': '데이터의 처음 %{percent}% 표시 중.', 'samplingCutOffThinned': '데이터의 처음 %{percent}% 표시 중. 샘플링 1:%{stride}.', 'samplingInfoTitle': '샘플링된 데이터', 'samplingInfo': '플롯을 빠르게 유지하기 위해 %{stride}개 샘플 중 1개를 표시합니다. 모든 샘플을 얻으려면 녹화를 내보내세요.', 'samplingLoadAll': '탭하여 모두 불러오세요.', 'samplingMetricsFootnote': '이 지표는 표시된 샘플로 계산됩니다.', 'exportPlot': '그래프 내보내기', 'secondsElapsed': '경과 시간(초)', 'buildDashboard': '스토리 만들기', 'stopPlaying': '재생 중지', 'startPlaying': '재생 시작', 'noImages': '이미지 없음', 'noImagesSubtitle': '이 세션 동안 이미지가 기록되지 않았습니다. 이미지를 캡처하려면 카메라 뷰파인더가 화면에 표시되고 휴대폰 화면이 켜져 있어야 합니다.', 'tapToExpand': '이미지를 탭하여 확대', 'showingFiles': '%{count}개 파일 표시', 'imageN': '이미지 %{n}', 'noData': '데이터 없음', 'noMqttData': '이 세션 동안 M
  567593:         r2[17] = r1;
  567594:         r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 푸시', 'mqttPushDataDropped': 'MQTT 푸시: 데이터 누락됨', 'pushInterruptionNotificationBody': '데이터가 전달되지 않고 있습니다. 연결과 서버를 확인하세요.', 'mqttSubscribe': 'MQTT 구독', 'meshtasticPush': 'Meshtastic 푸시', 'meshtasticPushLastSent': 'Meshtastic 푸시 (마지막 전송 %{time})', 'coordinatesCloaked': '좌표 숨김', 'checkpointEnabledHour': '체크포인트 활성화 (매시간)', 'checkpointEnabledHours': '체크포인트 활성화 (%{value}시간마다)', 'checkpointEnabledSchedule': '%{value} 체크포인트 활성화', 'ntpEnabled': 'NTP 활성화', 'locationPrewarming': 'Location 예열 (대기 중)', 'locationPrewarmingAccuracy': 'Location 예열 (±%{accuracy} m)', 'oneRuleEnabled': '1개 규칙 활성화', 'nRulesEnabled': '%{count}개 규칙 활성화', 'endRecordingCo
  567595:         r3 = {'studyActive': '연구 활성', 'studyActiveMessage': '"%{studyName}"에 참여 중. 설정이 지정되었습니다. 자세히 알아보려면 탭하세요.', 'studySettingsLocked': '이 설정은 연구자가 지정한 것입니다. 변경하려면 연구를 탈퇴하세요.', 'exporting': '녹화 내보내는 중...', 'uploading': '녹화 업로드 중: %{progress}%', 'keepAppOpen': '업로드가 완료될 때까지 앱을 열어 두세요.'};
  567596:         r1[93] = r3;
  567597:         r3 = {'inertialSensors': '관성 센서', 'nonInertialSensors': '비관성 센서', 'vision': '비전', 'watch': '워치', 'otherSensors': '기타 센서', 'deviceProperties': '장치 속성', 'bluetoothBeacons': '블루투스 기기'};
  567598:         r1[94] = r3;
  567599:         r2[18] = r1;
  567600:         r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다.', 'restore': '복원', 'sendPhotos': '이미지 전송', 'sendPhotosSubtitle': '카메라 활성화 시 페이로드에 이미지를 포함합니다. 이미지는 JPEG 바이트의 base64 문자열로 인코딩됩니다. 동영상 모드는 지원되지 않습니다.', 'streamDescription': '녹화 중 데이터가 Sensor Logger Cloud로 스트리밍되며, Mission Control에서 실시간으로 확인하고 녹화 중과 녹화 후에 시간별 zip 파일로 다운로드할 수 있습니다.', 'streamEnableSubtitle': '각 녹화에는 해당 Stream으로 연결되는 비공개 링크가 생성됩니다. 링크가 있는 사람은 누구나 볼 수 있으며, 클라우드 저장 공간에 포함됩니다.', 'streamSendImagesSubtitle': '카메라가 활성화되어 있으면 이미지를 Stream에 포함합니다. 비디오 모드는 지원되지 않습니다.', 'manageStreamsDescription': '녹화의 세부 정보를 열어 해당 Stream을 보거나 공유하거나 삭제할 수 있습니다. 이 기기에서 삭제한 녹화의 Stream을 포함해 모든 Stream을 보려면 Sensor Logger Cloud에서 이메일을 인증한 다음, 해당 이메일로 sensorlogger.app
  567601:         r3 = {'enable': 'Stream 활성화', 'storageExplanation': '저장된 Stream은 클라우드 저장 공간에 포함됩니다.', 'tipAccess': 'Mission Control에서 온라인으로 실시간 시청하세요. 시간별 파일을 다운로드하거나 API로 모든 데이터에 접근할 수 있습니다.', 'tipPrivacy': 'Stream은 비공개이지만 링크가 있는 사람은 누구나 녹화 중과 녹화 후에 볼 수 있습니다. 접근을 취소하려면 링크를 재설정하세요.', 'tipStorage': '클라우드 저장 공간이 가득 차면 스트리밍은 중지되지만 녹화는 계속됩니다.', 'tipConnection': '연결이 끊기면 몇 분 분량의 데이터가 버퍼에 저장되었다가 연결이 돌아오면 전송됩니다. 로컬 사본은 항상 완전합니다.', 'learnMore': 'Streams 자세히 알아보기'};
  567602:         r1[12] = r3;
  567603:         r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': '카메라', 'watch': 'Apple Watch', 'checkpoint': '체크포인트', 'standardisation': '표준화', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT 게시', 'mqttSubscription': 'MQTT 구독', 'pushInterruptions': '중단', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '샘플링 주파수', 'samplingReference': '샘플링 참조', 'sensorSections': '센서 섹션', 'annotationPresets': '주석 프리셋', 'exportShareRestore': '내보내기, 공유 및 복원', 'deviceSettings': '장치 설정', 'language': '언어', 'manageStreams': 'Stream 관리', 'streamTips': 'Stream 팁', 'audioIndicator': '오디오 표시기'};
~~~

#### Hit cluster 10: pseudo-source lines 567877–567877

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567870:         r2[14] = r1;
  567871:         r1 = {'sectionCustomise': 'कस्टमाइज़ करें', 'sectionUpgrades': 'अपग्रेड', 'sectionResources': 'संसाधन', 'sectionReferences': 'संदर्भ', 'sectionSupport': 'सहायता', 'sectionInfo': 'जानकारी', 'theme': 'थीम', 'colours': 'रंग', 'subscribe': 'सदस्यता लें', 'subscribeSubtext': 'अतिरिक्त सशुल्क सुविधाएं', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'अध्ययन, कहानियाँ और बैकअप के लिए', 'appIcon': 'ऐप आइकन', 'appIconSubtext': 'आइकन बदलें', 'language': 'भाषा', 'languageSubtext': 'भाषा बदलें', 'helpMe': 'मेरी मदद करें!', 'helpSubtext': 'उपयोगी दस्तावेज़', 'feedback': 'फीडबैक', 'feedbackSubtext': 'Sensor Logger को बेहतर बनाने में मदद करें', 'resources': 'संसाधन', 'resourcesSubtext': 'ट्यूटोरियल और सैंपल कोड', 'whatsNew': 'नया क्या है', 'whatsNewSubtext': 'रिलीज़ नोट्स', 'privacy': 'गोपनीयता', 'privacySubtext': 'संक्षेप में: आपका डेटा निजी रहता है', 'terms': 'सेवा की शर्तें', 'termsSubtext'
  567872:         r2[15] = r1;
  567873:         r1 = {'waitingForData': 'डेटा की प्रतीक्षा है', 'waitingForDataSubtitle': 'सेंसर द्वारा मानों की रिपोर्ट किए जाने की प्रतीक्षा है।', 'noPlottableData': 'कोई प्लॉट करने योग्य डेटा नहीं', 'noPlottableDataSubtitle': 'इस ब्लूटूथ डेटा में कोई प्लॉट करने योग्य फ़ील्ड नहीं है।', 'selectData': 'डेटा चुनें', 'samples': 'नमूने', 'connectingDevice': 'अतिरिक्त डेटा के लिए डिवाइस से कनेक्ट किया जा रहा है।', 'totalAccelerationWarning': 'Sensor Logger कुल त्वरण (गुरुत्वाकर्षण सहित) दिखा रहा है क्योंकि आपके डिवाइस में गुरुत्वाकर्षण के बिना त्वरण रिकॉर्ड करने के लिए सेंसर की कमी है।', 'compassCalibrationWarning': "सेटिंग्स > गोपनीयता और सुरक्षा > स्थान सेवाएँ > सिस्टम सेवाएँ में 'कम्पास कैलिब्रेशन' और 'मोशन कैलिब्रेशन और दूरी' दोनों को सक्षम करने की आवश्यकता है, अन्यथा डेटा 0 के रूप में रिपोर्ट किया जाएगा या फ़ाइलें खाली होंगी।", 'latestReadings': 'नवीनतम रीडिंग', 'waitingForSensor': 'सेंसर से डे
  567874:         r2[16] = r1;
  567875:         r1 = {'annotationHint': 'रिकॉर्डिंग सत्र के दौरान एनोटेशन जोड़ने के लिए, लॉगर स्क्रीन पर पेंसिल आइकन पर टैप करें। अवधि को नियंत्रित करने के लिए दबाए रखें।', 'loadingData': 'लोड हो रहा है %{progress}%', 'samplingThinned': 'सभी डेटा दिखाया जा रहा है। सैंपलिंग 1:%{stride}।', 'samplingCutOff': 'डेटा का पहला %{percent}% दिखाया जा रहा है।', 'samplingCutOffThinned': 'डेटा का पहला %{percent}% दिखाया जा रहा है। सैंपलिंग 1:%{stride}।', 'samplingInfoTitle': 'सैंपल किया गया डेटा', 'samplingInfo': 'प्लॉट को तेज़ रखने के लिए, प्लॉट हर %{stride} नमूनों में से 1 दिखाता है। सभी नमूने पाने के लिए रिकॉर्डिंग एक्सपोर्ट करें।', 'samplingLoadAll': 'सब लोड करने के लिए टैप करें।', 'samplingMetricsFootnote': 'ये मेट्रिक्स दिखाए गए नमूनों से गणना किए गए हैं।', 'exportPlot': 'ग्राफ़ निर्यात करें', 'secondsElapsed': 'बीते हुए सेकंड', 'buildDashboard': 'स्टोरी बनाएं', 'stopPlaying': 'बजाना बंद करें', 'startP
  567876:         r2[17] = r1;
  567877:         r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting': 'केवल स्ट्रीम, स्थानीय रिकॉर्डिंग नहीं', 'mqtt': 'MQTT', 'mqttPush': 'MQTT पुश', 'mqttPushDataDropped': 'MQTT पुश: डेटा छूट गया', 'pushInterruptionNotificationBody': 'डेटा नहीं पहुंच रहा है। अपना कनेक्शन और सर्वर जांचें।', 'mqttSubscribe': 'MQTT सब्सक्राइब', 'meshtasticPush': 'Meshtastic पुश', 'meshtasticPushLastSent': 'Meshtastic पुश (अंतिम बार भेजा गया %{time})', 'coordinatesCloaked': 'निर्देशांक छिपाए गए', 'checkpointEnabledHour': 'चेकपॉइंट सक्षम (हर घंटे)', 'checkpointEnabledHours': 'चेकपॉइंट सक्षम (हर %{value} घंटे)', 'checkpointEnabledSchedule': 'चेकपॉइंट सक्षम (%{value})', 'ntpEnabled': 'NTP सक्षम', 'locationPrewarming': 'Location प्री
  567878:         r3 = {'studyActive': 'अध्ययन सक्रिय है', 'studyActiveMessage': '"%{studyName}" में भाग ले रहे हैं। सेटिंग्स निर्धारित हैं। अधिक जानकारी के लिए टैप करें।', 'studySettingsLocked': 'यहाँ की सेटिंग्स शोधकर्ता द्वारा निर्धारित हैं। इन्हें बदलने के लिए अध्ययन छोड़ें।', 'exporting': 'रिकॉर्डिंग निर्यात की जा रही है...', 'uploading': 'रिकॉर्डिंग अपलोड की जा रही है: %{progress}%', 'keepAppOpen': 'अपलोड पूरा होने तक ऐप खुला रखें।'};
  567879:         r1[93] = r3;
  567880:         r3 = {'inertialSensors': 'जड़त्वीय सेंसर', 'nonInertialSensors': 'गैर-जड़त्वीय सेंसर', 'vision': 'विज़न', 'watch': 'वॉच', 'otherSensors': 'अन्य सेंसर', 'deviceProperties': 'डिवाइस गुण', 'bluetoothBeacons': 'ब्लूटूथ डिवाइस'};
  567881:         r1[94] = r3;
  567882:         r2[18] = r1;
  567883:         r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें', 'restoreSettingsMessage': 'क्या आप वाकई सभी सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करना चाहते हैं? आपके एकत्रित डेटा पर कोई प्रभाव नहीं पड़ेगा।', 'restore': 'पुनर्स्थापित करें', 'sendPhotos': 'छवियाँ भेजें', 'sendPhotosSubtitle': 'कैमरा सक्षम होने पर पेलोड में छवियाँ शामिल करें। छवियाँ JPEG बाइट्स की base64 स्ट्रिंग में एन्कोड की जाती हैं। वीडियो मोड समर्थित नहीं है।', 'streamDescription': 'रिकॉर्डिंग के दौरान डेटा Sensor Logger Cloud पर स्ट्रीम होता है, जहाँ आप इसे Mission Control में लाइव देख सकते हैं और रिकॉर्डिंग के दौरान और बाद में प्रति घंटे की zip फ़ाइलों के रूप में डाउनलोड कर सकते हैं।', 'streamEnableSubtitle': 'हर रिकॉर्डिंग को उसके Stre
  567884:         r3 = {'enable': 'Stream सक्षम करें', 'storageExplanation': 'संग्रहीत Streams आपके क्लाउड स्टोरेज में गिने जाते हैं।', 'tipAccess': 'Mission Control में ऑनलाइन लाइव देखें। हर घंटे की फ़ाइलें डाउनलोड करें या API से सब कुछ एक्सेस करें।', 'tipPrivacy': 'Streams निजी हैं, लेकिन लिंक वाला कोई भी व्यक्ति उन्हें रिकॉर्डिंग के दौरान और बाद में देख सकता है। एक्सेस हटाने के लिए लिंक रीसेट करें।', 'tipStorage': 'अगर आपका क्लाउड स्टोरेज भर जाता है, तो स्ट्रीमिंग रुक जाती है, लेकिन आपकी रिकॉर्डिंग जारी रहती है।', 'tipConnection': 'कनेक्शन टूटने पर कुछ मिनट का डेटा बफ़र होता है और कनेक्शन लौटने पर भेजा जाता है। लोकल कॉपी हमेशा पूरी रहती है।', 'learnMore': 'Streams के बारे में और जानें'};
  567885:         r1[12] = r3;
  567886:         r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिकोडर', 'additionalData': 'अतिरिक्त डेटा', 'camera': 'कैमरा', 'watch': 'Apple Watch', 'checkpoint': 'चेकपॉइंट', 'standardisation': 'मानकीकरण', 'httpPush': 'HTTP पुश', 'mqttPublishing': 'MQTT पब्लिशिंग', 'mqttSubscription': 'MQTT सब्सक्रिप्शन', 'pushInterruptions': 'रुकावटें', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'सैंपलिंग फ्रीक्वेंसी', 'samplingReference': 'सैंपलिंग संदर्भ', 'sensorSections': 'सेंसर अनुभाग', 'annotationPresets': 'एनोटेशन प्रीसेट', 'exportShareRestore': 'निर्यात, साझा करें और पुनर्स्थापित करें', 'deviceSettings': 'डिवाइस सेटिंग्स', 'language': 'भाषा', 'manageStreams': 'Streams प्रबंधित करें', 'streamTips': 'Stream सु
~~~

#### Hit cluster 11: pseudo-source lines 568160–568160

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568153:         r2[14] = r1;
  568154:         r1 = {'sectionCustomise': 'Tùy chỉnh', 'sectionUpgrades': 'Nâng cấp', 'sectionResources': 'Tài nguyên', 'sectionReferences': 'Tham khảo', 'sectionSupport': 'Hỗ trợ', 'sectionInfo': 'Thông tin', 'theme': 'Giao diện', 'colours': 'Màu sắc', 'subscribe': 'Đăng ký', 'subscribeSubtext': 'Tính năng trả phí bổ sung', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Cho Nghiên cứu, Câu chuyện & Sao lưu', 'appIcon': 'Biểu tượng ứng dụng', 'appIconSubtext': 'Thay đổi biểu tượng', 'language': 'Ngôn ngữ', 'languageSubtext': 'Thay đổi ngôn ngữ', 'helpMe': 'Giúp tôi!', 'helpSubtext': 'Tài liệu hữu ích', 'feedback': 'Phản hồi', 'feedbackSubtext': 'Giúp cải thiện Sensor Logger', 'resources': 'Tài nguyên', 'resourcesSubtext': 'Hướng dẫn & mã mẫu', 'whatsNew': 'Có gì mới', 'whatsNewSubtext': 'Ghi chú phát hành', 'privacy': 'Quyền riêng tư', 'privacySubtext': 'Tóm tắt: Dữ liệu của bạn được giữ riêng
  568155:         r2[15] = r1;
  568156:         r1 = {'waitingForData': 'Đang chờ dữ liệu', 'waitingForDataSubtitle': 'Đang chờ giá trị được báo cáo từ cảm biến.', 'noPlottableData': 'Không có dữ liệu để vẽ', 'noPlottableDataSubtitle': 'Dữ liệu Bluetooth này không chứa trường nào có thể vẽ biểu đồ.', 'selectData': 'Chọn dữ liệu', 'samples': 'Mẫu', 'connectingDevice': 'Đang kết nối với thiết bị để lấy thêm dữ liệu.', 'totalAccelerationWarning': 'Sensor Logger đang hiển thị gia tốc tổng (bao gồm trọng lực) vì thiết bị của bạn thiếu cảm biến để ghi gia tốc không có trọng lực.', 'compassCalibrationWarning': "Cả 'Hiệu chuẩn la bàn' và 'Hiệu chuẩn chuyển động & Khoảng cách' cần được bật trong Cài đặt > Quyền riêng tư & Bảo mật > Dịch vụ vị trí > Dịch vụ hệ thống, nếu không dữ liệu sẽ được báo cáo là 0 hoặc tệp sẽ trống.", 'latestReadings': 'Số đọc mới nhất', 'waitingForSensor': 'Đang chờ nhận dữ liệu từ cảm biến...', 'liveReadings':
  568157:         r2[16] = r1;
  568158:         r1 = {'annotationHint': 'Để thêm chú thích trong phiên ghi, nhấn biểu tượng bút chì trên màn hình Ghi dữ liệu. Nhấn và giữ để điều khiển thời lượng.', 'loadingData': 'Đang tải %{progress}%', 'samplingThinned': 'Đang hiển thị toàn bộ dữ liệu. Lấy mẫu 1:%{stride}.', 'samplingCutOff': 'Đang hiển thị %{percent}% dữ liệu đầu tiên.', 'samplingCutOffThinned': 'Đang hiển thị %{percent}% dữ liệu đầu tiên. Lấy mẫu 1:%{stride}.', 'samplingInfoTitle': 'Dữ liệu đã lấy mẫu', 'samplingInfo': 'Để biểu đồ luôn nhanh, biểu đồ hiển thị 1 trên mỗi %{stride} mẫu. Hãy xuất bản ghi để có tất cả các mẫu.', 'samplingLoadAll': 'Nhấn để tải tất cả.', 'samplingMetricsFootnote': 'Các chỉ số này được tính từ các mẫu đang hiển thị.', 'exportPlot': 'Xuất biểu đồ', 'secondsElapsed': 'Giây đã trôi qua', 'buildDashboard': 'Xây dựng bảng điều khiển', 'stopPlaying': 'Dừng phát', 'startPlaying': 'Bắt đầu phát', 'noIm
  568159:         r2[17] = r1;
  568160:         r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriting': 'Chỉ Truyền Phát, Không Lưu Bản Ghi Cục Bộ', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Đã bỏ dữ liệu', 'pushInterruptionNotificationBody': 'Dữ liệu không đến được. Hãy kiểm tra kết nối và máy chủ của bạn.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (gửi lần cuối %{time})', 'coordinatesCloaked': 'Tọa độ đã che', 'checkpointEnabledHour': 'Đã bật điểm kiểm tra mỗi giờ', 'checkpointEnabledHours': 'Đã bật điểm kiểm tra mỗi %{value} giờ', 'checkpointEnabledSchedule': 'Đã bật điểm kiểm tra %{value}', 'ntpEnabled': 'Đã bật NTP', 'locationPrew
  568161:         r3 = {'studyActive': 'Nghiên cứu đang hoạt động', 'studyActiveMessage': 'Đang tham gia "%{studyName}". Cài đặt được quy định. Nhấn để biết thêm.', 'studySettingsLocked': 'Cấu hình ở đây được quy định bởi người nghiên cứu. Rời khỏi nghiên cứu để thay đổi.', 'exporting': 'Đang xuất bản ghi...', 'uploading': 'Đang tải bản ghi lên: %{progress}%', 'keepAppOpen': 'Giữ ứng dụng mở cho đến khi tải lên hoàn tất.'};
  568162:         r1[93] = r3;
  568163:         r3 = {'inertialSensors': 'Cảm biến quán tính', 'nonInertialSensors': 'Cảm biến phi quán tính', 'vision': 'Thị giác', 'watch': 'Đồng hồ', 'otherSensors': 'Cảm biến khác', 'deviceProperties': 'Thuộc tính thiết bị', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568164:         r1[94] = r3;
  568165:         r2[18] = r1;
  568166:         r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage': 'Bạn có chắc chắn muốn khôi phục tất cả cài đặt về mặc định không? Dữ liệu đã thu thập sẽ không bị ảnh hưởng.', 'restore': 'Khôi phục', 'sendPhotos': 'Gửi hình ảnh', 'sendPhotosSubtitle': 'Bao gồm hình ảnh trong gói tin khi Camera được bật. Hình ảnh được mã hóa dưới dạng chuỗi base64 của byte JPEG. Chế độ video không được hỗ trợ.', 'streamDescription': 'Trong khi ghi, dữ liệu được truyền đến Sensor Logger Cloud, nơi bạn có thể xem trực tiếp trong Mission Control và tải xuống dưới dạng tệp zip theo giờ, trong và sau khi ghi.', 'streamEnableSubtitle': 'Mỗi bản ghi có một liên kết riêng tư đến Stream của nó. Bất kỳ ai có liên kết đều có thể xem, v
  568167:         r3 = {'enable': 'Bật Stream', 'storageExplanation': 'Các Stream đã lưu được tính vào dung lượng đám mây của bạn.', 'tipAccess': 'Xem trực tiếp trực tuyến trong Mission Control. Tải xuống các tệp theo giờ hoặc truy cập mọi thứ bằng API.', 'tipPrivacy': 'Stream là riêng tư, nhưng bất kỳ ai có liên kết đều có thể xem, cả trong và sau khi ghi. Đặt lại liên kết để thu hồi quyền truy cập.', 'tipStorage': 'Nếu dung lượng đám mây đầy, việc truyền dữ liệu sẽ dừng nhưng bản ghi của bạn vẫn tiếp tục.', 'tipConnection': 'Nếu mất kết nối, vài phút dữ liệu sẽ được lưu đệm và gửi khi có kết nối trở lại. Bản sao cục bộ luôn đầy đủ.', 'learnMore': 'Tìm hiểu thêm về Streams'};
  568168:         r1[12] = r3;
  568169:         r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉnh', 'additionalData': 'Dữ liệu bổ sung', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Điểm kiểm tra', 'standardisation': 'Chuẩn hóa', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gián đoạn', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Tần số lấy mẫu', 'samplingReference': 'Tham chiếu lấy mẫu', 'sensorSections': 'Phần cảm biến', 'annotationPresets': 'Mẫu chú thích', 'exportShareRestore': 'Xuất, Chia sẻ & Khôi phục', 'deviceSettings': 'Cài đặt thiết bị', 'language': 'Ngôn ngữ', 'manageStreams': 'Quản lý Stream', 'streamTips': 'Mẹo về Stream', 'au
~~~

#### Hit cluster 12: pseudo-source lines 568443–568443

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568436:         r2[14] = r1;
  568437:         r1 = {'sectionCustomise': 'Özelleştir', 'sectionUpgrades': 'Yükseltmeler', 'sectionResources': 'Kaynaklar', 'sectionReferences': 'Referanslar', 'sectionSupport': 'Destek', 'sectionInfo': 'Bilgi', 'theme': 'Tema', 'colours': 'Renkler', 'subscribe': 'Abone Ol', 'subscribeSubtext': 'Ek ücretli özellikler', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Çalışmalar, Hikayeler ve Yedekleme için', 'appIcon': 'Uygulama Simgesi', 'appIconSubtext': 'Simgeyi Değiştir', 'language': 'Dil', 'languageSubtext': 'Dili Değiştir', 'helpMe': 'Yardım Edin!', 'helpSubtext': 'Faydalı belgeler', 'feedback': 'Geri Bildirim', 'feedbackSubtext': "Sensor Logger'ı iyileştirin", 'resources': 'Kaynaklar', 'resourcesSubtext': 'Öğreticiler ve örnek kod', 'whatsNew': 'Yenilikler', 'whatsNewSubtext': 'Sürüm notları', 'privacy': 'Gizlilik', 'privacySubtext': 'Özet: Verileriniz gizli kalır', 'terms': 'Hizmet Şartl
  568438:         r2[15] = r1;
  568439:         r1 = {'waitingForData': 'Veri Bekleniyor', 'waitingForDataSubtitle': 'Sensörlerden değerlerin raporlanması bekleniyor.', 'noPlottableData': 'Çizilebilir Veri Yok', 'noPlottableDataSubtitle': 'Bu Bluetooth verisi çizilebilir alan içermiyor.', 'selectData': 'Veri Seç', 'samples': 'Örnekler', 'connectingDevice': 'Ek veri için cihaza bağlanılıyor.', 'totalAccelerationWarning': 'Sensor Logger toplam ivmeyi (yerçekimi dahil) gösteriyor çünkü cihazınızda yerçekimsiz ivme kaydetmek için gerekli sensörler bulunmuyor.', 'compassCalibrationWarning': "Hem 'Pusula Kalibrasyonu' hem de 'Hareket Kalibrasyonu ve Mesafe' Ayarlar > Gizlilik ve Güvenlik > Konum Servisleri > Sistem Servisleri'nde etkinleştirilmelidir, aksi takdirde veri 0 olarak raporlanır veya dosyalar boş olur.", 'latestReadings': 'Son Okumalar', 'waitingForSensor': 'Sensörden veri alınması bekleniyor...', 'liveReadings': 'Bu sens
  568440:         r2[16] = r1;
  568441:         r1 = {'annotationHint': 'Kayıt oturumu sırasında açıklama eklemek için Kaydedici ekranındaki kalem simgesine dokunun. Süreyi kontrol etmek için basılı tutun.', 'loadingData': 'Yükleniyor %{progress}%', 'samplingThinned': 'Tüm veriler gösteriliyor. Örnekleme 1:%{stride}.', 'samplingCutOff': 'Verilerin ilk %{percent}% kısmı gösteriliyor.', 'samplingCutOffThinned': 'Verilerin ilk %{percent}% kısmı gösteriliyor. Örnekleme 1:%{stride}.', 'samplingInfoTitle': 'Örneklenmiş veri', 'samplingInfo': "Grafiklerin hızlı kalması için grafik her %{stride} örnekten 1'ini gösterir. Tüm örnekleri almak için kaydı dışa aktarın.", 'samplingLoadAll': 'Tümünü yüklemek için dokunun.', 'samplingMetricsFootnote': 'Bu ölçümler gösterilen örneklerden hesaplanır.', 'exportPlot': 'Grafiği Dışa Aktar', 'secondsElapsed': 'Geçen Saniye', 'buildDashboard': 'Pano Oluştur', 'stopPlaying': 'Oynatmayı Durdur', 'star
  568442:         r2[17] = r1;
  568443:         r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting': 'Yalnızca Akış, Yerel Kayıt Yok', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Veri Kaybedildi', 'pushInterruptionNotificationBody': 'Veriler ulaşmıyor. Bağlantınızı ve sunucunuzu kontrol edin.', 'mqttSubscribe': 'MQTT Abone Ol', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (son gönderim %{time})', 'coordinatesCloaked': 'Koordinatlar Gizlendi', 'checkpointEnabledHour': 'Kontrol Noktası Etkin (Saatte Bir)', 'checkpointEnabledHours': 'Kontrol Noktası Etkin (%{value} Saatte Bir)', 'checkpointEnabledSchedule': 'Kontrol Noktası Etkin (%{value})', 'ntpEnabled': 'NTP Etkin', 'locatio
  568444:         r3 = {'studyActive': 'Çalışma Aktif', 'studyActiveMessage': '"%{studyName}" çalışmasına katılım. Ayarlar belirlenmiş. Daha fazlası için dokunun.', 'studySettingsLocked': 'Buradaki yapılandırma araştırmacı tarafından belirlenmiştir. Bunları değiştirmek için çalışmadan ayrılın.', 'exporting': 'Kayıt Dışa Aktarılıyor...', 'uploading': 'Kayıt Yükleniyor: %{progress}%', 'keepAppOpen': 'Yükleme tamamlanana kadar uygulamayı açık tutun.'};
  568445:         r1[93] = r3;
  568446:         r3 = {'inertialSensors': 'Atalet Sensörleri', 'nonInertialSensors': 'Atalet Dışı Sensörler', 'vision': 'Görüntü', 'watch': 'Saat', 'otherSensors': 'Diğer Sensörler', 'deviceProperties': 'Cihaz Özellikleri', 'bluetoothBeacons': 'Bluetooth İşaretçileri'};
  568447:         r1[94] = r3;
  568448:         r2[18] = r1;
  568449:         r1 = {'language': 'Dil', 'troubleshooting': 'Sorun giderme için tszheichoi.com/sensorloggerhelp adresini ziyaret etmek üzere dokunun', 'resetToDefaults': 'Varsayılanlara Sıfırla', 'restoreSettingsTitle': 'Ayarları Varsayılanlara Geri Yükle', 'restoreSettingsMessage': 'Tüm ayarları varsayılan değerlerine geri yüklemek istediğinizden emin misiniz? Topladığınız veriler bundan etkilenmeyecektir.', 'restore': 'Geri Yükle', 'sendPhotos': 'Görüntü Gönder', 'sendPhotosSubtitle': 'Kamera etkinken yüke görüntüleri dahil edin. Görüntüler JPEG baytlarının base64 dizesi olarak kodlanır. Video modu desteklenmez.', 'streamDescription': "Kayıt sırasında veriler Sensor Logger Cloud'a aktarılır; burada verileri Mission Control'de canlı izleyebilir, kayıt sırasında ve sonrasında saatlik zip dosyaları olarak indirebilirsiniz.", 'streamEnableSubtitle': "Her kayıt, Stream'ine özel bir bağlantı alır. B
  568450:         r3 = {'enable': "Stream'i Etkinleştir", 'storageExplanation': "Saklanan Stream'ler bulut depolama alanınızdan düşülür.", 'tipAccess': "Mission Control'de çevrimiçi canlı izleyin. Saatlik dosyaları indirin veya bir API ile her şeye erişin.", 'tipPrivacy': "Stream'ler özeldir, ancak bağlantıya sahip herkes kayıt sırasında ve sonrasında görüntüleyebilir. Erişimi iptal etmek için bağlantıyı sıfırlayın.", 'tipStorage': 'Bulut depolama alanınız dolarsa veri akışı durur ama kaydınız devam eder.', 'tipConnection': 'Bağlantı kesilirse birkaç dakikalık veri arabelleğe alınır ve bağlantı geri geldiğinde gönderilir. Yerel kopya her zaman eksiksizdir.', 'learnMore': 'Streams hakkında daha fazla bilgi'};
  568451:         r1[12] = r3;
  568452:         r3 = {'recordingMechanism': 'Kayıt Mekanizması', 'recordingWorkflow': 'Kayıt İş Akışı', 'timestamps': 'Zaman Damgaları', 'clock': 'Saat', 'microphone': 'Mikrofon', 'location': 'Konum', 'bluetooth': 'Bluetooth', 'customDecoders': 'Özel Kod Çözücüler', 'additionalData': 'Ek Veri', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Kontrol Noktası', 'standardisation': 'Standardizasyon', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Yayınlama', 'mqttSubscription': 'MQTT Aboneliği', 'pushInterruptions': 'Kesintiler', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Örnekleme Frekansları', 'samplingReference': 'Örnekleme Referansı', 'sensorSections': 'Sensör Bölümleri', 'annotationPresets': 'Açıklama Ön Ayarları', 'exportShareRestore': 'Dışa Aktar, Paylaş ve Geri Yükle', 'deviceSettings': 'Cihaz Ayarları', 'language': 'Dil', 'manageStreams': "Stream'leri Yönet", 'streamTi
~~~

#### Hit cluster 13: pseudo-source lines 568726–568726

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568719:         r2[14] = r1;
  568720:         r1 = {'sectionCustomise': 'Kustomisasi', 'sectionUpgrades': 'Peningkatan', 'sectionResources': 'Sumber Daya', 'sectionReferences': 'Referensi', 'sectionSupport': 'Dukungan', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Warna', 'subscribe': 'Berlangganan', 'subscribeSubtext': 'Fitur berbayar tambahan', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Untuk Studi, Cerita & Backup', 'appIcon': 'Ikon Aplikasi', 'appIconSubtext': 'Ubah Ikon', 'language': 'Bahasa', 'languageSubtext': 'Ubah Bahasa', 'helpMe': 'Bantu Saya!', 'helpSubtext': 'Dokumentasi yang berguna', 'feedback': 'Umpan Balik', 'feedbackSubtext': 'Bantu tingkatkan Sensor Logger', 'resources': 'Sumber Daya', 'resourcesSubtext': 'Tutorial & kode contoh', 'whatsNew': 'Yang Baru', 'whatsNewSubtext': 'Catatan rilis', 'privacy': 'Privasi', 'privacySubtext': 'Ringkasan: Data Anda tetap pribadi', 'terms': 'Ketentuan Layana
  568721:         r2[15] = r1;
  568722:         r1 = {'waitingForData': 'Menunggu Data', 'waitingForDataSubtitle': 'Menunggu nilai dilaporkan oleh sensor.', 'noPlottableData': 'Tidak Ada Data yang Dapat Digrafik', 'noPlottableDataSubtitle': 'Data Bluetooth ini tidak mengandung bidang yang dapat digrafik.', 'selectData': 'Pilih Data', 'samples': 'Sampel', 'connectingDevice': 'Menghubungkan ke perangkat untuk data tambahan.', 'totalAccelerationWarning': 'Sensor Logger menampilkan akselerasi total (termasuk gravitasi) karena perangkat Anda tidak memiliki sensor untuk merekam akselerasi tanpa gravitasi.', 'compassCalibrationWarning': "Baik 'Kalibrasi Kompas' maupun 'Kalibrasi Gerakan & Jarak' perlu diaktifkan di Pengaturan > Privasi & Keamanan > Layanan Lokasi > Layanan Sistem, jika tidak data akan dilaporkan sebagai 0 atau file akan kosong.", 'latestReadings': 'Pembacaan Terbaru', 'waitingForSensor': 'Menunggu data dari sensor...
  568723:         r2[16] = r1;
  568724:         r1 = {'annotationHint': 'Untuk menambahkan anotasi selama sesi rekaman, ketuk ikon pensil di layar Perekam. Tekan dan tahan untuk mengontrol durasi.', 'loadingData': 'Memuat %{progress}%', 'samplingThinned': 'Menampilkan semua data. Pengambilan sampel 1:%{stride}.', 'samplingCutOff': 'Menampilkan %{percent}% pertama data.', 'samplingCutOffThinned': 'Menampilkan %{percent}% pertama data. Pengambilan sampel 1:%{stride}.', 'samplingInfoTitle': 'Data sampel', 'samplingInfo': 'Agar plot tetap cepat, plot menampilkan 1 dari setiap %{stride} sampel. Ekspor rekaman untuk mendapatkan semua sampel.', 'samplingLoadAll': 'Ketuk untuk memuat semua.', 'samplingMetricsFootnote': 'Metrik ini dihitung dari sampel yang ditampilkan.', 'exportPlot': 'Ekspor Grafik', 'secondsElapsed': 'Detik Berlalu', 'buildDashboard': 'Bangun Dasbor', 'stopPlaying': 'Berhenti Memutar', 'startPlaying': 'Mulai Memutar
  568725:         r2[17] = r1;
  568726:         r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting': 'Hanya Streaming, Tanpa Rekaman Lokal', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Terbuang', 'pushInterruptionNotificationBody': 'Data tidak sampai. Periksa koneksi dan server Anda.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (terakhir dikirim %{time})', 'coordinatesCloaked': 'Koordinat Disamarkan', 'checkpointEnabledHour': 'Titik Periksa Aktif Setiap Jam', 'checkpointEnabledHours': 'Titik Periksa Aktif Setiap %{value} Jam', 'checkpointEnabledSchedule': 'Titik Periksa Aktif (%{value})', 'ntpEnabled': 'NTP Aktif', 'locationPrewarmin
  568727:         r3 = {'studyActive': 'Studi Aktif', 'studyActiveMessage': 'Berpartisipasi dalam "%{studyName}". Pengaturan ditentukan. Ketuk untuk info lebih lanjut.', 'studySettingsLocked': 'Konfigurasi di sini ditentukan oleh peneliti. Keluar dari studi untuk mengubahnya.', 'exporting': 'Mengekspor Rekaman...', 'uploading': 'Mengunggah Rekaman: %{progress}%', 'keepAppOpen': 'Biarkan aplikasi terbuka sampai unggahan selesai.'};
  568728:         r1[93] = r3;
  568729:         r3 = {'inertialSensors': 'Sensor Inersia', 'nonInertialSensors': 'Sensor Non-inersia', 'vision': 'Penglihatan', 'watch': 'Jam Tangan', 'otherSensors': 'Sensor Lainnya', 'deviceProperties': 'Properti Perangkat', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568730:         r1[94] = r3;
  568731:         r2[18] = r1;
  568732:         r1 = {'language': 'Bahasa', 'troubleshooting': 'Untuk pemecahan masalah, ketuk untuk mengunjungi tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Atur Ulang ke Default', 'restoreSettingsTitle': 'Kembalikan Pengaturan ke Default', 'restoreSettingsMessage': 'Apakah Anda yakin ingin mengembalikan semua pengaturan ke default? Data yang telah dikumpulkan tidak akan terpengaruh.', 'restore': 'Kembalikan', 'sendPhotos': 'Kirim Gambar', 'sendPhotosSubtitle': 'Sertakan gambar dalam payload saat Kamera aktif. Gambar dikodekan dalam string base64 dari byte JPEG. Mode video tidak didukung.', 'streamDescription': 'Selama perekaman, data dialirkan ke Sensor Logger Cloud, tempat Anda dapat menontonnya secara langsung di Mission Control dan mengunduhnya sebagai file zip per jam, selama dan setelah perekaman.', 'streamEnableSubtitle': 'Setiap rekaman mendapat tautan pribadi ke Stream-nya. Si
  568733:         r3 = {'enable': 'Aktifkan Stream', 'storageExplanation': 'Stream yang tersimpan dihitung dalam penyimpanan cloud Anda.', 'tipAccess': 'Tonton langsung secara online di Mission Control. Unduh file per jam atau akses semuanya dengan API.', 'tipPrivacy': 'Stream bersifat pribadi, tetapi siapa pun yang memiliki tautan dapat melihatnya, selama dan setelah perekaman. Reset tautan untuk mencabut akses.', 'tipStorage': 'Jika penyimpanan cloud Anda penuh, streaming berhenti tetapi perekaman Anda tetap berjalan.', 'tipConnection': 'Jika koneksi terputus, beberapa menit data disimpan sementara dan dikirim saat koneksi kembali. Salinan lokal selalu lengkap.', 'learnMore': 'Pelajari lebih lanjut tentang Streams'};
  568734:         r1[12] = r3;
  568735:         r3 = {'recordingMechanism': 'Mekanisme Perekaman', 'recordingWorkflow': 'Alur Kerja Perekaman', 'timestamps': 'Tanda Waktu', 'clock': 'Jam', 'microphone': 'Mikrofon', 'location': 'Lokasi', 'bluetooth': 'Bluetooth', 'customDecoders': 'Dekoder Kustom', 'additionalData': 'Data Tambahan', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Titik Periksa', 'standardisation': 'Standardisasi', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gangguan', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frekuensi Sampling', 'samplingReference': 'Referensi Sampling', 'sensorSections': 'Bagian Sensor', 'annotationPresets': 'Preset Anotasi', 'exportShareRestore': 'Ekspor, Bagikan & Pulihkan', 'deviceSettings': 'Pengaturan Perangkat', 'language': 'Bahasa', 'manageStreams': 'Kelola Stream', 'streamTips': 'Tips
~~~

#### Hit cluster 14: pseudo-source lines 1440605–1440606

Nearby function markers: toggleRecordingStart (line 1440365); ?anon_0_toggleRecordingStart (line 1440371); ?anon_0_toggleRecordingStart (line 1440379); runRecordingStart (line 1440554); ?anon_2_runRecordingStart (line 1440560); ?anon_2_runRecordingStart (line 1440587)

~~~text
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
~~~

### Bluetooth entitlement/limit symbols and strings

Matches: 17

#### Hit cluster 1: pseudo-source lines 565330–565330

Nearby function markers: get (line 565099); get (line 565137); addLocaleListener (line 565144); addCalendarListener (line 565153); removeSubscription (line 565163); get (line 565197); get (line 565207)

~~~text
  565323:         r2[14] = r1;
  565324:         r1 = {'sectionCustomise': 'Customise', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Resources', 'sectionReferences': 'References', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Colours', 'subscribe': 'Subscribe', 'subscribeSubtext': 'Additional paid features', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'For Studies, Stories & Backup', 'appIcon': 'App Icon', 'appIconSubtext': 'Change the Icon', 'language': 'Language', 'languageSubtext': 'Change the Language', 'helpMe': 'Help Me!', 'helpSubtext': 'Useful documentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Help improve Sensor Logger', 'resources': 'Resources', 'resourcesSubtext': 'Tutorials & sample code', 'whatsNew': "What's New", 'whatsNewSubtext': 'Release notes', 'healthCheck': 'Health Check', 'healthCheckSubtext': 'Diagnose Recording Issues', 'privacy': 'Privacy', 'privacy
  565325:         r2[15] = r1;
  565326:         r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'samples': 'Samples', 'connectingDevice': 'Connecting to device for additional data.', 'totalAccelerationWarning': 'Sensor Logger is showing total acceleration (including gravity) as your device lacks the sensors to record acceleration without gravity.', 'compassCalibrationWarning': "Both 'Compass Calibration' and 'Motion Calibration & Distance' need to be enabled in Settings > Privacy & Security > Location Services > System Services, else data will be reported as 0 or files will be empty.", 'latestReadings': 'Latest Readings', 'waitingForSensor': 'Waiting to receive data from sensor...', 'liveReadings':
  565327:         r2[16] = r1;
  565328:         r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Sampling at 1:%{stride}.', 'samplingCutOff': 'Showing first %{percent}% of data.', 'samplingCutOffThinned': 'Showing first %{percent}% of data. Sampling at 1:%{stride}.', 'samplingInfoTitle': 'Sampled data', 'samplingInfo': 'To keep plotting fast, the plot shows 1 in every %{stride} samples. Export the recording to get every sample.', 'samplingLoadAll': 'Tap to load all.', 'samplingMetricsFootnote': 'These metrics are calculated from the samples shown.', 'exportPlot': 'Export Plot', 'secondsElapsed': 'Seconds Elapsed', 'buildDashboard': 'Build Dashboard', 'stopPlaying': 'Stop Playing', 'startPlaying': 'Start Playing', 'noImages': 'No Images', 'noImage
  565329:         r2[17] = r1;
  565330:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Loc
  565331:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565332:         r1[93] = r3;
  565333:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565334:         r1[94] = r3;
  565335:         r2[18] = r1;
  565336:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards y
  565337:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565338:         r1[12] = r3;
  565339:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'strea
~~~

#### Hit cluster 2: pseudo-source lines 565611–565611

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565604:         r3 = {'newest': 'Más Reciente', 'oldest': 'Más Antiguo', 'longestDuration': 'Mayor Duración', 'shortestDuration': 'Menor Duración', 'nameAZ': 'Nombre (A-Z)', 'nameZA': 'Nombre (Z-A)'};
  565605:         r1[15] = r3;
  565606:         r2[14] = r1;
  565607:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Mejoras', 'sectionResources': 'Recursos', 'sectionReferences': 'Referencias', 'sectionSupport': 'Soporte', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Colores', 'subscribe': 'Suscripción', 'subscribeSubtext': 'Funciones premium', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudios, Historias y Respaldo', 'appIcon': 'Icono de la app', 'appIconSubtext': 'Cambiar el Icono', 'helpMe': 'Ayuda', 'helpSubtext': 'Documentación útil', 'feedback': 'Comentarios', 'feedbackSubtext': 'Ayuda a mejorar Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriales y código', 'whatsNew': 'Novedades', 'whatsNewSubtext': 'Notas de la versión', 'privacy': 'Privacidad', 'privacySubtext': 'tldr: Tus datos son privados', 'terms': 'Términos del Servicio', 'termsSubtext': 'tldr: La letra pequeña', 'aboutItem': 'Ac
  565608:         r2[15] = r1;
  565609:         r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar Datos', 'samples': 'Muestras', 'connectingDevice': 'Conectando al dispositivo para datos adicionales.', 'totalAccelerationWarning': 'Sensor Logger muestra aceleración total (incluida gravedad) ya que tu dispositivo carece de sensores para aceleración sin gravedad.', 'compassCalibrationWarning': "'Calibración de Brújula' y 'Calibración de Movimiento y Distancia' deben estar habilitadas en Ajustes > Privacidad > Servicios de Ubicación > Servicios del Sistema, sino se reportarán como 0 o los archivos estarán vacíos.", 'latestReadings': 'Últimas Lecturas', 'waitingForSensor': 'Esperando datos del sensor...', 'liveReadings': '
  565610:         r2[16] = r1;
  565611:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'l
  565612:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565613:         r1[93] = r3;
  565614:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565615:         r1[94] = r3;
  565616:         r2[17] = r1;
  565617:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enl
  565618:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565619:         r1[12] = r3;
  565620:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips':
~~~

#### Hit cluster 3: pseudo-source lines 565896–565896

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565889:         r2[14] = r1;
  565890:         r1 = {'sectionCustomise': '自定义', 'sectionUpgrades': '升级', 'sectionResources': '资源', 'sectionReferences': '参考', 'sectionSupport': '支持', 'sectionInfo': '信息', 'theme': '主题', 'colours': '颜色', 'subscribe': '订阅', 'subscribeSubtext': '付费功能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '用于研究、故事和备份', 'appIcon': '应用图标', 'appIconSubtext': '更改图标', 'language': '语言', 'languageSubtext': '更改语言', 'helpMe': '帮助！', 'helpSubtext': '有用的文档', 'feedback': '反馈', 'feedbackSubtext': '帮助改进 Sensor Logger', 'resources': '资源', 'resourcesSubtext': '教程和示例代码', 'whatsNew': '新功能', 'whatsNewSubtext': '版本说明', 'privacy': '隐私', 'privacySubtext': '简而言之：您的数据是私密的', 'terms': '服务条款', 'termsSubtext': '简而言之：细则', 'aboutItem': '关于', 'aboutSubtext': 'Sensor Logger 网站', 'loggerLabsSubtext': '探索其他应用', 'unitReference': '单位参考', 'unitSubtext': '单位指南', 'coordinateReference': '坐标参考', 'coordinateSubtext': '轴定义指南', 'samplingReference
  565891:         r2[15] = r1;
  565892:         r1 = {'waitingForData': '等待数据', 'waitingForDataSubtitle': '等待传感器报告数值。', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'selectData': '选择数据', 'samples': '样本', 'connectingDevice': '正在连接设备以获取额外数据。', 'totalAccelerationWarning': 'Sensor Logger显示总加速度（包括重力），因为您的设备缺少记录不含重力加速度的传感器。', 'compassCalibrationWarning': '需要在"设置">"隐私与安全">"定位服务">"系统服务"中启用"指南针校准"和"运动校准与距离"，否则数据将报告为0或文件将为空。', 'latestReadings': '最新读数', 'waitingForSensor': '等待传感器数据...', 'liveReadings': '此传感器的实时读数。', 'decodedData': '解码数据', 'waitingForAdditional': '等待额外数据...', 'decodedInfo': '已解码信息。点击复制。', 'deviceInformation': '设备信息', 'deviceInformationDescription': '从已连接的设备读取。', 'sensorInformation': '传感器信息', 'sensorInfoDescription': '设备制造商提供的传感器信息。点击复制。', 'bluetoothResources': '蓝牙资源', 'analysisResources': '分析资源', 'cameraPermission': '等待相机。如果问题持续，请在设置中检查 Sensor Logger 的相机权限。', 'instantaneous': '瞬时', 'rollingA
  565893:         r2[16] = r1;
  565894:         r1 = {'annotationHint': '要在记录过程中添加注释，请点击日志屏幕上的铅笔图标。按住可控制持续时间。', 'loadingData': '正在加载 %{progress}%', 'samplingThinned': '显示全部数据。抽样 1:%{stride}。', 'samplingCutOff': '显示数据的前 %{percent}%。', 'samplingCutOffThinned': '显示数据的前 %{percent}%。抽样 1:%{stride}。', 'samplingInfoTitle': '抽样数据', 'samplingInfo': '为保持绘图流畅，图表每 %{stride} 个样本显示 1 个。导出记录即可获取全部样本。', 'samplingLoadAll': '点击加载全部。', 'samplingMetricsFootnote': '这些指标基于所显示的样本计算。', 'exportPlot': '导出图表', 'secondsElapsed': '经过秒数', 'buildDashboard': '构建故事', 'stopPlaying': '停止播放', 'startPlaying': '开始播放', 'noImages': '无图片', 'noImagesSubtitle': '此次记录期间未拍摄任何图片。要拍摄图片，相机取景框必须在屏幕上可见且手机屏幕必须开启。', 'tapToExpand': '点击图片展开', 'showingFiles': '显示 %{count} 个文件', 'imageN': '图片 %{n}', 'noData': '无数据', 'noMqttData': '此次记录期间未收到 MQTT 消息，可能是因为未发送消息或无法连接到代理。', 'noSensorData': '此传感器未报告任何数据。可能是因为缺少传感器权限或采样频率过低。', 'noSensorDataExtended': '此传感器未报告任何数据。可能是因为缺少权限、采样频率过低或此设备不支持该
  565895:         r2[17] = r1;
  565896:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording
  565897:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565898:         r1[93] = r3;
  565899:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565900:         r1[94] = r3;
  565901:         r2[18] = r1;
  565902:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null,
  565903:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565904:         r1[12] = r3;
  565905:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
~~~

#### Hit cluster 4: pseudo-source lines 566179–566179

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566172:         r2[14] = r1;
  566173:         r1 = {'sectionCustomise': '自定', 'sectionUpgrades': '升級', 'sectionResources': '資源', 'sectionReferences': '參考', 'sectionSupport': '支援', 'sectionInfo': '資訊', 'theme': '主題', 'colours': '顏色', 'subscribe': '訂閱', 'subscribeSubtext': '付費功能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '用於研究、故事和備份', 'appIcon': '應用圖標', 'appIconSubtext': '更改圖標', 'language': '語言', 'languageSubtext': '更改語言', 'helpMe': '幫助！', 'helpSubtext': '有用的檔案', 'feedback': '反饋', 'feedbackSubtext': '幫助改進 Sensor Logger', 'resources': '資源', 'resourcesSubtext': '教程和示例代碼', 'whatsNew': '新功能', 'whatsNewSubtext': '版本說明', 'privacy': '隱私', 'privacySubtext': '簡而言之：您的數據是私密的', 'terms': '服務條款', 'termsSubtext': '簡而言之：細則', 'aboutItem': '關於', 'aboutSubtext': 'Sensor Logger 網站', 'loggerLabsSubtext': '探索其他應用程式', 'unitReference': '單位參考', 'unitSubtext': '單位指南', 'coordinateReference': '座標參考', 'coordinateSubtext': '軸定義指南', 'samplingReferenc
  566174:         r2[15] = r1;
  566175:         r1 = {'waitingForData': '等待數據', 'waitingForDataSubtitle': '等待感測器報告數值。', 'noPlottableData': '無可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製字段。', 'selectData': '選擇數據', 'samples': '樣本', 'connectingDevice': '正在連接裝置以獲取額外數據。', 'totalAccelerationWarning': 'Sensor Logger顯示總加速度（包括重力），因為您的裝置缺少記錄不含重力加速度的感測器。', 'compassCalibrationWarning': '需要在"設定">"隱私與安全">"定位服務">"系統服務"中啟用"指南針校準"和"運動校準與距離"，否則數據將報告為0或檔案將為空。', 'latestReadings': '最新讀數', 'waitingForSensor': '等待感測器數據...', 'liveReadings': '此感測器的即時讀數。', 'decodedData': '解碼數據', 'waitingForAdditional': '等待額外數據...', 'decodedInfo': '已解碼資訊。點擊複製。', 'deviceInformation': '裝置資訊', 'deviceInformationDescription': '從已連接的裝置讀取。', 'sensorInformation': '感測器資訊', 'sensorInfoDescription': '裝置製造商提供的感測器資訊。點擊複製。', 'bluetoothResources': '藍牙資源', 'analysisResources': '分析資源', 'cameraPermission': '等待相機。如果問題持續，請在設定中檢查 Sensor Logger 的相機權限。', 'instantaneous': '瞬時', 'rollingA
  566176:         r2[16] = r1;
  566177:         r1 = {'annotationHint': '要在記錄過程中新增標註，請點擊日誌螢幕上的鉛筆圖標。按住可控制持續時間。', 'loadingData': '正在載入 %{progress}%', 'samplingThinned': '顯示全部數據。抽樣 1:%{stride}。', 'samplingCutOff': '顯示數據的首 %{percent}%。', 'samplingCutOffThinned': '顯示數據的首 %{percent}%。抽樣 1:%{stride}。', 'samplingInfoTitle': '抽樣數據', 'samplingInfo': '為保持繪圖流暢，圖表每 %{stride} 個樣本顯示 1 個。匯出記錄即可取得全部樣本。', 'samplingLoadAll': '點擊載入全部。', 'samplingMetricsFootnote': '這些指標根據所顯示的樣本計算。', 'exportPlot': '匯出圖表', 'secondsElapsed': '經過秒數', 'buildDashboard': '建立故事', 'stopPlaying': '停止播放', 'startPlaying': '開始播放', 'noImages': '沒有圖片', 'noImagesSubtitle': '此次記錄期間未拍攝任何圖片。要拍攝圖片，相機觀景窗必須在螢幕上可見且手機螢幕必須開啟。', 'tapToExpand': '點擊圖片展開', 'showingFiles': '顯示 %{count} 個檔案', 'imageN': '圖片 %{n}', 'noData': '沒有數據', 'noMqttData': '此次記錄期間未收到 MQTT 訊息，可能是因為未發送訊息或無法連接到代理伺服器。', 'noSensorData': '此感測器未回報任何數據。可能是因為缺少感測器權限或取樣頻率過低。', 'noSensorDataExtended': '此感測器未回報任何數據。可能是因為缺少權限、取樣頻率過低或此裝
  566178:         r2[17] = r1;
  566179:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': 
  566180:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566181:         r1[93] = r3;
  566182:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566183:         r1[94] = r3;
  566184:         r2[18] = r1;
  566185:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': n
  566186:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566187:         r1[12] = r3;
  566188:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
~~~

#### Hit cluster 5: pseudo-source lines 566462–566462

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566455:         r2[14] = r1;
  566456:         r1 = {'sectionCustomise': 'カスタマイズ', 'sectionUpgrades': 'アップグレード', 'sectionResources': 'リソース', 'sectionReferences': 'リファレンス', 'sectionSupport': 'サポート', 'sectionInfo': '情報', 'theme': 'テーマ', 'colours': 'カラー', 'subscribe': '購読', 'subscribeSubtext': '追加の有料機能', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '研究、ストーリー、バックアップのために', 'appIcon': 'アプリアイコン', 'appIconSubtext': 'アイコンを変更', 'language': '言語', 'languageSubtext': '言語を変更', 'helpMe': 'ヘルプ！', 'helpSubtext': '役立つドキュメント', 'feedback': 'フィードバック', 'feedbackSubtext': 'Sensor Loggerの改善にご協力ください', 'resources': 'リソース', 'resourcesSubtext': 'チュートリアルとサンプルコード', 'whatsNew': '新機能', 'whatsNewSubtext': 'リリースノート', 'privacy': 'プライバシー', 'privacySubtext': '要約：データは非公開', 'terms': '利用規約', 'termsSubtext': '要約：細かい規定', 'aboutItem': 'について', 'aboutSubtext': 'Sensor Loggerウェブサイト', 'loggerLabsSubtext': '他のアプリを探す', 'unitReference': '単位リファレンス', 'unitSubtext': '単位のガイド'
  566457:         r2[15] = r1;
  566458:         r1 = {'waitingForData': 'データ待機中', 'waitingForDataSubtitle': 'センサーからの値を待っています。', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'selectData': 'データを選択', 'samples': 'サンプル', 'connectingDevice': '追加データのためにデバイスに接続中。', 'totalAccelerationWarning': 'デバイスに重力なしの加速度を記録するセンサーがないため、Sensor Loggerは総加速度（重力を含む）を表示しています。', 'compassCalibrationWarning': '設定 > プライバシーとセキュリティ > 位置情報サービス > システムサービスで「コンパスの調整」と「モーションの調整と距離」の両方を有効にする必要があります。そうしないとデータが0として報告されるか、ファイルが空になります。', 'latestReadings': '最新の測定値', 'waitingForSensor': 'センサーからのデータ受信を待っています...', 'liveReadings': 'このセンサーからのライブ測定値が以下に表示されます。', 'decodedData': 'デコードされたデータ', 'waitingForAdditional': 'センサーからの追加データを待っています...', 'decodedInfo': '次の情報をデコードしました。タップしてコピーします。', 'deviceInformation': 'デバイス情報', 'deviceInformationDescription': '接続されたデバイスから読み取りました。', 'sensorInformation': 'センサー情報', 'sensorInfoDescriptio
  566459:         r2[16] = r1;
  566460:         r1 = {'annotationHint': '記録セッション中に注釈を追加するには、ロガー画面の鉛筆アイコンをタップしてください。長押しで持続時間を制御できます。', 'loadingData': '読み込み中 %{progress}%', 'samplingThinned': 'すべてのデータを表示中。サンプリング 1:%{stride}。', 'samplingCutOff': 'データの最初の%{percent}%を表示中。', 'samplingCutOffThinned': 'データの最初の%{percent}%を表示中。サンプリング 1:%{stride}。', 'samplingInfoTitle': 'サンプリングされたデータ', 'samplingInfo': 'プロットを高速に保つため、%{stride}サンプルごとに1つを表示しています。すべてのサンプルを取得するには記録をエクスポートしてください。', 'samplingLoadAll': 'タップしてすべて読み込みます。', 'samplingMetricsFootnote': 'これらの指標は表示中のサンプルから計算されています。', 'exportPlot': 'グラフをエクスポート', 'secondsElapsed': '経過秒数', 'buildDashboard': 'ストーリーを作成', 'stopPlaying': '再生停止', 'startPlaying': '再生開始', 'noImages': '画像なし', 'noImagesSubtitle': 'このセッション中に画像は記録されませんでした。画像を撮影するには、カメラのファインダーが画面に表示され、スマートフォンの画面がオンになっている必要があります。', 'tapToExpand': '画像をタップして拡大', 'showingFiles': '%{count} 個のファイルを表示', 'imageN': '画像 %{n}', 'noData': 'データなし', 'noMqttData': '
  566461:         r2[17] = r1;
  566462:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効'
  566463:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566464:         r1[93] = r3;
  566465:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566466:         r1[94] = r3;
  566467:         r2[18] = r1;
  566468:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTit
  566469:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566470:         r1[12] = r3;
  566471:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
~~~

#### Hit cluster 6: pseudo-source lines 566743–566743

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566736:         r3 = {'newest': 'Neueste', 'oldest': 'Älteste', 'longestDuration': 'Längste Dauer', 'shortestDuration': 'Kürzeste Dauer', 'nameAZ': 'Name (A-Z)', 'nameZA': 'Name (Z-A)'};
  566737:         r1[15] = r3;
  566738:         r2[14] = r1;
  566739:         r1 = {'sectionCustomise': 'Anpassen', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Ressourcen', 'sectionReferences': 'Referenzen', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Farben', 'subscribe': 'Abonnieren', 'subscribeSubtext': 'Zusätzliche kostenpflichtige Funktionen', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Für Studien, Stories & Backup', 'appIcon': 'App-Symbol', 'appIconSubtext': 'Symbol ändern', 'helpMe': 'Hilfe!', 'helpSubtext': 'Nützliche Dokumentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Helfen Sie, Sensor Logger zu verbessern', 'resources': 'Ressourcen', 'resourcesSubtext': 'Tutorials & Beispielcode', 'whatsNew': 'Neuigkeiten', 'whatsNewSubtext': 'Versionshinweise', 'privacy': 'Datenschutz', 'privacySubtext': 'Kurz gesagt: Ihre Daten bleiben privat', 'terms': 'Nutzungsbedingungen', 'termsSubtext': 'Kurz ges
  566740:         r2[15] = r1;
  566741:         r1 = {'waitingForData': 'Warten auf Daten', 'waitingForDataSubtitle': 'Warten auf Werte von den Sensoren.', 'noPlottableData': 'Keine darstellbaren Daten', 'noPlottableDataSubtitle': 'Diese Bluetooth-Daten enthalten keine darstellbaren Felder.', 'selectData': 'Daten auswählen', 'samples': 'Proben', 'connectingDevice': 'Verbinde Gerät für zusätzliche Daten.', 'totalAccelerationWarning': 'Sensor Logger zeigt die Gesamtbeschleunigung (einschließlich Schwerkraft) an, da Ihrem Gerät die Sensoren fehlen, um die Beschleunigung ohne Schwerkraft aufzuzeichnen.', 'compassCalibrationWarning': "Sowohl 'Kompass-Kalibrierung' als auch 'Bewegungs-Kalibrierung & Entfernung' müssen in Einstellungen > Datenschutz & Sicherheit > Ortungsdienste > Systemdienste aktiviert sein, sonst werden Daten als 0 gemeldet oder die Dateien sind leer.", 'latestReadings': 'Neueste Messwerte', 'waitingForSensor': 'W
  566742:         r2[16] = r1;
  566743:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': '
  566744:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566745:         r1[93] = r3;
  566746:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566747:         r1[94] = r3;
  566748:         r2[17] = r1;
  566749:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubt
  566750:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566751:         r1[12] = r3;
  566752:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageSt
~~~

#### Hit cluster 7: pseudo-source lines 567026–567026

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567019:         r3 = {'newest': 'Plus récent', 'oldest': 'Plus ancien', 'longestDuration': 'Durée la plus longue', 'shortestDuration': 'Durée la plus courte', 'nameAZ': 'Nom (A-Z)', 'nameZA': 'Nom (Z-A)'};
  567020:         r1[15] = r3;
  567021:         r2[14] = r1;
  567022:         r1 = {'sectionCustomise': 'Personnaliser', 'sectionUpgrades': 'Mises à niveau', 'sectionResources': 'Ressources', 'sectionReferences': 'Références', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Thème', 'colours': 'Couleurs', 'subscribe': "S'abonner", 'subscribeSubtext': 'Fonctionnalités payantes supplémentaires', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Pour les études, histoires et sauvegarde', 'appIcon': "Icône de l'application", 'appIconSubtext': "Changer l'icône", 'helpMe': 'Aidez-moi !', 'helpSubtext': 'Documentation utile', 'feedback': 'Commentaires', 'feedbackSubtext': 'Aidez à améliorer Sensor Logger', 'resources': 'Ressources', 'resourcesSubtext': 'Tutoriels et exemples de code', 'whatsNew': 'Nouveautés', 'whatsNewSubtext': 'Notes de version', 'privacy': 'Confidentialité', 'privacySubtext': 'tldr : Vos données restent privées', 'terms': "Conditio
  567023:         r2[15] = r1;
  567024:         r1 = {'waitingForData': 'En attente de données', 'waitingForDataSubtitle': 'En attente des valeurs rapportées par les capteurs.', 'noPlottableData': 'Aucune donnée traçable', 'noPlottableDataSubtitle': 'Ces données Bluetooth ne contiennent aucun champ traçable.', 'selectData': 'Sélectionner les données', 'samples': 'Échantillons', 'connectingDevice': "Connexion à l'appareil pour des données supplémentaires.", 'totalAccelerationWarning': "Sensor Logger affiche l'accélération totale (y compris la gravité) car votre appareil n'a pas les capteurs nécessaires pour enregistrer l'accélération sans gravité.", 'compassCalibrationWarning': "'Calibration de la boussole' et 'Calibration du mouvement et distance' doivent être activés dans Réglages > Confidentialité et sécurité > Services de localisation > Services système, sinon les données seront rapportées comme 0 ou les fichiers seront vid
  567025:         r2[16] = r1;
  567026:         r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdues', 'skipWriting': "Diffusion Uniquement, Pas d'Enregistrement Local", 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push : Données perdues', 'pushInterruptionNotificationBody': 'Les données ne passent pas. Vérifiez votre connexion et votre serveur.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (dernier envoi %{time})', 'coordinatesCloaked': 'Coordonnées masquées', 'checkpointEnabledHour': 'Checkpoint activé toutes les heures', 'checkpointEnabledHours': 'Checkpoint activé toutes les %{value} heures', 'checkpointEnabledSchedule': 'Checkpoint activé : 
  567027:         r3 = {'studyActive': 'Étude active', 'studyActiveMessage': 'Participation à "%{studyName}". Les paramètres sont prescrits. Appuyez pour plus d\'informations.', 'studySettingsLocked': "La configuration ici est prescrite par l'investigateur. Quittez l'étude pour modifier ces paramètres.", 'exporting': "Exportation de l'enregistrement...", 'uploading': "Téléchargement de l'enregistrement : %{progress}%", 'keepAppOpen': "Gardez l'application ouverte jusqu'à ce que le téléchargement soit terminé."};
  567028:         r1[93] = r3;
  567029:         r3 = {'inertialSensors': 'Capteurs inertiels', 'nonInertialSensors': 'Capteurs non inertiels', 'vision': 'Vision', 'watch': 'Montre', 'otherSensors': 'Autres capteurs', 'deviceProperties': "Propriétés de l'appareil", 'bluetoothBeacons': 'Balises Bluetooth'};
  567030:         r1[94] = r3;
  567031:         r2[17] = r1;
  567032:         r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défaut', 'restoreSettingsMessage': 'Voulez-vous vraiment restaurer tous les paramètres par défaut ? Les données collectées ne seront pas affectées.', 'restore': 'Restaurer', 'sendPhotos': 'Envoyer les images', 'sendPhotosSubtitle': "Inclure les images dans les données lorsque la caméra est activée. Images encodées en chaîne base64 des octets JPEG. Le mode vidéo n'est pas pris en charge.", 'streamDescription': "Pendant l'enregistrement, les données sont diffusées vers Sensor Logger Cloud, où vous pouvez les suivre en direct dans Mission Control et les télécharger sous forme de fichiers zip horaires, pendant et après l'enregistrement.", 'streamEnableS
  567033:         r3 = {'enable': 'Activer Stream', 'storageExplanation': 'Les Streams stockés sont décomptés de votre stockage cloud.', 'tipAccess': 'Regardez en direct en ligne dans Mission Control. Téléchargez les fichiers horaires ou accédez à tout avec une API.', 'tipPrivacy': "Les Streams sont privés, mais toute personne disposant du lien peut les voir, pendant et après. Réinitialisez le lien pour révoquer l'accès.", 'tipStorage': "Si votre stockage cloud est plein, la diffusion s'arrête mais votre enregistrement continue.", 'tipConnection': 'Si la connexion est perdue, quelques minutes de données sont mises en tampon et envoyées à son retour. La copie locale est toujours complète.', 'learnMore': 'En savoir plus sur les Streams'};
  567034:         r1[12] = r3;
  567035:         r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Bluetooth', 'customDecoders': 'Décodeurs personnalisés', 'additionalData': 'Données supplémentaires', 'camera': 'Caméra', 'watch': 'Apple Watch', 'checkpoint': 'Point de contrôle', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publication MQTT', 'mqttSubscription': 'Abonnement MQTT', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': "Fréquences d'échantillonnage", 'samplingReference': "Référence d'échantillonnage", 'sensorSections': 'Sections de capteurs', 'annotationPresets': "Préréglages d'annotations", 'exportShareRestore': 'Exporter, partager et restaurer', 'deviceSettings
~~~

#### Hit cluster 8: pseudo-source lines 567309–567309

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567302:         r3 = {'newest': 'Mais Recente', 'oldest': 'Mais Antigo', 'longestDuration': 'Maior Duração', 'shortestDuration': 'Menor Duração', 'nameAZ': 'Nome (A-Z)', 'nameZA': 'Nome (Z-A)'};
  567303:         r1[15] = r3;
  567304:         r2[14] = r1;
  567305:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Atualizações', 'sectionResources': 'Recursos', 'sectionReferences': 'Referências', 'sectionSupport': 'Suporte', 'sectionInfo': 'Informações', 'theme': 'Tema', 'colours': 'Cores', 'subscribe': 'Assinar', 'subscribeSubtext': 'Recursos pagos adicionais', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudos, Histórias e Backup', 'appIcon': 'Ícone do App', 'appIconSubtext': 'Alterar o Ícone', 'helpMe': 'Me Ajude!', 'helpSubtext': 'Documentação útil', 'feedback': 'Feedback', 'feedbackSubtext': 'Ajude a melhorar o Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriais e código de exemplo', 'whatsNew': 'Novidades', 'whatsNewSubtext': 'Notas de versão', 'privacy': 'Privacidade', 'privacySubtext': 'tldr: Seus dados permanecem privados', 'terms': 'Termos de Serviço', 'termsSubtext': 'tldr: As letras miúd
  567306:         r2[15] = r1;
  567307:         r1 = {'waitingForData': 'Aguardando Dados', 'waitingForDataSubtitle': 'Aguardando valores serem reportados pelos sensores.', 'noPlottableData': 'Nenhum Dado Plotável', 'noPlottableDataSubtitle': 'Estes dados Bluetooth não contêm campos plotáveis.', 'selectData': 'Selecionar Dados', 'samples': 'Amostras', 'connectingDevice': 'Conectando ao dispositivo para dados adicionais.', 'totalAccelerationWarning': 'O Sensor Logger está mostrando aceleração total (incluindo gravidade) pois seu dispositivo não possui os sensores para registrar aceleração sem gravidade.', 'compassCalibrationWarning': "Tanto 'Calibração da Bússola' quanto 'Calibração de Movimento e Distância' precisam estar habilitadas em Configurações > Privacidade e Segurança > Serviços de Localização > Serviços do Sistema, caso contrário os dados serão reportados como 0 ou os arquivos ficarão vazios.", 'latestReadings': 'Leit
  567308:         r2[16] = r1;
  567309:         r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'skipWriting': 'Apenas Transmitir, Sem Gravação Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Dados descartados', 'pushInterruptionNotificationBody': 'Os dados não estão chegando. Verifique sua conexão e seu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envio %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint ativado a cada hora', 'checkpointEnabledHours': 'Checkpoint ativado a cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint ativado: %{value}', 'ntpEnabled': 'NTP ativ
  567310:         r3 = {'studyActive': 'Estudo Ativo', 'studyActiveMessage': 'Participando em "%{studyName}". As configurações são prescritas. Toque para mais.', 'studySettingsLocked': 'A configuração aqui é prescrita pelo investigador. Saia do estudo para alterar estas definições.', 'exporting': 'Exportando Gravação...', 'uploading': 'Enviando Gravação: %{progress}%', 'keepAppOpen': 'Mantenha o app aberto até que o upload seja concluído.'};
  567311:         r1[93] = r3;
  567312:         r3 = {'inertialSensors': 'Sensores Inerciais', 'nonInertialSensors': 'Sensores Não Inerciais', 'vision': 'Visão', 'watch': 'Relógio', 'otherSensors': 'Outros Sensores', 'deviceProperties': 'Propriedades do Dispositivo', 'bluetoothBeacons': 'Beacons Bluetooth'};
  567313:         r1[94] = r3;
  567314:         r2[17] = r1;
  567315:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreSettingsMessage': 'Tem certeza de que deseja restaurar todas as configurações para os padrões? Os dados coletados não serão afetados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imagens', 'sendPhotosSubtitle': 'Incluir imagens nos dados quando a câmera estiver ativada. Imagens codificadas em string base64 dos bytes JPEG. O modo de vídeo não é suportado.', 'streamDescription': 'Durante a gravação, os dados são transmitidos para o Sensor Logger Cloud, onde você pode acompanhá-los ao vivo no Mission Control e baixá-los como arquivos zip por hora, durante e depois da gravação.', 'streamEnableSubtitle': 'Cada gravação recebe um link privado para 
  567316:         r3 = {'enable': 'Ativar Stream', 'storageExplanation': 'Os Streams armazenados contam para o seu armazenamento em nuvem.', 'tipAccess': 'Assista ao vivo online no Mission Control. Baixe os arquivos por hora ou acesse tudo com uma API.', 'tipPrivacy': 'Os Streams são privados, mas qualquer pessoa com o link pode vê-los, durante e depois. Redefina o link para revogar o acesso.', 'tipStorage': 'Se o seu armazenamento em nuvem encher, a transmissão para, mas sua gravação continua.', 'tipConnection': 'Se a conexão cair, alguns minutos de dados ficam em buffer e são enviados quando ela voltar. A cópia local está sempre completa.', 'learnMore': 'Saiba mais sobre Streams'};
  567317:         r1[12] = r3;
  567318:         r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores Personalizados', 'additionalData': 'Dados Adicionais', 'camera': 'Câmera', 'watch': 'Apple Watch', 'checkpoint': 'Ponto de Verificação', 'standardisation': 'Padronização', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publicação MQTT', 'mqttSubscription': 'Assinatura MQTT', 'pushInterruptions': 'Interrupções', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frequências de Amostragem', 'samplingReference': 'Referência de Amostragem', 'sensorSections': 'Seções de Sensores', 'annotationPresets': 'Predefinições de Anotações', 'exportShareRestore': 'Exportar, Compartilhar e Restaurar', 'deviceSettings': 'Configurações
~~~

#### Hit cluster 9: pseudo-source lines 567594–567594

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567587:         r2[14] = r1;
  567588:         r1 = {'sectionCustomise': '사용자 지정', 'sectionUpgrades': '업그레이드', 'sectionResources': '리소스', 'sectionReferences': '참조', 'sectionSupport': '지원', 'sectionInfo': '정보', 'theme': '테마', 'colours': '색상', 'subscribe': '구독', 'subscribeSubtext': '추가 유료 기능', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': '연구, 스토리 및 백업용', 'appIcon': '앱 아이콘', 'appIconSubtext': '아이콘 변경', 'language': '언어', 'languageSubtext': '언어 변경', 'helpMe': '도움말!', 'helpSubtext': '유용한 문서', 'feedback': '피드백', 'feedbackSubtext': 'Sensor Logger 개선에 도움 주기', 'resources': '리소스', 'resourcesSubtext': '튜토리얼 및 샘플 코드', 'whatsNew': '새로운 기능', 'whatsNewSubtext': '릴리스 노트', 'privacy': '개인정보', 'privacySubtext': '요약: 데이터는 비공개로 유지됩니다', 'terms': '서비스 약관', 'termsSubtext': '요약: 세부 약관', 'aboutItem': '정보', 'aboutSubtext': 'Sensor Logger 웹사이트', 'loggerLabsSubtext': '다른 앱 둘러보기', 'unitReference': '단위 참조', 'unitSubtext': '단위 안내', 'coordinateReference': 
  567589:         r2[15] = r1;
  567590:         r1 = {'waitingForData': '데이터 대기 중', 'waitingForDataSubtitle': '센서에서 값을 보고하기를 기다리고 있습니다.', 'noPlottableData': '플롯 가능한 데이터 없음', 'noPlottableDataSubtitle': '이 블루투스 데이터에는 플롯 가능한 필드가 포함되어 있지 않습니다.', 'selectData': '데이터 선택', 'samples': '샘플', 'connectingDevice': '추가 데이터를 위해 장치에 연결 중입니다.', 'totalAccelerationWarning': '장치에 중력 없이 가속도를 기록할 센서가 없어 Sensor Logger가 총 가속도(중력 포함)를 표시하고 있습니다.', 'compassCalibrationWarning': "설정 > 개인정보 보호 및 보안 > 위치 서비스 > 시스템 서비스에서 '나침반 보정'과 '모션 보정 및 거리'를 모두 활성화해야 하며, 그렇지 않으면 데이터가 0으로 보고되거나 파일이 비어 있게 됩니다.", 'latestReadings': '최신 측정값', 'waitingForSensor': '센서로부터 데이터를 수신하기를 기다리고 있습니다...', 'liveReadings': '이 센서의 실시간 측정값이 아래에 표시됩니다.', 'decodedData': '디코딩된 데이터', 'waitingForAdditional': '센서로부터 추가 데이터를 기다리고 있습니다...', 'decodedInfo': '다음 정보를 디코딩했습니다. 복사하려면 탭하세요.', 'deviceInformation': '장치 정보', 'deviceInformationDescription': '연결된 장치에서 읽었습니다.', 'sensorInformation': '센서 정보', 'se
  567591:         r2[16] = r1;
  567592:         r1 = {'annotationHint': '녹화 세션 중에 주석을 추가하려면 로거 화면에서 연필 아이콘을 탭하세요. 길게 누르면 지속 시간을 조절할 수 있습니다.', 'loadingData': '불러오는 중 %{progress}%', 'samplingThinned': '전체 데이터 표시 중. 샘플링 1:%{stride}.', 'samplingCutOff': '데이터의 처음 %{percent}% 표시 중.', 'samplingCutOffThinned': '데이터의 처음 %{percent}% 표시 중. 샘플링 1:%{stride}.', 'samplingInfoTitle': '샘플링된 데이터', 'samplingInfo': '플롯을 빠르게 유지하기 위해 %{stride}개 샘플 중 1개를 표시합니다. 모든 샘플을 얻으려면 녹화를 내보내세요.', 'samplingLoadAll': '탭하여 모두 불러오세요.', 'samplingMetricsFootnote': '이 지표는 표시된 샘플로 계산됩니다.', 'exportPlot': '그래프 내보내기', 'secondsElapsed': '경과 시간(초)', 'buildDashboard': '스토리 만들기', 'stopPlaying': '재생 중지', 'startPlaying': '재생 시작', 'noImages': '이미지 없음', 'noImagesSubtitle': '이 세션 동안 이미지가 기록되지 않았습니다. 이미지를 캡처하려면 카메라 뷰파인더가 화면에 표시되고 휴대폰 화면이 켜져 있어야 합니다.', 'tapToExpand': '이미지를 탭하여 확대', 'showingFiles': '%{count}개 파일 표시', 'imageN': '이미지 %{n}', 'noData': '데이터 없음', 'noMqttData': '이 세션 동안 M
  567593:         r2[17] = r1;
  567594:         r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 푸시', 'mqttPushDataDropped': 'MQTT 푸시: 데이터 누락됨', 'pushInterruptionNotificationBody': '데이터가 전달되지 않고 있습니다. 연결과 서버를 확인하세요.', 'mqttSubscribe': 'MQTT 구독', 'meshtasticPush': 'Meshtastic 푸시', 'meshtasticPushLastSent': 'Meshtastic 푸시 (마지막 전송 %{time})', 'coordinatesCloaked': '좌표 숨김', 'checkpointEnabledHour': '체크포인트 활성화 (매시간)', 'checkpointEnabledHours': '체크포인트 활성화 (%{value}시간마다)', 'checkpointEnabledSchedule': '%{value} 체크포인트 활성화', 'ntpEnabled': 'NTP 활성화', 'locationPrewarming': 'Location 예열 (대기 중)', 'locationPrewarmingAccuracy': 'Location 예열 (±%{accuracy} m)', 'oneRuleEnabled': '1개 규칙 활성화', 'nRulesEnabled': '%{count}개 규칙 활성화', 'endRecordingCo
  567595:         r3 = {'studyActive': '연구 활성', 'studyActiveMessage': '"%{studyName}"에 참여 중. 설정이 지정되었습니다. 자세히 알아보려면 탭하세요.', 'studySettingsLocked': '이 설정은 연구자가 지정한 것입니다. 변경하려면 연구를 탈퇴하세요.', 'exporting': '녹화 내보내는 중...', 'uploading': '녹화 업로드 중: %{progress}%', 'keepAppOpen': '업로드가 완료될 때까지 앱을 열어 두세요.'};
  567596:         r1[93] = r3;
  567597:         r3 = {'inertialSensors': '관성 센서', 'nonInertialSensors': '비관성 센서', 'vision': '비전', 'watch': '워치', 'otherSensors': '기타 센서', 'deviceProperties': '장치 속성', 'bluetoothBeacons': '블루투스 기기'};
  567598:         r1[94] = r3;
  567599:         r2[18] = r1;
  567600:         r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다.', 'restore': '복원', 'sendPhotos': '이미지 전송', 'sendPhotosSubtitle': '카메라 활성화 시 페이로드에 이미지를 포함합니다. 이미지는 JPEG 바이트의 base64 문자열로 인코딩됩니다. 동영상 모드는 지원되지 않습니다.', 'streamDescription': '녹화 중 데이터가 Sensor Logger Cloud로 스트리밍되며, Mission Control에서 실시간으로 확인하고 녹화 중과 녹화 후에 시간별 zip 파일로 다운로드할 수 있습니다.', 'streamEnableSubtitle': '각 녹화에는 해당 Stream으로 연결되는 비공개 링크가 생성됩니다. 링크가 있는 사람은 누구나 볼 수 있으며, 클라우드 저장 공간에 포함됩니다.', 'streamSendImagesSubtitle': '카메라가 활성화되어 있으면 이미지를 Stream에 포함합니다. 비디오 모드는 지원되지 않습니다.', 'manageStreamsDescription': '녹화의 세부 정보를 열어 해당 Stream을 보거나 공유하거나 삭제할 수 있습니다. 이 기기에서 삭제한 녹화의 Stream을 포함해 모든 Stream을 보려면 Sensor Logger Cloud에서 이메일을 인증한 다음, 해당 이메일로 sensorlogger.app
  567601:         r3 = {'enable': 'Stream 활성화', 'storageExplanation': '저장된 Stream은 클라우드 저장 공간에 포함됩니다.', 'tipAccess': 'Mission Control에서 온라인으로 실시간 시청하세요. 시간별 파일을 다운로드하거나 API로 모든 데이터에 접근할 수 있습니다.', 'tipPrivacy': 'Stream은 비공개이지만 링크가 있는 사람은 누구나 녹화 중과 녹화 후에 볼 수 있습니다. 접근을 취소하려면 링크를 재설정하세요.', 'tipStorage': '클라우드 저장 공간이 가득 차면 스트리밍은 중지되지만 녹화는 계속됩니다.', 'tipConnection': '연결이 끊기면 몇 분 분량의 데이터가 버퍼에 저장되었다가 연결이 돌아오면 전송됩니다. 로컬 사본은 항상 완전합니다.', 'learnMore': 'Streams 자세히 알아보기'};
  567602:         r1[12] = r3;
  567603:         r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': '카메라', 'watch': 'Apple Watch', 'checkpoint': '체크포인트', 'standardisation': '표준화', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT 게시', 'mqttSubscription': 'MQTT 구독', 'pushInterruptions': '중단', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '샘플링 주파수', 'samplingReference': '샘플링 참조', 'sensorSections': '센서 섹션', 'annotationPresets': '주석 프리셋', 'exportShareRestore': '내보내기, 공유 및 복원', 'deviceSettings': '장치 설정', 'language': '언어', 'manageStreams': 'Stream 관리', 'streamTips': 'Stream 팁', 'audioIndicator': '오디오 표시기'};
~~~

#### Hit cluster 10: pseudo-source lines 567877–567877

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567870:         r2[14] = r1;
  567871:         r1 = {'sectionCustomise': 'कस्टमाइज़ करें', 'sectionUpgrades': 'अपग्रेड', 'sectionResources': 'संसाधन', 'sectionReferences': 'संदर्भ', 'sectionSupport': 'सहायता', 'sectionInfo': 'जानकारी', 'theme': 'थीम', 'colours': 'रंग', 'subscribe': 'सदस्यता लें', 'subscribeSubtext': 'अतिरिक्त सशुल्क सुविधाएं', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'अध्ययन, कहानियाँ और बैकअप के लिए', 'appIcon': 'ऐप आइकन', 'appIconSubtext': 'आइकन बदलें', 'language': 'भाषा', 'languageSubtext': 'भाषा बदलें', 'helpMe': 'मेरी मदद करें!', 'helpSubtext': 'उपयोगी दस्तावेज़', 'feedback': 'फीडबैक', 'feedbackSubtext': 'Sensor Logger को बेहतर बनाने में मदद करें', 'resources': 'संसाधन', 'resourcesSubtext': 'ट्यूटोरियल और सैंपल कोड', 'whatsNew': 'नया क्या है', 'whatsNewSubtext': 'रिलीज़ नोट्स', 'privacy': 'गोपनीयता', 'privacySubtext': 'संक्षेप में: आपका डेटा निजी रहता है', 'terms': 'सेवा की शर्तें', 'termsSubtext'
  567872:         r2[15] = r1;
  567873:         r1 = {'waitingForData': 'डेटा की प्रतीक्षा है', 'waitingForDataSubtitle': 'सेंसर द्वारा मानों की रिपोर्ट किए जाने की प्रतीक्षा है।', 'noPlottableData': 'कोई प्लॉट करने योग्य डेटा नहीं', 'noPlottableDataSubtitle': 'इस ब्लूटूथ डेटा में कोई प्लॉट करने योग्य फ़ील्ड नहीं है।', 'selectData': 'डेटा चुनें', 'samples': 'नमूने', 'connectingDevice': 'अतिरिक्त डेटा के लिए डिवाइस से कनेक्ट किया जा रहा है।', 'totalAccelerationWarning': 'Sensor Logger कुल त्वरण (गुरुत्वाकर्षण सहित) दिखा रहा है क्योंकि आपके डिवाइस में गुरुत्वाकर्षण के बिना त्वरण रिकॉर्ड करने के लिए सेंसर की कमी है।', 'compassCalibrationWarning': "सेटिंग्स > गोपनीयता और सुरक्षा > स्थान सेवाएँ > सिस्टम सेवाएँ में 'कम्पास कैलिब्रेशन' और 'मोशन कैलिब्रेशन और दूरी' दोनों को सक्षम करने की आवश्यकता है, अन्यथा डेटा 0 के रूप में रिपोर्ट किया जाएगा या फ़ाइलें खाली होंगी।", 'latestReadings': 'नवीनतम रीडिंग', 'waitingForSensor': 'सेंसर से डे
  567874:         r2[16] = r1;
  567875:         r1 = {'annotationHint': 'रिकॉर्डिंग सत्र के दौरान एनोटेशन जोड़ने के लिए, लॉगर स्क्रीन पर पेंसिल आइकन पर टैप करें। अवधि को नियंत्रित करने के लिए दबाए रखें।', 'loadingData': 'लोड हो रहा है %{progress}%', 'samplingThinned': 'सभी डेटा दिखाया जा रहा है। सैंपलिंग 1:%{stride}।', 'samplingCutOff': 'डेटा का पहला %{percent}% दिखाया जा रहा है।', 'samplingCutOffThinned': 'डेटा का पहला %{percent}% दिखाया जा रहा है। सैंपलिंग 1:%{stride}।', 'samplingInfoTitle': 'सैंपल किया गया डेटा', 'samplingInfo': 'प्लॉट को तेज़ रखने के लिए, प्लॉट हर %{stride} नमूनों में से 1 दिखाता है। सभी नमूने पाने के लिए रिकॉर्डिंग एक्सपोर्ट करें।', 'samplingLoadAll': 'सब लोड करने के लिए टैप करें।', 'samplingMetricsFootnote': 'ये मेट्रिक्स दिखाए गए नमूनों से गणना किए गए हैं।', 'exportPlot': 'ग्राफ़ निर्यात करें', 'secondsElapsed': 'बीते हुए सेकंड', 'buildDashboard': 'स्टोरी बनाएं', 'stopPlaying': 'बजाना बंद करें', 'startP
  567876:         r2[17] = r1;
  567877:         r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting': 'केवल स्ट्रीम, स्थानीय रिकॉर्डिंग नहीं', 'mqtt': 'MQTT', 'mqttPush': 'MQTT पुश', 'mqttPushDataDropped': 'MQTT पुश: डेटा छूट गया', 'pushInterruptionNotificationBody': 'डेटा नहीं पहुंच रहा है। अपना कनेक्शन और सर्वर जांचें।', 'mqttSubscribe': 'MQTT सब्सक्राइब', 'meshtasticPush': 'Meshtastic पुश', 'meshtasticPushLastSent': 'Meshtastic पुश (अंतिम बार भेजा गया %{time})', 'coordinatesCloaked': 'निर्देशांक छिपाए गए', 'checkpointEnabledHour': 'चेकपॉइंट सक्षम (हर घंटे)', 'checkpointEnabledHours': 'चेकपॉइंट सक्षम (हर %{value} घंटे)', 'checkpointEnabledSchedule': 'चेकपॉइंट सक्षम (%{value})', 'ntpEnabled': 'NTP सक्षम', 'locationPrewarming': 'Location प्री
  567878:         r3 = {'studyActive': 'अध्ययन सक्रिय है', 'studyActiveMessage': '"%{studyName}" में भाग ले रहे हैं। सेटिंग्स निर्धारित हैं। अधिक जानकारी के लिए टैप करें।', 'studySettingsLocked': 'यहाँ की सेटिंग्स शोधकर्ता द्वारा निर्धारित हैं। इन्हें बदलने के लिए अध्ययन छोड़ें।', 'exporting': 'रिकॉर्डिंग निर्यात की जा रही है...', 'uploading': 'रिकॉर्डिंग अपलोड की जा रही है: %{progress}%', 'keepAppOpen': 'अपलोड पूरा होने तक ऐप खुला रखें।'};
  567879:         r1[93] = r3;
  567880:         r3 = {'inertialSensors': 'जड़त्वीय सेंसर', 'nonInertialSensors': 'गैर-जड़त्वीय सेंसर', 'vision': 'विज़न', 'watch': 'वॉच', 'otherSensors': 'अन्य सेंसर', 'deviceProperties': 'डिवाइस गुण', 'bluetoothBeacons': 'ब्लूटूथ डिवाइस'};
  567881:         r1[94] = r3;
  567882:         r2[18] = r1;
  567883:         r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें', 'restoreSettingsMessage': 'क्या आप वाकई सभी सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करना चाहते हैं? आपके एकत्रित डेटा पर कोई प्रभाव नहीं पड़ेगा।', 'restore': 'पुनर्स्थापित करें', 'sendPhotos': 'छवियाँ भेजें', 'sendPhotosSubtitle': 'कैमरा सक्षम होने पर पेलोड में छवियाँ शामिल करें। छवियाँ JPEG बाइट्स की base64 स्ट्रिंग में एन्कोड की जाती हैं। वीडियो मोड समर्थित नहीं है।', 'streamDescription': 'रिकॉर्डिंग के दौरान डेटा Sensor Logger Cloud पर स्ट्रीम होता है, जहाँ आप इसे Mission Control में लाइव देख सकते हैं और रिकॉर्डिंग के दौरान और बाद में प्रति घंटे की zip फ़ाइलों के रूप में डाउनलोड कर सकते हैं।', 'streamEnableSubtitle': 'हर रिकॉर्डिंग को उसके Stre
  567884:         r3 = {'enable': 'Stream सक्षम करें', 'storageExplanation': 'संग्रहीत Streams आपके क्लाउड स्टोरेज में गिने जाते हैं।', 'tipAccess': 'Mission Control में ऑनलाइन लाइव देखें। हर घंटे की फ़ाइलें डाउनलोड करें या API से सब कुछ एक्सेस करें।', 'tipPrivacy': 'Streams निजी हैं, लेकिन लिंक वाला कोई भी व्यक्ति उन्हें रिकॉर्डिंग के दौरान और बाद में देख सकता है। एक्सेस हटाने के लिए लिंक रीसेट करें।', 'tipStorage': 'अगर आपका क्लाउड स्टोरेज भर जाता है, तो स्ट्रीमिंग रुक जाती है, लेकिन आपकी रिकॉर्डिंग जारी रहती है।', 'tipConnection': 'कनेक्शन टूटने पर कुछ मिनट का डेटा बफ़र होता है और कनेक्शन लौटने पर भेजा जाता है। लोकल कॉपी हमेशा पूरी रहती है।', 'learnMore': 'Streams के बारे में और जानें'};
  567885:         r1[12] = r3;
  567886:         r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिकोडर', 'additionalData': 'अतिरिक्त डेटा', 'camera': 'कैमरा', 'watch': 'Apple Watch', 'checkpoint': 'चेकपॉइंट', 'standardisation': 'मानकीकरण', 'httpPush': 'HTTP पुश', 'mqttPublishing': 'MQTT पब्लिशिंग', 'mqttSubscription': 'MQTT सब्सक्रिप्शन', 'pushInterruptions': 'रुकावटें', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'सैंपलिंग फ्रीक्वेंसी', 'samplingReference': 'सैंपलिंग संदर्भ', 'sensorSections': 'सेंसर अनुभाग', 'annotationPresets': 'एनोटेशन प्रीसेट', 'exportShareRestore': 'निर्यात, साझा करें और पुनर्स्थापित करें', 'deviceSettings': 'डिवाइस सेटिंग्स', 'language': 'भाषा', 'manageStreams': 'Streams प्रबंधित करें', 'streamTips': 'Stream सु
~~~

#### Hit cluster 11: pseudo-source lines 568160–568160

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568153:         r2[14] = r1;
  568154:         r1 = {'sectionCustomise': 'Tùy chỉnh', 'sectionUpgrades': 'Nâng cấp', 'sectionResources': 'Tài nguyên', 'sectionReferences': 'Tham khảo', 'sectionSupport': 'Hỗ trợ', 'sectionInfo': 'Thông tin', 'theme': 'Giao diện', 'colours': 'Màu sắc', 'subscribe': 'Đăng ký', 'subscribeSubtext': 'Tính năng trả phí bổ sung', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Cho Nghiên cứu, Câu chuyện & Sao lưu', 'appIcon': 'Biểu tượng ứng dụng', 'appIconSubtext': 'Thay đổi biểu tượng', 'language': 'Ngôn ngữ', 'languageSubtext': 'Thay đổi ngôn ngữ', 'helpMe': 'Giúp tôi!', 'helpSubtext': 'Tài liệu hữu ích', 'feedback': 'Phản hồi', 'feedbackSubtext': 'Giúp cải thiện Sensor Logger', 'resources': 'Tài nguyên', 'resourcesSubtext': 'Hướng dẫn & mã mẫu', 'whatsNew': 'Có gì mới', 'whatsNewSubtext': 'Ghi chú phát hành', 'privacy': 'Quyền riêng tư', 'privacySubtext': 'Tóm tắt: Dữ liệu của bạn được giữ riêng
  568155:         r2[15] = r1;
  568156:         r1 = {'waitingForData': 'Đang chờ dữ liệu', 'waitingForDataSubtitle': 'Đang chờ giá trị được báo cáo từ cảm biến.', 'noPlottableData': 'Không có dữ liệu để vẽ', 'noPlottableDataSubtitle': 'Dữ liệu Bluetooth này không chứa trường nào có thể vẽ biểu đồ.', 'selectData': 'Chọn dữ liệu', 'samples': 'Mẫu', 'connectingDevice': 'Đang kết nối với thiết bị để lấy thêm dữ liệu.', 'totalAccelerationWarning': 'Sensor Logger đang hiển thị gia tốc tổng (bao gồm trọng lực) vì thiết bị của bạn thiếu cảm biến để ghi gia tốc không có trọng lực.', 'compassCalibrationWarning': "Cả 'Hiệu chuẩn la bàn' và 'Hiệu chuẩn chuyển động & Khoảng cách' cần được bật trong Cài đặt > Quyền riêng tư & Bảo mật > Dịch vụ vị trí > Dịch vụ hệ thống, nếu không dữ liệu sẽ được báo cáo là 0 hoặc tệp sẽ trống.", 'latestReadings': 'Số đọc mới nhất', 'waitingForSensor': 'Đang chờ nhận dữ liệu từ cảm biến...', 'liveReadings':
  568157:         r2[16] = r1;
  568158:         r1 = {'annotationHint': 'Để thêm chú thích trong phiên ghi, nhấn biểu tượng bút chì trên màn hình Ghi dữ liệu. Nhấn và giữ để điều khiển thời lượng.', 'loadingData': 'Đang tải %{progress}%', 'samplingThinned': 'Đang hiển thị toàn bộ dữ liệu. Lấy mẫu 1:%{stride}.', 'samplingCutOff': 'Đang hiển thị %{percent}% dữ liệu đầu tiên.', 'samplingCutOffThinned': 'Đang hiển thị %{percent}% dữ liệu đầu tiên. Lấy mẫu 1:%{stride}.', 'samplingInfoTitle': 'Dữ liệu đã lấy mẫu', 'samplingInfo': 'Để biểu đồ luôn nhanh, biểu đồ hiển thị 1 trên mỗi %{stride} mẫu. Hãy xuất bản ghi để có tất cả các mẫu.', 'samplingLoadAll': 'Nhấn để tải tất cả.', 'samplingMetricsFootnote': 'Các chỉ số này được tính từ các mẫu đang hiển thị.', 'exportPlot': 'Xuất biểu đồ', 'secondsElapsed': 'Giây đã trôi qua', 'buildDashboard': 'Xây dựng bảng điều khiển', 'stopPlaying': 'Dừng phát', 'startPlaying': 'Bắt đầu phát', 'noIm
  568159:         r2[17] = r1;
  568160:         r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriting': 'Chỉ Truyền Phát, Không Lưu Bản Ghi Cục Bộ', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Đã bỏ dữ liệu', 'pushInterruptionNotificationBody': 'Dữ liệu không đến được. Hãy kiểm tra kết nối và máy chủ của bạn.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (gửi lần cuối %{time})', 'coordinatesCloaked': 'Tọa độ đã che', 'checkpointEnabledHour': 'Đã bật điểm kiểm tra mỗi giờ', 'checkpointEnabledHours': 'Đã bật điểm kiểm tra mỗi %{value} giờ', 'checkpointEnabledSchedule': 'Đã bật điểm kiểm tra %{value}', 'ntpEnabled': 'Đã bật NTP', 'locationPrew
  568161:         r3 = {'studyActive': 'Nghiên cứu đang hoạt động', 'studyActiveMessage': 'Đang tham gia "%{studyName}". Cài đặt được quy định. Nhấn để biết thêm.', 'studySettingsLocked': 'Cấu hình ở đây được quy định bởi người nghiên cứu. Rời khỏi nghiên cứu để thay đổi.', 'exporting': 'Đang xuất bản ghi...', 'uploading': 'Đang tải bản ghi lên: %{progress}%', 'keepAppOpen': 'Giữ ứng dụng mở cho đến khi tải lên hoàn tất.'};
  568162:         r1[93] = r3;
  568163:         r3 = {'inertialSensors': 'Cảm biến quán tính', 'nonInertialSensors': 'Cảm biến phi quán tính', 'vision': 'Thị giác', 'watch': 'Đồng hồ', 'otherSensors': 'Cảm biến khác', 'deviceProperties': 'Thuộc tính thiết bị', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568164:         r1[94] = r3;
  568165:         r2[18] = r1;
  568166:         r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage': 'Bạn có chắc chắn muốn khôi phục tất cả cài đặt về mặc định không? Dữ liệu đã thu thập sẽ không bị ảnh hưởng.', 'restore': 'Khôi phục', 'sendPhotos': 'Gửi hình ảnh', 'sendPhotosSubtitle': 'Bao gồm hình ảnh trong gói tin khi Camera được bật. Hình ảnh được mã hóa dưới dạng chuỗi base64 của byte JPEG. Chế độ video không được hỗ trợ.', 'streamDescription': 'Trong khi ghi, dữ liệu được truyền đến Sensor Logger Cloud, nơi bạn có thể xem trực tiếp trong Mission Control và tải xuống dưới dạng tệp zip theo giờ, trong và sau khi ghi.', 'streamEnableSubtitle': 'Mỗi bản ghi có một liên kết riêng tư đến Stream của nó. Bất kỳ ai có liên kết đều có thể xem, v
  568167:         r3 = {'enable': 'Bật Stream', 'storageExplanation': 'Các Stream đã lưu được tính vào dung lượng đám mây của bạn.', 'tipAccess': 'Xem trực tiếp trực tuyến trong Mission Control. Tải xuống các tệp theo giờ hoặc truy cập mọi thứ bằng API.', 'tipPrivacy': 'Stream là riêng tư, nhưng bất kỳ ai có liên kết đều có thể xem, cả trong và sau khi ghi. Đặt lại liên kết để thu hồi quyền truy cập.', 'tipStorage': 'Nếu dung lượng đám mây đầy, việc truyền dữ liệu sẽ dừng nhưng bản ghi của bạn vẫn tiếp tục.', 'tipConnection': 'Nếu mất kết nối, vài phút dữ liệu sẽ được lưu đệm và gửi khi có kết nối trở lại. Bản sao cục bộ luôn đầy đủ.', 'learnMore': 'Tìm hiểu thêm về Streams'};
  568168:         r1[12] = r3;
  568169:         r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉnh', 'additionalData': 'Dữ liệu bổ sung', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Điểm kiểm tra', 'standardisation': 'Chuẩn hóa', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gián đoạn', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Tần số lấy mẫu', 'samplingReference': 'Tham chiếu lấy mẫu', 'sensorSections': 'Phần cảm biến', 'annotationPresets': 'Mẫu chú thích', 'exportShareRestore': 'Xuất, Chia sẻ & Khôi phục', 'deviceSettings': 'Cài đặt thiết bị', 'language': 'Ngôn ngữ', 'manageStreams': 'Quản lý Stream', 'streamTips': 'Mẹo về Stream', 'au
~~~

#### Hit cluster 12: pseudo-source lines 568443–568443

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568436:         r2[14] = r1;
  568437:         r1 = {'sectionCustomise': 'Özelleştir', 'sectionUpgrades': 'Yükseltmeler', 'sectionResources': 'Kaynaklar', 'sectionReferences': 'Referanslar', 'sectionSupport': 'Destek', 'sectionInfo': 'Bilgi', 'theme': 'Tema', 'colours': 'Renkler', 'subscribe': 'Abone Ol', 'subscribeSubtext': 'Ek ücretli özellikler', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Çalışmalar, Hikayeler ve Yedekleme için', 'appIcon': 'Uygulama Simgesi', 'appIconSubtext': 'Simgeyi Değiştir', 'language': 'Dil', 'languageSubtext': 'Dili Değiştir', 'helpMe': 'Yardım Edin!', 'helpSubtext': 'Faydalı belgeler', 'feedback': 'Geri Bildirim', 'feedbackSubtext': "Sensor Logger'ı iyileştirin", 'resources': 'Kaynaklar', 'resourcesSubtext': 'Öğreticiler ve örnek kod', 'whatsNew': 'Yenilikler', 'whatsNewSubtext': 'Sürüm notları', 'privacy': 'Gizlilik', 'privacySubtext': 'Özet: Verileriniz gizli kalır', 'terms': 'Hizmet Şartl
  568438:         r2[15] = r1;
  568439:         r1 = {'waitingForData': 'Veri Bekleniyor', 'waitingForDataSubtitle': 'Sensörlerden değerlerin raporlanması bekleniyor.', 'noPlottableData': 'Çizilebilir Veri Yok', 'noPlottableDataSubtitle': 'Bu Bluetooth verisi çizilebilir alan içermiyor.', 'selectData': 'Veri Seç', 'samples': 'Örnekler', 'connectingDevice': 'Ek veri için cihaza bağlanılıyor.', 'totalAccelerationWarning': 'Sensor Logger toplam ivmeyi (yerçekimi dahil) gösteriyor çünkü cihazınızda yerçekimsiz ivme kaydetmek için gerekli sensörler bulunmuyor.', 'compassCalibrationWarning': "Hem 'Pusula Kalibrasyonu' hem de 'Hareket Kalibrasyonu ve Mesafe' Ayarlar > Gizlilik ve Güvenlik > Konum Servisleri > Sistem Servisleri'nde etkinleştirilmelidir, aksi takdirde veri 0 olarak raporlanır veya dosyalar boş olur.", 'latestReadings': 'Son Okumalar', 'waitingForSensor': 'Sensörden veri alınması bekleniyor...', 'liveReadings': 'Bu sens
  568440:         r2[16] = r1;
  568441:         r1 = {'annotationHint': 'Kayıt oturumu sırasında açıklama eklemek için Kaydedici ekranındaki kalem simgesine dokunun. Süreyi kontrol etmek için basılı tutun.', 'loadingData': 'Yükleniyor %{progress}%', 'samplingThinned': 'Tüm veriler gösteriliyor. Örnekleme 1:%{stride}.', 'samplingCutOff': 'Verilerin ilk %{percent}% kısmı gösteriliyor.', 'samplingCutOffThinned': 'Verilerin ilk %{percent}% kısmı gösteriliyor. Örnekleme 1:%{stride}.', 'samplingInfoTitle': 'Örneklenmiş veri', 'samplingInfo': "Grafiklerin hızlı kalması için grafik her %{stride} örnekten 1'ini gösterir. Tüm örnekleri almak için kaydı dışa aktarın.", 'samplingLoadAll': 'Tümünü yüklemek için dokunun.', 'samplingMetricsFootnote': 'Bu ölçümler gösterilen örneklerden hesaplanır.', 'exportPlot': 'Grafiği Dışa Aktar', 'secondsElapsed': 'Geçen Saniye', 'buildDashboard': 'Pano Oluştur', 'stopPlaying': 'Oynatmayı Durdur', 'star
  568442:         r2[17] = r1;
  568443:         r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting': 'Yalnızca Akış, Yerel Kayıt Yok', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Veri Kaybedildi', 'pushInterruptionNotificationBody': 'Veriler ulaşmıyor. Bağlantınızı ve sunucunuzu kontrol edin.', 'mqttSubscribe': 'MQTT Abone Ol', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (son gönderim %{time})', 'coordinatesCloaked': 'Koordinatlar Gizlendi', 'checkpointEnabledHour': 'Kontrol Noktası Etkin (Saatte Bir)', 'checkpointEnabledHours': 'Kontrol Noktası Etkin (%{value} Saatte Bir)', 'checkpointEnabledSchedule': 'Kontrol Noktası Etkin (%{value})', 'ntpEnabled': 'NTP Etkin', 'locatio
  568444:         r3 = {'studyActive': 'Çalışma Aktif', 'studyActiveMessage': '"%{studyName}" çalışmasına katılım. Ayarlar belirlenmiş. Daha fazlası için dokunun.', 'studySettingsLocked': 'Buradaki yapılandırma araştırmacı tarafından belirlenmiştir. Bunları değiştirmek için çalışmadan ayrılın.', 'exporting': 'Kayıt Dışa Aktarılıyor...', 'uploading': 'Kayıt Yükleniyor: %{progress}%', 'keepAppOpen': 'Yükleme tamamlanana kadar uygulamayı açık tutun.'};
  568445:         r1[93] = r3;
  568446:         r3 = {'inertialSensors': 'Atalet Sensörleri', 'nonInertialSensors': 'Atalet Dışı Sensörler', 'vision': 'Görüntü', 'watch': 'Saat', 'otherSensors': 'Diğer Sensörler', 'deviceProperties': 'Cihaz Özellikleri', 'bluetoothBeacons': 'Bluetooth İşaretçileri'};
  568447:         r1[94] = r3;
  568448:         r2[18] = r1;
  568449:         r1 = {'language': 'Dil', 'troubleshooting': 'Sorun giderme için tszheichoi.com/sensorloggerhelp adresini ziyaret etmek üzere dokunun', 'resetToDefaults': 'Varsayılanlara Sıfırla', 'restoreSettingsTitle': 'Ayarları Varsayılanlara Geri Yükle', 'restoreSettingsMessage': 'Tüm ayarları varsayılan değerlerine geri yüklemek istediğinizden emin misiniz? Topladığınız veriler bundan etkilenmeyecektir.', 'restore': 'Geri Yükle', 'sendPhotos': 'Görüntü Gönder', 'sendPhotosSubtitle': 'Kamera etkinken yüke görüntüleri dahil edin. Görüntüler JPEG baytlarının base64 dizesi olarak kodlanır. Video modu desteklenmez.', 'streamDescription': "Kayıt sırasında veriler Sensor Logger Cloud'a aktarılır; burada verileri Mission Control'de canlı izleyebilir, kayıt sırasında ve sonrasında saatlik zip dosyaları olarak indirebilirsiniz.", 'streamEnableSubtitle': "Her kayıt, Stream'ine özel bir bağlantı alır. B
  568450:         r3 = {'enable': "Stream'i Etkinleştir", 'storageExplanation': "Saklanan Stream'ler bulut depolama alanınızdan düşülür.", 'tipAccess': "Mission Control'de çevrimiçi canlı izleyin. Saatlik dosyaları indirin veya bir API ile her şeye erişin.", 'tipPrivacy': "Stream'ler özeldir, ancak bağlantıya sahip herkes kayıt sırasında ve sonrasında görüntüleyebilir. Erişimi iptal etmek için bağlantıyı sıfırlayın.", 'tipStorage': 'Bulut depolama alanınız dolarsa veri akışı durur ama kaydınız devam eder.', 'tipConnection': 'Bağlantı kesilirse birkaç dakikalık veri arabelleğe alınır ve bağlantı geri geldiğinde gönderilir. Yerel kopya her zaman eksiksizdir.', 'learnMore': 'Streams hakkında daha fazla bilgi'};
  568451:         r1[12] = r3;
  568452:         r3 = {'recordingMechanism': 'Kayıt Mekanizması', 'recordingWorkflow': 'Kayıt İş Akışı', 'timestamps': 'Zaman Damgaları', 'clock': 'Saat', 'microphone': 'Mikrofon', 'location': 'Konum', 'bluetooth': 'Bluetooth', 'customDecoders': 'Özel Kod Çözücüler', 'additionalData': 'Ek Veri', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Kontrol Noktası', 'standardisation': 'Standardizasyon', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Yayınlama', 'mqttSubscription': 'MQTT Aboneliği', 'pushInterruptions': 'Kesintiler', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Örnekleme Frekansları', 'samplingReference': 'Örnekleme Referansı', 'sensorSections': 'Sensör Bölümleri', 'annotationPresets': 'Açıklama Ön Ayarları', 'exportShareRestore': 'Dışa Aktar, Paylaş ve Geri Yükle', 'deviceSettings': 'Cihaz Ayarları', 'language': 'Dil', 'manageStreams': "Stream'leri Yönet", 'streamTi
~~~

#### Hit cluster 13: pseudo-source lines 568726–568726

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568719:         r2[14] = r1;
  568720:         r1 = {'sectionCustomise': 'Kustomisasi', 'sectionUpgrades': 'Peningkatan', 'sectionResources': 'Sumber Daya', 'sectionReferences': 'Referensi', 'sectionSupport': 'Dukungan', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Warna', 'subscribe': 'Berlangganan', 'subscribeSubtext': 'Fitur berbayar tambahan', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Untuk Studi, Cerita & Backup', 'appIcon': 'Ikon Aplikasi', 'appIconSubtext': 'Ubah Ikon', 'language': 'Bahasa', 'languageSubtext': 'Ubah Bahasa', 'helpMe': 'Bantu Saya!', 'helpSubtext': 'Dokumentasi yang berguna', 'feedback': 'Umpan Balik', 'feedbackSubtext': 'Bantu tingkatkan Sensor Logger', 'resources': 'Sumber Daya', 'resourcesSubtext': 'Tutorial & kode contoh', 'whatsNew': 'Yang Baru', 'whatsNewSubtext': 'Catatan rilis', 'privacy': 'Privasi', 'privacySubtext': 'Ringkasan: Data Anda tetap pribadi', 'terms': 'Ketentuan Layana
  568721:         r2[15] = r1;
  568722:         r1 = {'waitingForData': 'Menunggu Data', 'waitingForDataSubtitle': 'Menunggu nilai dilaporkan oleh sensor.', 'noPlottableData': 'Tidak Ada Data yang Dapat Digrafik', 'noPlottableDataSubtitle': 'Data Bluetooth ini tidak mengandung bidang yang dapat digrafik.', 'selectData': 'Pilih Data', 'samples': 'Sampel', 'connectingDevice': 'Menghubungkan ke perangkat untuk data tambahan.', 'totalAccelerationWarning': 'Sensor Logger menampilkan akselerasi total (termasuk gravitasi) karena perangkat Anda tidak memiliki sensor untuk merekam akselerasi tanpa gravitasi.', 'compassCalibrationWarning': "Baik 'Kalibrasi Kompas' maupun 'Kalibrasi Gerakan & Jarak' perlu diaktifkan di Pengaturan > Privasi & Keamanan > Layanan Lokasi > Layanan Sistem, jika tidak data akan dilaporkan sebagai 0 atau file akan kosong.", 'latestReadings': 'Pembacaan Terbaru', 'waitingForSensor': 'Menunggu data dari sensor...
  568723:         r2[16] = r1;
  568724:         r1 = {'annotationHint': 'Untuk menambahkan anotasi selama sesi rekaman, ketuk ikon pensil di layar Perekam. Tekan dan tahan untuk mengontrol durasi.', 'loadingData': 'Memuat %{progress}%', 'samplingThinned': 'Menampilkan semua data. Pengambilan sampel 1:%{stride}.', 'samplingCutOff': 'Menampilkan %{percent}% pertama data.', 'samplingCutOffThinned': 'Menampilkan %{percent}% pertama data. Pengambilan sampel 1:%{stride}.', 'samplingInfoTitle': 'Data sampel', 'samplingInfo': 'Agar plot tetap cepat, plot menampilkan 1 dari setiap %{stride} sampel. Ekspor rekaman untuk mendapatkan semua sampel.', 'samplingLoadAll': 'Ketuk untuk memuat semua.', 'samplingMetricsFootnote': 'Metrik ini dihitung dari sampel yang ditampilkan.', 'exportPlot': 'Ekspor Grafik', 'secondsElapsed': 'Detik Berlalu', 'buildDashboard': 'Bangun Dasbor', 'stopPlaying': 'Berhenti Memutar', 'startPlaying': 'Mulai Memutar
  568725:         r2[17] = r1;
  568726:         r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting': 'Hanya Streaming, Tanpa Rekaman Lokal', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Terbuang', 'pushInterruptionNotificationBody': 'Data tidak sampai. Periksa koneksi dan server Anda.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (terakhir dikirim %{time})', 'coordinatesCloaked': 'Koordinat Disamarkan', 'checkpointEnabledHour': 'Titik Periksa Aktif Setiap Jam', 'checkpointEnabledHours': 'Titik Periksa Aktif Setiap %{value} Jam', 'checkpointEnabledSchedule': 'Titik Periksa Aktif (%{value})', 'ntpEnabled': 'NTP Aktif', 'locationPrewarmin
  568727:         r3 = {'studyActive': 'Studi Aktif', 'studyActiveMessage': 'Berpartisipasi dalam "%{studyName}". Pengaturan ditentukan. Ketuk untuk info lebih lanjut.', 'studySettingsLocked': 'Konfigurasi di sini ditentukan oleh peneliti. Keluar dari studi untuk mengubahnya.', 'exporting': 'Mengekspor Rekaman...', 'uploading': 'Mengunggah Rekaman: %{progress}%', 'keepAppOpen': 'Biarkan aplikasi terbuka sampai unggahan selesai.'};
  568728:         r1[93] = r3;
  568729:         r3 = {'inertialSensors': 'Sensor Inersia', 'nonInertialSensors': 'Sensor Non-inersia', 'vision': 'Penglihatan', 'watch': 'Jam Tangan', 'otherSensors': 'Sensor Lainnya', 'deviceProperties': 'Properti Perangkat', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568730:         r1[94] = r3;
  568731:         r2[18] = r1;
  568732:         r1 = {'language': 'Bahasa', 'troubleshooting': 'Untuk pemecahan masalah, ketuk untuk mengunjungi tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Atur Ulang ke Default', 'restoreSettingsTitle': 'Kembalikan Pengaturan ke Default', 'restoreSettingsMessage': 'Apakah Anda yakin ingin mengembalikan semua pengaturan ke default? Data yang telah dikumpulkan tidak akan terpengaruh.', 'restore': 'Kembalikan', 'sendPhotos': 'Kirim Gambar', 'sendPhotosSubtitle': 'Sertakan gambar dalam payload saat Kamera aktif. Gambar dikodekan dalam string base64 dari byte JPEG. Mode video tidak didukung.', 'streamDescription': 'Selama perekaman, data dialirkan ke Sensor Logger Cloud, tempat Anda dapat menontonnya secara langsung di Mission Control dan mengunduhnya sebagai file zip per jam, selama dan setelah perekaman.', 'streamEnableSubtitle': 'Setiap rekaman mendapat tautan pribadi ke Stream-nya. Si
  568733:         r3 = {'enable': 'Aktifkan Stream', 'storageExplanation': 'Stream yang tersimpan dihitung dalam penyimpanan cloud Anda.', 'tipAccess': 'Tonton langsung secara online di Mission Control. Unduh file per jam atau akses semuanya dengan API.', 'tipPrivacy': 'Stream bersifat pribadi, tetapi siapa pun yang memiliki tautan dapat melihatnya, selama dan setelah perekaman. Reset tautan untuk mencabut akses.', 'tipStorage': 'Jika penyimpanan cloud Anda penuh, streaming berhenti tetapi perekaman Anda tetap berjalan.', 'tipConnection': 'Jika koneksi terputus, beberapa menit data disimpan sementara dan dikirim saat koneksi kembali. Salinan lokal selalu lengkap.', 'learnMore': 'Pelajari lebih lanjut tentang Streams'};
  568734:         r1[12] = r3;
  568735:         r3 = {'recordingMechanism': 'Mekanisme Perekaman', 'recordingWorkflow': 'Alur Kerja Perekaman', 'timestamps': 'Tanda Waktu', 'clock': 'Jam', 'microphone': 'Mikrofon', 'location': 'Lokasi', 'bluetooth': 'Bluetooth', 'customDecoders': 'Dekoder Kustom', 'additionalData': 'Data Tambahan', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Titik Periksa', 'standardisation': 'Standardisasi', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gangguan', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frekuensi Sampling', 'samplingReference': 'Referensi Sampling', 'sensorSections': 'Bagian Sensor', 'annotationPresets': 'Preset Anotasi', 'exportShareRestore': 'Ekspor, Bagikan & Pulihkan', 'deviceSettings': 'Pengaturan Perangkat', 'language': 'Bahasa', 'manageStreams': 'Kelola Stream', 'streamTips': 'Tips
~~~

#### Hit cluster 14: pseudo-source lines 1451192–1451196

Nearby function markers: setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171)

~~~text
 1451185: case 429:
 1451186:                                     r10 = _closure0_slot51;
 1451187:                                     r14 = r10.subscriptionNag;
 1451188:                                     r22 = _closure1_slot0;
 1451189:                                     r10 = _closure0_slot29;
 1451190:                                     r15 = r10.i18n;
 1451191:                                     r12 = r15.t;
 1451192:                                     r11 = 'logger.allBluetoothSensors';
 1451193:                                     r20 = r12.bind(r15)(r11);
 1451194:                                     r15 = r10.i18n;
 1451195:                                     r11 = r15.t;
 1451196:                                     r10 = 'logger.bluetoothUpgradeMessage';
 1451197:                                     r19 = r11.bind(r15)(r10);
 1451198:                                     r21 = function() { // Environment: r5
 1451199:                                         r2 = _closure1_slot24;
 1451200:                                         r0 = undefined;
 1451201:                                         r1 = function(a0) { // Environment: r1
 1451202:                                             r2 = _closure0_slot38;
 1451203:                                             r4 = r2.setSensorEnabled;
 1451204:                                             r2 = _closure2_slot0;
 1451205:                                             r3 = r2.title;
~~~

#### Hit cluster 15: pseudo-source lines 1451223–1451224

Nearby function markers: onPress (line 1451158); onPress (line 1451171)

~~~text
 1451216:                                     r23 = r6;
 1451217:                                     r10 = r25[r14](r24, r23, r22, r21, r20, r19);
 1451218:                                     return r1;
 1451219: case 501:
 1451220:                                     r9 = _closure0_slot51;
 1451221:                                     r12 = r9.subscriptionNag;
 1451222:                                     r22 = _closure1_slot0;
 1451223:                                     r19 = 'Upgrade to unlock more than 5 Bluetooth sensors at once.';
 1451224:                                     r20 = 'Maximum Bluetooth Sensors Reached';
 1451225:                                     r21 = function() { // Environment: r5
 1451226:                                         r2 = _closure1_slot24;
 1451227:                                         r0 = undefined;
 1451228:                                         r1 = function(a0) { // Environment: r1
 1451229:                                             r2 = _closure0_slot38;
 1451230:                                             r4 = r2.setSensorEnabled;
 1451231:                                             r2 = _closure2_slot0;
 1451232:                                             r3 = r2.title;
 1451233:                                             r0 = false;
~~~

### Paid/Ultimate UI metadata and predicate symbols

Matches: 79

#### Hit cluster 1: pseudo-source lines 573437–573437

Nearby function markers: getCachedNames (line 573298); addCachedNamesValue (line 573327); getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422); isPaidSubscriber (line 573437)

~~~text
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
~~~

#### Hit cluster 2: pseudo-source lines 573457–573457

Nearby function markers: getCachedNames (line 573298); addCachedNamesValue (line 573327); getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422); isPaidSubscriber (line 573437)

~~~text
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
~~~

#### Hit cluster 3: pseudo-source lines 674381–674381

Nearby function markers: onPress (line 674325); onPress (line 674352)

~~~text
  674374:                             r7 = r6.getSubscription;
  674375:                             r12 = r7.bind(r1)(r9);
  674376:                             r7 = 'pro';
  674377:                             if(!(r12 !== r7)) { _fun26168_ip = 1494; continue _fun26168 }
  674378: case 1470:
  674379:                             r6 = r6.getSubscription;
  674380:                             r7 = r6.bind(r1)(r9);
  674381:                             r6 = 'ultimate';
  674382:                             r4 = undefined;
  674383:                             if(!(r7 === r6)) { _fun26168_ip = 3697; continue _fun26168 }
  674384: case 1494:
  674385:                             r6 = _closure0_slot34;
  674386:                             r12 = r6.jsx;
  674387:                             r7 = _closure0_slot58;
  674388:                             r6 = {'accentColor': null, 'icon': null, 'text': null, 'subtext': null, 'onPress': null};
  674389:                             r6[0] = r10;
  674390:                             r35 = _closure0_slot15;
~~~

#### Hit cluster 4: pseudo-source lines 675065–675065

Nearby function markers: ThemeColourSelector (line 674934)

~~~text
  675058:                 r18 = r18.default;
  675059:                 r19 = r18.accentColorsPlusPro;
  675060:                 r18 = r19.map;
  675061:                 r17 = function(a0, a1) { // Environment: r17
  675062:                     r3 = _closure0_slot34;
  675063:                     r4 = r3.jsx;
  675064:                     r3 = _closure0_slot62;
  675065:                     r2 = {'color': null, 'state': null, 'setState': null, 'navigation': null, 'proOnly': true};
  675066:                     r5 = a0;
  675067:                     r2[0] = r5;
  675068:                     r5 = _closure1_slot1;
  675069:                     r2[1] = r5;
  675070:                     r5 = _closure1_slot2;
  675071:                     r2[2] = r5;
  675072:                     r1 = _closure1_slot0;
  675073:                     r2[3] = r1;
  675074:                     r0 = undefined;
~~~

#### Hit cluster 5: pseudo-source lines 676503–676503

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  676496:                     var _closure1_slot0 = r7;
  676497:                     r2 = r3.state;
  676498:                     var _closure1_slot1 = r2;
  676499:                     r1 = r3.setState;
  676500:                     var _closure1_slot2 = r1;
  676501:                     r4 = r3.navigation;
  676502:                     var _closure1_slot3 = r4;
  676503:                     r3 = r3.proOnly;
  676504:                     var _closure1_slot4 = r3;
  676505:                     r0 = undefined;
  676506:                     var _closure1_slot5 = r0;
  676507:                     var _closure1_slot6 = r0;
  676508:                     r3 = _closure0_slot5;
  676509:                     r6 = r3.default;
  676510:                     r4 = r6.useCallback;
  676511:                     r3 = new Array(2);
  676512:                     r3[0] = r1;
~~~

#### Hit cluster 6: pseudo-source lines 685712–685712

Nearby function markers: getStudyMeta (line 685543); aggregateSamplingDiagnosis (line 685593); subscriptionNag (line 685694)

~~~text
  685705:                     r6 = r6.bind(r1)(r5);
  685706:                     r2 = null;
  685707:                     if(!(r6 != r2)) { _fun15505_ip = 69; continue _fun15505 }
  685708: case 49:
  685709:                     r5 = a5;
  685710:                     if(!r5) { _fun15505_ip = 192; continue _fun15505 }
  685711: case 58:
  685712:                     r5 = 'ultimate';
  685713:                     if(!(r6 !== r5)) { _fun15505_ip = 192; continue _fun15505 }
  685714: case 69:
  685715:                     r6 = a2;
  685716:                     if(!(r6 != r2)) { _fun15505_ip = 92; continue _fun15505 }
  685717: case 76:
  685718:                     r5 = global;
  685719:                     r5 = r5.setTimeout;
  685720:                     r0 = 0;
  685721:                     r5 = r5.bind(r1)(r6, r0);
~~~

#### Hit cluster 7: pseudo-source lines 696000–696000

Nearby function markers: ?anon_0_onPress (line 695752); promptNotificationsForConfig (line 695939); ?anon_0_promptNotificationsForConfig (line 695945); ?anon_0_promptNotificationsForConfig (line 695953)

~~~text
  695993: case 115:
  695994:                             r12 = _closure1_slot0;
  695995:                             r10 = _closure1_slot1;
  695996:                             r9 = _closure0_slot2;
  695997:                             r11 = r9.decodeConfig;
  695998:                             r8 = undefined;
  695999:                             r11 = r11.bind(r8)(r12);
  696000:                             r9 = r9.isPaidSubscriber;
  696001:                             r9 = r9.bind(r8)(r10);
  696002:                             r10 = r11;
  696003:                             if(r9) { _fun32923_ip = 181; continue _fun32923 }
  696004: case 160:
  696005:                             r9 = {};
  696006:                             r14 = r9;
  696007:                             r13 = r11;
  696008:                             r11 = copyDataProperties(r15, r14);
  696009:                             r9['pushInterruptions'] = r8;
~~~

#### Hit cluster 8: pseudo-source lines 1067482–1067482

Nearby function markers: get (line 1067264); getFormatOptions (line 1067481)

~~~text
 1067475:             r5 = r3[r29];
 1067476:             r5 = r4.bind(r0)(r5);
 1067477:             var _closure0_slot29 = r5;
 1067478:             r3 = r3[r30];
 1067479:             r3 = r4.bind(r0)(r3);
 1067480:             var _closure0_slot30 = r3;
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
~~~

#### Hit cluster 9: pseudo-source lines 1067491–1067491

Nearby function markers: get (line 1067264); getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 10: pseudo-source lines 1067498–1067498

Nearby function markers: get (line 1067264); getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 11: pseudo-source lines 1067505–1067505

Nearby function markers: get (line 1067264); getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 12: pseudo-source lines 1067515–1067515

Nearby function markers: getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 13: pseudo-source lines 1067522–1067522

Nearby function markers: getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 14: pseudo-source lines 1067529–1067529

Nearby function markers: getFormatOptions (line 1067481)

~~~text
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
~~~

#### Hit cluster 15: pseudo-source lines 1147518–1147518

Nearby function markers: BigButton (line 1147328); DetailSection (line 1147432)

~~~text
 1147511: case 351:
 1147512:                     r7 = 'free';
 1147513: case 355:
 1147514:                     r6 = 'pro';
 1147515:                     r3 = r7 === r6;
 1147516:                     if(r3) { _fun18507_ip = 374; continue _fun18507 }
 1147517: case 366:
 1147518:                     r6 = 'ultimate';
 1147519:                     r3 = r7 === r6;
 1147520: case 374:
 1147521:                     r6 = '.csv';
 1147522:                     if(!(r43 !== r6)) { _fun18507_ip = 451; continue _fun18507 }
 1147523: case 382:
 1147524:                     r6 = r20.PARQUET_FORMAT;
 1147525:                     r41 = undefined;
 1147526:                     if(!(r43 === r6)) { _fun18507_ip = 548; continue _fun18507 }
 1147527: case 397:
~~~

#### Hit cluster 16: pseudo-source lines 1149800–1149800

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1149793: case 1083:
 1149794:                     r18 = r21.studyId;
 1149795: case 1089:
 1149796:                     r8 = r18 === r28;
 1149797:                     _closure1_slot36 = r8;
 1149798:                     r15 = r15.getSubscription;
 1149799:                     r18 = r15.bind(r3)(r41);
 1149800:                     r15 = 'ultimate';
 1149801:                     r9 = r18 === r15;
 1149802:                     _closure1_slot37 = r9;
 1149803:                     r15 = _closure0_slot0;
 1149804:                     r15 = r15.useActionSheet;
 1149805:                     r15 = r15.bind(r3)();
 1149806:                     r42 = r15.showActionSheetWithOptions;
 1149807:                     _closure1_slot38 = r42;
 1149808:                     r15 = {'key': null, 'label': null};
 1149809:                     r18 = r20.DETAILS;
~~~

#### Hit cluster 17: pseudo-source lines 1166095–1166095

Nearby function markers: SensorItem (line 1165993); onValueChange (line 1166069); SectionHeader (line 1166087)

~~~text
 1166088:                 _fun18626: for(var _fun18626_ip = 0; ; ) switch(_fun18626_ip) {
 1166089: case 0:
 1166090:                     r3 = a0;
 1166091:                     r24 = r3.title;
 1166092:                     r12 = r3.icon;
 1166093:                     r16 = r3.accentColor;
 1166094:                     r20 = r3.paidOnly;
 1166095:                     r19 = r3.ultimateOnly;
 1166096:                     r25 = r3.subscription;
 1166097:                     r26 = r3.navigation;
 1166098:                     r13 = r3.collapsible;
 1166099:                     r11 = r3.isCollapsed;
 1166100:                     r8 = r3.onToggleCollapse;
 1166101:                     r23 = r3.badgeText;
 1166102:                     r15 = _closure0_slot19;
 1166103:                     r5 = r15.jsxs;
 1166104:                     r7 = _closure0_slot4;
~~~

#### Hit cluster 18: pseudo-source lines 1166844–1166844

Nearby function markers: onPress (line 1166830)

~~~text
 1166837:                             r8 = r8.getSubscription;
 1166838:                             r3 = undefined;
 1166839:                             r9 = r8.bind(r3)(r12);
 1166840:                             r8 = r6.length;
 1166841:                             r0 = 0;
 1166842:                             if(!(r8 > r0)) { _fun28774_ip = 62; continue _fun28774 }
 1166843: case 46:
 1166844:                             r8 = 'ultimate';
 1166845:                             if(!(r9 !== r8)) { _fun28774_ip = 62; continue _fun28774 }
 1166846: case 54:
 1166847:                             r8 = 'pro';
 1166848:                             if(!(r9 === r8)) { _fun28774_ip = 111; continue _fun28774 }
 1166849: case 62:
 1166850:                             r8 = r6.length;
 1166851:                             r1 = 4;
 1166852:                             r4 = r8 >= r1;
 1166853:                             r2 = true;
~~~

#### Hit cluster 19: pseudo-source lines 1167151–1167151

Nearby function markers: setValue (line 1166922); onPress (line 1167037); onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088)

~~~text
 1167144:                                     var _closure2_slot0 = r7;
 1167145:                                     r13 = undefined;
 1167146:                                     var _closure3_slot0 = r13;
 1167147:                                     r8 = _closure1_slot6;
 1167148:                                     r8 = r8.getSubscription;
 1167149:                                     r12 = _closure1_slot4;
 1167150:                                     r9 = r8.bind(r13)(r12);
 1167151:                                     r8 = 'ultimate';
 1167152:                                     if(!(r9 === r8)) { _fun37864_ip = 239; continue _fun37864 }
 1167153: case 205:
 1167154:                                     r8 = _closure1_slot26;
 1167155:                                     r9 = r8.bind(r13)();
 1167156:                                     r8 = 1;
 1167157:                                     _closure2_slot2 = r8;
 1167158:                                     r2 = r8;
 1167159:                                     _closure2_slot3 = r8;
 1167160: case 227: // try_end2
~~~

#### Hit cluster 20: pseudo-source lines 1170405–1170405

Nearby function markers: keyExtractor (line 1170390); renderSectionHeader (line 1170397)

~~~text
 1170398:                         _fun28795: for(var _fun28795_ip = 0; ; ) switch(_fun28795_ip) {
 1170399: case 0:
 1170400:                             r2 = a0;
 1170401:                             r2 = r2.section;
 1170402:                             r9 = r2.title;
 1170403:                             var _closure2_slot0 = r9;
 1170404:                             r12 = r2.icon;
 1170405:                             r10 = r2.ultimateOnly;
 1170406:                             r11 = r2.paidOnly;
 1170407:                             r8 = r2.collapsible;
 1170408:                             r7 = r2.badge;
 1170409:                             r3 = _closure0_slot19;
 1170410:                             r4 = r3.jsx;
 1170411:                             r3 = _closure0_slot33;
 1170412:                             r2 = {'title': null, 'icon': null, 'accentColor': null, 'paidOnly': null, 'ultimateOnly': null, 'subscription': null, 'navigation': null, 'collapsible': null, 'isCollapsed': null, 'onToggleCollapse': null, 'badgeText': null};
 1170413:                             r2[0] = r9;
 1170414:                             r2[1] = r12;
~~~

#### Hit cluster 21: pseudo-source lines 1170412–1170412

Nearby function markers: keyExtractor (line 1170390); renderSectionHeader (line 1170397)

~~~text
 1170405:                             r10 = r2.ultimateOnly;
 1170406:                             r11 = r2.paidOnly;
 1170407:                             r8 = r2.collapsible;
 1170408:                             r7 = r2.badge;
 1170409:                             r3 = _closure0_slot19;
 1170410:                             r4 = r3.jsx;
 1170411:                             r3 = _closure0_slot33;
 1170412:                             r2 = {'title': null, 'icon': null, 'accentColor': null, 'paidOnly': null, 'ultimateOnly': null, 'subscription': null, 'navigation': null, 'collapsible': null, 'isCollapsed': null, 'onToggleCollapse': null, 'badgeText': null};
 1170413:                             r2[0] = r9;
 1170414:                             r2[1] = r12;
 1170415:                             r12 = _closure1_slot9;
 1170416:                             r2[2] = r12;
 1170417:                             r2[3] = r11;
 1170418:                             r2[4] = r10;
 1170419:                             r10 = _closure1_slot3;
 1170420:                             r10 = r10.subscription;
 1170421:                             r2[5] = r10;
~~~

#### Hit cluster 22: pseudo-source lines 1170682–1170682

Nearby function markers: renderItem (line 1170473); renderSectionFooter (line 1170508); ListFooterComponent (line 1170521); onPress (line 1170568); onPress (line 1170594); onPress (line 1170620)

~~~text
 1170675: case 189:
 1170676:                                     r3 = _closure1_slot10;
 1170677:                                     if(r3) { _fun35273_ip = 255; continue _fun35273 }
 1170678: case 196:
 1170679:                                     r3 = _closure0_slot6;
 1170680:                                     r3 = r3.getSubscription;
 1170681:                                     r5 = r3.bind(r0)(r10);
 1170682:                                     r3 = 'ultimate';
 1170683:                                     if(!(r5 !== r3)) { _fun35273_ip = 255; continue _fun35273 }
 1170684: case 219:
 1170685:                                     r3 = _closure0_slot10;
 1170686:                                     r7 = r3.subscriptionNag;
 1170687:                                     r17 = true;
 1170688:                                     r18 = 'You need to be subscribed to the Ultimate tier to add a logo to your Study. Remove the logo under Customise to continue.';
 1170689:                                     r19 = 'Study Logo';
 1170690:                                     r23 = undefined;
 1170691:                                     r22 = r10;
~~~

#### Hit cluster 23: pseudo-source lines 1170922–1170922

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1170915:                                     r12 = r9.bind(r0)(r7);
 1170916:                                     r9 = r10.storageRegion;
 1170917:                                     if(!(r9 != r13)) { _fun35273_ip = 960; continue _fun35273 }
 1170918: case 904:
 1170919:                                     r9 = 'pro';
 1170920:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170921: case 912:
 1170922:                                     r9 = 'ultimate';
 1170923:                                     if(!(r12 !== r9)) { _fun35273_ip = 960; continue _fun35273 }
 1170924: case 920:
 1170925:                                     r9 = _closure0_slot10;
 1170926:                                     r16 = r9.subscriptionNag;
 1170927:                                     r21 = _closure1_slot0;
 1170928:                                     r17 = true;
 1170929:                                     r18 = 'Selecting a specific storage location is only available with Pro and Ultimate subscriptions.';
 1170930:                                     r19 = 'Storage Location';
 1170931:                                     r20 = function() {
~~~

#### Hit cluster 24: pseudo-source lines 1171223–1171223

Nearby function markers: validateUploadReminders (line 1171212)

~~~text
 1171216:                     r3 = _closure0_slot6;
 1171217:                     r3 = r3.getSubscription;
 1171218:                     r0 = undefined;
 1171219:                     r4 = r3.bind(r0)(r7);
 1171220:                     r3 = a0;
 1171221:                     if(!r3) { _fun18635_ip = 45; continue _fun18635 }
 1171222: case 29:
 1171223:                     r3 = 'ultimate';
 1171224:                     if(!(r4 !== r3)) { _fun18635_ip = 45; continue _fun18635 }
 1171225: case 37:
 1171226:                     r3 = 'pro';
 1171227:                     if(!(r4 === r3)) { _fun18635_ip = 49; continue _fun18635 }
 1171228: case 45:
 1171229:                     r1 = true;
 1171230:                     return r1;
 1171231: case 49:
 1171232:                     r12 = a2;
~~~

#### Hit cluster 25: pseudo-source lines 1171263–1171263

Nearby function markers: validateUploadReminders (line 1171212); validateReminders (line 1171250)

~~~text
 1171256:                     r5 = r5.getSubscription;
 1171257:                     r2 = undefined;
 1171258:                     r6 = r5.bind(r2)(r8);
 1171259:                     r5 = r4.length;
 1171260:                     r0 = 0;
 1171261:                     if(!(r5 > r0)) { _fun18636_ip = 53; continue _fun18636 }
 1171262: case 37:
 1171263:                     r5 = 'ultimate';
 1171264:                     if(!(r6 !== r5)) { _fun18636_ip = 53; continue _fun18636 }
 1171265: case 45:
 1171266:                     r5 = 'pro';
 1171267:                     if(!(r6 === r5)) { _fun18636_ip = 101; continue _fun18636 }
 1171268: case 53:
 1171269:                     r4 = r4.length;
 1171270:                     r0 = 4;
 1171271:                     if(!(!(r4 >= r0))) { _fun18636_ip = 69; continue _fun18636 }
 1171272: case 65:
~~~

#### Hit cluster 26: pseudo-source lines 1172412–1172412

Nearby function markers: get (line 1172175); badge (line 1172356); badge (line 1172376); badge (line 1172395)

~~~text
 1172405:                     r1 = r2.length;
 1172406: case 25:
 1172407:                     return r1;
 1172408:                 }
 1172409:             };
 1172410:             r5[5] = r6;
 1172411:             r4[9] = r5;
 1172412:             r5 = {'title': 'Customise', 'icon': 'brush', 'data': null, 'ultimateOnly': true, 'collapsible': true};
 1172413:             r6 = ['customId'];
 1172414:             r5[2] = r6;
 1172415:             r4[10] = r5;
 1172416:             var _closure0_slot20 = r4;
 1172417:             r0 = 15;
 1172418:             var _closure0_slot21 = r0;
 1172419:             r0 = 51200;
 1172420:             var _closure0_slot22 = r0;
 1172421:             r0 = 47;
~~~

#### Hit cluster 27: pseudo-source lines 1172436–1172436

Nearby function markers: badge (line 1172356); badge (line 1172376); badge (line 1172395)

~~~text
 1172429:             r4 = new Array(4);
 1172430:             r5 = {'label': 'S', 'description': 'Ideal for sharing data amongst a few people.', 'maxCount': 3, 'tier': 'free'};
 1172431:             r4[0] = r5;
 1172432:             r5 = {'label': 'M', 'description': 'Medium Studies for small groups of people in research groups.', 'maxCount': 10, 'tier': 'plus'};
 1172433:             r4[1] = r5;
 1172434:             r5 = {'label': 'L', 'description': 'Larger scale research Studies in academia or industry.', 'maxCount': 100, 'tier': 'pro'};
 1172435:             r4[2] = r5;
 1172436:             r5 = {'label': 'XL', 'description': 'Massive Studies with thousands of participants.', 'maxCount': 2000, 'tier': 'ultimate'};
 1172437:             r4[3] = r5;
 1172438:             var _closure0_slot28 = r4;
 1172439:             r4 = new Array(3);
 1172440:             r5 = {'label': 'Sensor Logger Cloud', 'description': "Automatically upload to Sensor Logger's secure servers from which you can download later, with no need for participants to share it manually. File size and storage limits apply."};
 1172441:             r4[0] = r5;
 1172442:             r5 = {'label': 'Manual', 'description': 'At the end of each recording, the participants follow your instructions on how to share their data with you. No user data goes through our servers.'};
 1172443:             r4[1] = r5;
 1172444:             r5 = {'label': 'Bring Your Own Bucket', 'description': 'Participants upload to your S3 compatible storage bucket. No user data goes through our servers. Ultimate subscription required.'};
 1172445:             r4[2] = r5;
~~~

#### Hit cluster 28: pseudo-source lines 1186683–1186683

Nearby function markers: setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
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
~~~

#### Hit cluster 29: pseudo-source lines 1187139–1187139

Nearby function markers: setValue (line 1186926); setValue (line 1186997)

~~~text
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
~~~

#### Hit cluster 30: pseudo-source lines 1372296–1372296

Nearby function markers: keyExtractor (line 1372284); renderSectionHeader (line 1372291)

~~~text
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
~~~

#### Hit cluster 31: pseudo-source lines 1372301–1372301

Nearby function markers: keyExtractor (line 1372284); renderSectionHeader (line 1372291)

~~~text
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
~~~

#### Hit cluster 32: pseudo-source lines 1375748–1375748

Nearby function markers: get (line 1375565); getExportOptions (line 1375671)

~~~text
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
~~~

#### Hit cluster 33: pseudo-source lines 1453266–1453266

Nearby function markers: CounterButton (line 1453026); allowToRecord (line 1453239)

~~~text
 1453259:                     r6 = 'free';
 1453260: case 64:
 1453261:                     if(!(r5 == r1)) { _fun21635_ip = 96; continue _fun21635 }
 1453262: case 68:
 1453263:                     r5 = 'pro';
 1453264:                     if(!(r6 !== r5)) { _fun21635_ip = 104; continue _fun21635 }
 1453265: case 76:
 1453266:                     r5 = 'ultimate';
 1453267:                     if(!(r6 !== r5)) { _fun21635_ip = 104; continue _fun21635 }
 1453268: case 84:
 1453269:                     r4 = r4.length;
 1453270:                     r0 = 10;
 1453271:                     if(!(!(r4 >= r0))) { _fun21635_ip = 100; continue _fun21635 }
 1453272: case 96:
 1453273:                     r1 = true;
 1453274:                     return r1;
 1453275: case 100:
~~~

#### Hit cluster 34: pseudo-source lines 1475098–1475098

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1475091:                             r12[0] = r15;
 1475092:                             r12[1] = r7;
 1475093:                             r12 = r14.bind(r2)(r13, r12);
 1475094:                             r8[1] = r12;
 1475095:                             r10 = r11.bind(r2)(r10, r8);
 1475096:                             r8 = new Array(2);
 1475097:                             r8[0] = r10;
 1475098:                             r11 = ['free', 'plus', 'pro', 'ultimate'];
 1475099:                             r10 = r11.map;
 1475100:                             r9 = function(a0) { // Environment: r9
 1475101:                                 _fun38168: for(var _fun38168_ip = 0; ; ) switch(_fun38168_ip) {
 1475102: case 0:
 1475103:                                     r4 = a0;
 1475104:                                     r6 = _closure0_slot18;
 1475105:                                     r3 = r6.jsx;
 1475106:                                     r5 = _closure0_slot7;
 1475107:                                     r2 = r5.View;
~~~

#### Hit cluster 35: pseudo-source lines 1476877–1476893

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476870:             r9 = {'tier': 'Custom', 'for': 'Reach Out For Bespoke Solutions', 'icon': 'build', 'data': null};
 1476871:             r11 = new Array(0);
 1476872:             r9[3] = r11;
 1476873:             r5[4] = r9;
 1476874:             var _closure0_slot19 = r5;
 1476875:             r9 = {'section': 'Recording', 'icon': 'cog', 'features': null};
 1476876:             r5 = {'Unlimited Recordings': null, 'Max Stored Recording': null, 'Smart Name': null, 'Workflow': null, 'Timestamps': null, 'Checkpoint Interval': null, 'Snapshot': null, 'Recording on Boot': null, 'Audio Indicator': null};
 1476877:             r11 = {'free': true, 'plus': true, 'pro': true, 'ultimate': true};
 1476878:             r5[0] = r11;
 1476879:             r11 = {'free': 10, 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476880:             r5[1] = r11;
 1476881:             r11 = {'free': true, 'plus': true, 'pro': true, 'ultimate': true};
 1476882:             r5[2] = r11;
 1476883:             r11 = {'free': 'Classic', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476884:             r5[3] = r11;
 1476885:             r11 = {'free': 'Epoch Only', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476886:             r5[4] = r11;
 1476887:             r11 = {'free': '24 Hours', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476888:             r5[5] = r11;
 1476889:             r11 = {'free': 'Every 24 Hr', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476890:             r5[6] = r11;
 1476891:             r11 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476892:             r5[7] = r11;
 1476893:             r11 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476894:             r5[8] = r11;
 1476895:             r9[2] = r5;
 1476896:             r5 = new Array(10);
 1476897:             r5[0] = r9;
 1476898:             r9 = {'section': 'Rule Engine', 'icon': 'rocket', 'features': null};
 1476899:             r11 = {'Rules': null};
 1476900:             r13 = {'free': 1, 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476901:             r11[0] = r13;
 1476902:             r9[2] = r11;
~~~

#### Hit cluster 36: pseudo-source lines 1476900–1476900

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476893:             r11 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476894:             r5[8] = r11;
 1476895:             r9[2] = r5;
 1476896:             r5 = new Array(10);
 1476897:             r5[0] = r9;
 1476898:             r9 = {'section': 'Rule Engine', 'icon': 'rocket', 'features': null};
 1476899:             r11 = {'Rules': null};
 1476900:             r13 = {'free': 1, 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476901:             r11[0] = r13;
 1476902:             r9[2] = r11;
 1476903:             r5[1] = r9;
 1476904:             r9 = {'section': 'Streaming', 'icon': 'globe', 'features': null};
 1476905:             r11 = {'HTTP Push': null, 'Batch Size': null, 'Skip Writing': null, 'MQTT Push': null, 'MQTT Subscription': null, 'Interruption Notifications': null, 'Meshtastic LoRa': null};
 1476906:             r13 = {'free': true, 'plus': true, 'pro': true, 'ultimate': true};
 1476907:             r11[0] = r13;
 1476908:             r13 = {'free': '1s', 'plus': 'Customizable', 'pro': 'Customizable', 'ultimate': 'Customizable'};
 1476909:             r11[1] = r13;
~~~

#### Hit cluster 37: pseudo-source lines 1476906–1476918

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476899:             r11 = {'Rules': null};
 1476900:             r13 = {'free': 1, 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476901:             r11[0] = r13;
 1476902:             r9[2] = r11;
 1476903:             r5[1] = r9;
 1476904:             r9 = {'section': 'Streaming', 'icon': 'globe', 'features': null};
 1476905:             r11 = {'HTTP Push': null, 'Batch Size': null, 'Skip Writing': null, 'MQTT Push': null, 'MQTT Subscription': null, 'Interruption Notifications': null, 'Meshtastic LoRa': null};
 1476906:             r13 = {'free': true, 'plus': true, 'pro': true, 'ultimate': true};
 1476907:             r11[0] = r13;
 1476908:             r13 = {'free': '1s', 'plus': 'Customizable', 'pro': 'Customizable', 'ultimate': 'Customizable'};
 1476909:             r11[1] = r13;
 1476910:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476911:             r11[2] = r13;
 1476912:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476913:             r11[3] = r13;
 1476914:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476915:             r11[4] = r13;
 1476916:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476917:             r11[5] = r13;
 1476918:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476919:             r11[6] = r13;
 1476920:             r9[2] = r11;
 1476921:             r5[2] = r9;
 1476922:             r9 = {'section': 'Sensor Configuration', 'icon': 'cog', 'features': null};
 1476923:             r11 = {'Microphone': null, 'Camera Flash, Quality, Mode & Depth': null};
 1476924:             r13 = {'free': 'Lossy', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476925:             r11[0] = r13;
 1476926:             r13 = {'free': 'Defaults', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476927:             r11[1] = r13;
~~~

#### Hit cluster 38: pseudo-source lines 1476924–1476926

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476917:             r11[5] = r13;
 1476918:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476919:             r11[6] = r13;
 1476920:             r9[2] = r11;
 1476921:             r5[2] = r9;
 1476922:             r9 = {'section': 'Sensor Configuration', 'icon': 'cog', 'features': null};
 1476923:             r11 = {'Microphone': null, 'Camera Flash, Quality, Mode & Depth': null};
 1476924:             r13 = {'free': 'Lossy', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476925:             r11[0] = r13;
 1476926:             r13 = {'free': 'Defaults', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476927:             r11[1] = r13;
 1476928:             r9[2] = r11;
 1476929:             r5[3] = r9;
 1476930:             r9 = {'section': 'Bluetooth Beacons', 'icon': 'bluetooth', 'features': null};
 1476931:             r11 = {'RSSI Threshold': null, 'Continuous Scanning': null, 'Simultaneous Devices': null};
 1476932:             r13 = {'free': '> -70dBm', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476933:             r11[0] = r13;
 1476934:             r13 = {'free': false, 'plus': 'Available', 'pro': 'Available', 'ultimate': 'Available'};
 1476935:             r11[1] = r13;
~~~

#### Hit cluster 39: pseudo-source lines 1476932–1476936

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476925:             r11[0] = r13;
 1476926:             r13 = {'free': 'Defaults', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476927:             r11[1] = r13;
 1476928:             r9[2] = r11;
 1476929:             r5[3] = r9;
 1476930:             r9 = {'section': 'Bluetooth Beacons', 'icon': 'bluetooth', 'features': null};
 1476931:             r11 = {'RSSI Threshold': null, 'Continuous Scanning': null, 'Simultaneous Devices': null};
 1476932:             r13 = {'free': '> -70dBm', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476933:             r11[0] = r13;
 1476934:             r13 = {'free': false, 'plus': 'Available', 'pro': 'Available', 'ultimate': 'Available'};
 1476935:             r11[1] = r13;
 1476936:             r13 = {'free': '5', 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476937:             r11[2] = r13;
 1476938:             r9[2] = r11;
 1476939:             r5[4] = r9;
 1476940:             r9 = {'section': 'Annotations', 'icon': 'pencil-alt', 'features': null};
 1476941:             r11 = {'Presets': null};
 1476942:             r13 = {'free': 'Up to 3', 'plus': '100', 'pro': '100', 'ultimate': '100'};
 1476943:             r11[0] = r13;
 1476944:             r9[2] = r11;
 1476945:             r5[5] = r9;
~~~

#### Hit cluster 40: pseudo-source lines 1476942–1476942

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476935:             r11[1] = r13;
 1476936:             r13 = {'free': '5', 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1476937:             r11[2] = r13;
 1476938:             r9[2] = r11;
 1476939:             r5[4] = r9;
 1476940:             r9 = {'section': 'Annotations', 'icon': 'pencil-alt', 'features': null};
 1476941:             r11 = {'Presets': null};
 1476942:             r13 = {'free': 'Up to 3', 'plus': '100', 'pro': '100', 'ultimate': '100'};
 1476943:             r11[0] = r13;
 1476944:             r9[2] = r11;
 1476945:             r5[5] = r9;
 1476946:             r9 = {'section': 'Exports', 'icon': 'share', 'features': null};
 1476947:             r11 = {'Formats': null, 'Combined CSV': null, 'Naming Pattern': null};
 1476948:             r13 = {'free': 'CSV, JSON', 'plus': 'CSV, JSON, XLSX, KML, SQlite', 'pro': 'CSV, JSON, XLSX, KML, SQlite', 'ultimate': 'CSV, JSON, XLSX, KML, SQlite'};
 1476949:             r11[0] = r13;
 1476950:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476951:             r11[1] = r13;
~~~

#### Hit cluster 41: pseudo-source lines 1476948–1476952

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476941:             r11 = {'Presets': null};
 1476942:             r13 = {'free': 'Up to 3', 'plus': '100', 'pro': '100', 'ultimate': '100'};
 1476943:             r11[0] = r13;
 1476944:             r9[2] = r11;
 1476945:             r5[5] = r9;
 1476946:             r9 = {'section': 'Exports', 'icon': 'share', 'features': null};
 1476947:             r11 = {'Formats': null, 'Combined CSV': null, 'Naming Pattern': null};
 1476948:             r13 = {'free': 'CSV, JSON', 'plus': 'CSV, JSON, XLSX, KML, SQlite', 'pro': 'CSV, JSON, XLSX, KML, SQlite', 'ultimate': 'CSV, JSON, XLSX, KML, SQlite'};
 1476949:             r11[0] = r13;
 1476950:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476951:             r11[1] = r13;
 1476952:             r13 = {'free': 'Default', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476953:             r11[2] = r13;
 1476954:             r9[2] = r11;
 1476955:             r5[6] = r9;
 1476956:             r9 = {'section': 'Eye Candies', 'icon': 'palette', 'features': null};
 1476957:             r11 = {'Theme Colour': null, 'Custom Icon': null};
 1476958:             r13 = {'free': 'Limited', 'plus': 'All', 'pro': 'All', 'ultimate': 'All'};
 1476959:             r11[0] = r13;
 1476960:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476961:             r11[1] = r13;
~~~

#### Hit cluster 42: pseudo-source lines 1476958–1476960

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476951:             r11[1] = r13;
 1476952:             r13 = {'free': 'Default', 'plus': 'Custom', 'pro': 'Custom', 'ultimate': 'Custom'};
 1476953:             r11[2] = r13;
 1476954:             r9[2] = r11;
 1476955:             r5[6] = r9;
 1476956:             r9 = {'section': 'Eye Candies', 'icon': 'palette', 'features': null};
 1476957:             r11 = {'Theme Colour': null, 'Custom Icon': null};
 1476958:             r13 = {'free': 'Limited', 'plus': 'All', 'pro': 'All', 'ultimate': 'All'};
 1476959:             r11[0] = r13;
 1476960:             r13 = {'free': false, 'plus': true, 'pro': true, 'ultimate': true};
 1476961:             r11[1] = r13;
 1476962:             r9[2] = r11;
 1476963:             r5[7] = r9;
 1476964:             r11 = r7.Math;
 1476965:             r9 = r11.round;
 1476966:             r11 = r9.bind(r11)(r0);
 1476967:             r9 = r7.HermesInternal;
 1476968:             r9 = r9.concat;
 1476969:             r11 = r9.bind(r8)(r11, r12);
~~~

#### Hit cluster 43: pseudo-source lines 1476970–1476970

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476963:             r5[7] = r9;
 1476964:             r11 = r7.Math;
 1476965:             r9 = r11.round;
 1476966:             r11 = r9.bind(r11)(r0);
 1476967:             r9 = r7.HermesInternal;
 1476968:             r9 = r9.concat;
 1476969:             r11 = r9.bind(r8)(r11, r12);
 1476970:             r9 = {'free': null, 'plus': null, 'pro': null, 'ultimate': null};
 1476971:             r9[0] = r11;
 1476972:             r11 = r7.HermesInternal;
 1476973:             r11 = r11.concat;
 1476974:             r11 = r11.bind(r8)(r1, r10);
 1476975:             r9[1] = r11;
 1476976:             r11 = r7.HermesInternal;
 1476977:             r11 = r11.concat;
 1476978:             r11 = r11.bind(r8)(r2, r10);
 1476979:             r9[2] = r11;
~~~

#### Hit cluster 44: pseudo-source lines 1476987–1477013

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1476980:             r7 = r7.HermesInternal;
 1476981:             r7 = r7.concat;
 1476982:             r10 = r7.bind(r8)(r3, r10);
 1476983:             r7 = {'section': 'Studies & Stories', 'icon': 'cloud', 'features': null};
 1476984:             r8 = {'Cloud Storage': null, 'Number of Studies': null, 'Study Size': null, 'Study Extension': null, 'Questionnaire': null, 'Study Identifier': null, 'Custom Logo': null, 'Uploads per Participant': null, 'Max Participant Local Recordings': null, 'Notifications': null, 'Delete Individual Uploaded Recording': null, 'Participant Data Delivery Mechanism': null, 'Data Storage Location': null, 'Participant Can Change Device Settings': null, 'Webhooks': null};
 1476985:             r9[3] = r10;
 1476986:             r8[0] = r9;
 1476987:             r9 = {'free': 2, 'plus': 5, 'pro': 10, 'ultimate': 50};
 1476988:             r8[1] = r9;
 1476989:             r9 = {'free': '3 Participants', 'plus': '10 Participants', 'pro': '100 Participants', 'ultimate': '2K Participants'};
 1476990:             r8[2] = r9;
 1476991:             r9 = {'free': '1 month at a time', 'plus': '2 months at a time', 'pro': '3 months at a time', 'ultimate': '4 months at a time'};
 1476992:             r8[3] = r9;
 1476993:             r9 = {'free': '1 Question', 'plus': '3 Questions', 'pro': '3 Questions', 'ultimate': '100 Questions'};
 1476994:             r8[4] = r9;
 1476995:             r9 = {'free': 'Random', 'plus': 'Random', 'pro': 'Random', 'ultimate': 'Custom'};
 1476996:             r8[5] = r9;
 1476997:             r9 = {'free': false, 'plus': false, 'pro': false, 'ultimate': true};
 1476998:             r8[6] = r9;
 1476999:             r9 = {'free': 'Unlimited', 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1477000:             r8[7] = r9;
 1477001:             r9 = {'free': '10, Unless Paid Participant', 'plus': '10, Unless Paid Participant', 'pro': 'Always Unlimited', 'ultimate': 'Always Unlimited'};
 1477002:             r8[8] = r9;
 1477003:             r9 = {'free': false, 'plus': false, 'pro': true, 'ultimate': true};
 1477004:             r8[9] = r9;
 1477005:             r9 = {'free': false, 'plus': false, 'pro': true, 'ultimate': true};
 1477006:             r8[10] = r9;
 1477007:             r9 = {'free': 'Cloud or Manual', 'plus': 'Cloud or Manual', 'pro': 'Cloud or Manual', 'ultimate': 'Cloud, Manual or Bring Your Own Bucket'};
 1477008:             r8[11] = r9;
 1477009:             r9 = {'free': 'Automatic', 'plus': 'Automatic', 'pro': 'Automatic, US or EU', 'ultimate': 'Automatic, US or EU'};
 1477010:             r8[12] = r9;
 1477011:             r9 = {'free': 'No, Unless Paid Participant', 'plus': 'No, Unless Paid Participant', 'pro': 'Always', 'ultimate': 'Always'};
 1477012:             r8[13] = r9;
 1477013:             r9 = {'free': 'Unlimited', 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1477014:             r8[14] = r9;
 1477015:             r7[2] = r8;
 1477016:             r5[8] = r7;
 1477017:             r7 = {'section': 'Support', 'icon': 'envelope', 'features': null};
 1477018:             r8 = {'Email Support': null};
 1477019:             r9 = {'free': 'Limited', 'plus': 'Priority', 'pro': 'Priority', 'ultimate': 'Super Priority'};
 1477020:             r8[0] = r9;
 1477021:             r7[2] = r8;
 1477022:             r5[9] = r7;
~~~

#### Hit cluster 45: pseudo-source lines 1477019–1477019

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1477012:             r8[13] = r9;
 1477013:             r9 = {'free': 'Unlimited', 'plus': 'Unlimited', 'pro': 'Unlimited', 'ultimate': 'Unlimited'};
 1477014:             r8[14] = r9;
 1477015:             r7[2] = r8;
 1477016:             r5[8] = r7;
 1477017:             r7 = {'section': 'Support', 'icon': 'envelope', 'features': null};
 1477018:             r8 = {'Email Support': null};
 1477019:             r9 = {'free': 'Limited', 'plus': 'Priority', 'pro': 'Priority', 'ultimate': 'Super Priority'};
 1477020:             r8[0] = r9;
 1477021:             r7[2] = r8;
 1477022:             r5[9] = r7;
 1477023:             var _closure0_slot20 = r5;
 1477024:             return r4;
 1477025:         }
 1477026:     };
 1477027:     r3 = r8.bind(r2)(r3, r7, r6);
 1477028:     r8 = r0.__d;
~~~

#### Hit cluster 46: pseudo-source lines 1520379–1520379

Nearby function markers: isAsyncIterable (line 1520173); ensureAsyncIterable (line 1520185); StorageLocationScreen (line 1520217); setSelected (line 1520347)

~~~text
 1520372:                             r4 = r4.getSubscription;
 1520373:                             r7 = _closure1_slot2;
 1520374:                             r0 = undefined;
 1520375:                             r6 = r4.bind(r0)(r7);
 1520376:                             r4 = 'pro';
 1520377:                             if(!(r6 !== r4)) { _fun30864_ip = 97; continue _fun30864 }
 1520378: case 89:
 1520379:                             r4 = 'ultimate';
 1520380:                             if(!(r6 === r4)) { _fun30864_ip = 119; continue _fun30864 }
 1520381: case 97:
 1520382:                             r4 = _closure1_slot3;
 1520383:                             r1 = undefined;
 1520384:                             r4 = r4.bind(r1)(r5);
 1520385:                             r4 = _closure1_slot1;
 1520386:                             r4 = r4.bind(r1)(r5);
 1520387:                             return r1;
 1520388: case 119:
~~~

## 2. Subscription-state and limit-field index

Compact index of likely local state/property checks. Resource strings and SDK internals are retained as candidates but are not automatically treated as executable gates.

- Line 569725: get (line 569544); get (line 569555); get (line 569566); getData (line 569573); get (line 569678); useStore (line 569685); get (line 569710); get (line 569720) —             r13 = 'freeTierLimits';
- Line 569925: get (line 569678); useStore (line 569685); get (line 569710); get (line 569720); studyLinkToId (line 569728); canEncodeAsQr (line 569737); getExportable (line 569775); restoreFromExported (line 569890) —                     r13 = r5.subscription;
- Line 573431: setInlinePreviewHistory (line 573288); getCachedNames (line 573298); addCachedNamesValue (line 573327); getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422) —                     r1 = r2.subscription;
- Line 573446: getCachedNames (line 573298); addCachedNamesValue (line 573327); getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422); isPaidSubscriber (line 573437) —                     r3 = r2.subscription;
- Line 573463: addCachedNamesValue (line 573327); getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422); isPaidSubscriber (line 573437); setSubscription (line 573458) —                     r1 = r3.subscription;
- Line 573511: getCachedNamesEnabled (line 573364); setCachedNamesEnabled (line 573383); getWhatsNewVersion (line 573393); setWhatsNewVersion (line 573412); getSubscription (line 573422); isPaidSubscriber (line 573437); setSubscription (line 573458); onPress (line 573495) —                     r1['subscription'] = r2;
- Line 676544: onPress (line 676534) —                             r6 = r3.subscriptionNag;
- Line 685694: get (line 685422); OffBadge (line 685430); OnBadge (line 685444); SectionHeader (line 685458); getStudyMeta (line 685543); aggregateSamplingDiagnosis (line 685593); subscriptionNag (line 685694) —             r13 = function(a0, a1, a2, a3, a4, a5) { // Original name: subscriptionNag, environment: r4
- Line 685769: get (line 685422); OffBadge (line 685430); OnBadge (line 685444); SectionHeader (line 685458); getStudyMeta (line 685543); aggregateSamplingDiagnosis (line 685593); subscriptionNag (line 685694); onPress (line 685741) —             r6['subscriptionNag'] = r13;
- Line 823908: b (line 823564); zy (line 823695); Ay (line 823719) —                                     r5 = 'subscription';
- Line 827027: get customerEmail (line 826813); get defaultPriceBreakdown (line 826822); get onClose (line 826839); get hideBackButton (line 826845); get lastTaxCustomerDetailsStore (line 826853); get subscriptionChangeStartData (line 826859); get isConfirmingProductChange (line 826868); get productChangeConfirmError (line 826877) —                             r19 = 'subscription';
- Line 827112: get customerEmail (line 826813); get defaultPriceBreakdown (line 826822); get onClose (line 826839); get hideBackButton (line 826845); get lastTaxCustomerDetailsStore (line 826853); get subscriptionChangeStartData (line 826859); get isConfirmingProductChange (line 826868); get productChangeConfirmError (line 826877) —                                     r7 = 'subscription';
- Line 828142: No nearby Original name marker found in the preceding 250 pseudo-source lines. —                                                 r5 = 'subscription';
- Line 835486: ?anon_0_de (line 835089); d (line 835232) —                                                     r2 = 'subscription';
- Line 849546: g (line 849516) —                                                     r2 = 'subscription';
- Line 876176: translateDate (line 875784); replaceVariables (line 875829); translate (line 875896); translatePeriod (line 875919); translatePeriodUnit (line 875993); translatePeriodFrequency (line 876045); translateDate (line 876129) —                     r31 = 'subscription';
- Line 876928: pi (line 876529); _i (line 876774); gi (line 876777); mi (line 876868); fi (line 876871); hi (line 876874); vi (line 876877) —                                     r4 = 'subscription';
- Line 903781: has (line 903418); vw (line 903475); invalidateAllCaches (line 903592); cacheVirtualCurrencies (line 903602); getCachedVirtualCurrencies (line 903621); invalidateVirtualCurrenciesCache (line 903647); getCachedData (line 903658); Mw (line 903698) —                             r6 = 'subscription';
- Line 925965: _emitFinalProgressEvent (line 925875); normalizePath (line 925921); get (line 925939); <instance_members_initializer:FileSystemWatcher> (line 925962) —                 r1['subscription'] = r0;
- Line 926019: _emitFinalProgressEvent (line 925875); normalizePath (line 925921); get (line 925939); <instance_members_initializer:FileSystemWatcher> (line 925962); mapEvent (line 925975); remove (line 926010) —                     r3 = r1.subscription;
- Line 926026: _emitFinalProgressEvent (line 925875); normalizePath (line 925921); get (line 925939); <instance_members_initializer:FileSystemWatcher> (line 925962); mapEvent (line 925975); remove (line 926010) —                     r1['subscription'] = r0;
- Line 1057547: get (line 1057233); getParquetOptionsFromState (line 1057240); AppIconScreen (line 1057355); onPress (line 1057488); onPress (line 1057535) —                                 r7 = r3.subscriptionNag;
- Line 1166096: SensorItem (line 1165993); onValueChange (line 1166069); SectionHeader (line 1166087) —                     r25 = r3.subscription;
- Line 1166196: SensorItem (line 1165993); onValueChange (line 1166069); SectionHeader (line 1166087) —                     r10 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': null};
- Line 1166215: SensorItem (line 1165993); onValueChange (line 1166069); SectionHeader (line 1166087) —                     r17 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': null};
- Line 1166866: RenderSection (line 1166548); onPress (line 1166830) —                             r10 = r7.subscriptionNag;
- Line 1167166: onPress (line 1166830); setValue (line 1166922); onPress (line 1167037); onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088) —                                     r11 = r7.subscriptionNag;
- Line 1167291: setValue (line 1166922); onPress (line 1167037); onPress (line 1167078); ?anon_0_onPress (line 1167084); ?anon_0_onPress (line 1167088); onChange (line 1167261) —                             r7 = r3.subscriptionNag;
- Line 1168368: onPress (line 1168012); onPress (line 1168031); setValue (line 1168050); setSelected (line 1168130); onPress (line 1168180); setSensorEnabled (line 1168332) —                                 r11 = r8.subscriptionNag;
- Line 1168860: onPress (line 1168789); onSave (line 1168797); questionnaireNag (line 1168858) —                 r7 = r2.subscriptionNag;
- Line 1170412: headerRight (line 1170013); onPress (line 1170021); toggleSectionCollapse (line 1170106); keyExtractor (line 1170390); renderSectionHeader (line 1170397) —                             r2 = {'title': null, 'icon': null, 'accentColor': null, 'paidOnly': null, 'ultimateOnly': null, 'subscription': null, 'navigation': null, 'collapsible': null, 'isCollapsed': null, 'onToggleCollapse': null, 'badgeText': null};
- Line 1170420: onPress (line 1170021); toggleSectionCollapse (line 1170106); keyExtractor (line 1170390); renderSectionHeader (line 1170397) —                             r10 = r10.subscription;
- Line 1170686: renderSectionHeader (line 1170397); onToggleCollapse (line 1170428); renderItem (line 1170473); renderSectionFooter (line 1170508); ListFooterComponent (line 1170521); onPress (line 1170568); onPress (line 1170594); onPress (line 1170620) —                                     r7 = r3.subscriptionNag;
- Line 1170926: onPress (line 1170568); onPress (line 1170594); onPress (line 1170620) —                                     r16 = r9.subscriptionNag;
- Line 1171234: validateUploadReminders (line 1171212) —                     r5 = r2.subscriptionNag;
- Line 1171287: validateUploadReminders (line 1171212); validateReminders (line 1171250) —                     r6 = r3.subscriptionNag;
- Line 1173188: get (line 1172975); get (line 1172985); get (line 1172995); get (line 1173005); get (line 1173015); ToggleSetting (line 1173051); onValueChange (line 1173113); SegmentedControlSetting (line 1173176) —                     r25 = r2.subscription;
- Line 1173215: get (line 1172975); get (line 1172985); get (line 1172995); get (line 1173005); get (line 1173015); ToggleSetting (line 1173051); onValueChange (line 1173113); SegmentedControlSetting (line 1173176) —                     r19 = {'accentColor': null, 'navigation': null, 'subscription': null, 'logReason': null};
- Line 1176174: OrderSensors (line 1175833); renderItem (line 1175908); keyExtractor (line 1175981); onDragEnd (line 1175987); OrderCameraLenses (line 1176009); renderItem (line 1176048); keyExtractor (line 1176143); onDragEnd (line 1176153) —                         r6 = r3.subscriptionNag;
- Line 1177577: onPress (line 1177202); onPress (line 1177217); GlobalSensorSettings (line 1177251); renderScrollComponent (line 1177371); keyExtractor (line 1177493); renderItem (line 1177500); renderSectionHeader (line 1177542) —                             r5 = {'accentColor': null, 'navigation': null, 'subscription': null, 'logReason': null};
- Line 1178007: ListFooterComponent (line 1177615); onPress (line 1177625); onPress (line 1177680); onPress (line 1177707); MqttSubscription (line 1177886); saveTopics (line 1177949); onValueChange (line 1177989) —                             r6 = r3.subscriptionNag;
- Line 1178701: onPress (line 1178305); onPress (line 1178329); onPress (line 1178344); onPress (line 1178433); UserIdCallout (line 1178481); MqttSettings (line 1178540); onValueChange (line 1178683) —                             r6 = r3.subscriptionNag;
- Line 1179170: onSubmit (line 1178800); onValueChange (line 1178846); onChange (line 1178924); onSubmit (line 1178971); onSubmit (line 1179027); onSubmit (line 1179050); onChange (line 1179092); onValueChange (line 1179152) —                             r8 = r4.subscriptionNag;
- Line 1179268: onChange (line 1178924); onSubmit (line 1178971); onSubmit (line 1179027); onSubmit (line 1179050); onChange (line 1179092); onValueChange (line 1179152); setValue (line 1179255) —                         r7 = r4.subscriptionNag;
- Line 1179415: onSubmit (line 1179027); onSubmit (line 1179050); onChange (line 1179092); onValueChange (line 1179152); setValue (line 1179255); NtpTime (line 1179319); setSelectedClock (line 1179395) —                             r7 = r2.subscriptionNag;
- Line 1179775: setSelectedClock (line 1179395); onSubmit (line 1179491); onTest (line 1179520); ?anon_0_onTest (line 1179526); ?anon_0_onTest (line 1179530); StreamSettings (line 1179674); setValue (line 1179729); setValue (line 1179762) —                     r7 = r4.subscriptionNag;
- Line 1180169: ManageStreams (line 1179818); refresh (line 1179903); StreamTips (line 1179948); HttpSettings (line 1180022); onValueChange (line 1180079); onSubmit (line 1180127) —                     r22 = {'accentColor': null, 'navigation': null, 'subscription': null, 'logReason': 'Upgrade from batch period'};
- Line 1180210: ManageStreams (line 1179818); refresh (line 1179903); StreamTips (line 1179948); HttpSettings (line 1180022); onValueChange (line 1180079); onSubmit (line 1180127); onChange (line 1180190) —                             r6 = r3.subscriptionNag;
- Line 1180330: StreamTips (line 1179948); HttpSettings (line 1180022); onValueChange (line 1180079); onSubmit (line 1180127); onChange (line 1180190); onSubmit (line 1180253); onValueChange (line 1180312) —                             r8 = r4.subscriptionNag;
- Line 1180429: onValueChange (line 1180079); onSubmit (line 1180127); onChange (line 1180190); onSubmit (line 1180253); onValueChange (line 1180312); setValue (line 1180416) —                         r7 = r4.subscriptionNag;
- Line 1182361: setDialog (line 1182208); onSubmit (line 1182221); onPress (line 1182352) —                             r5 = r5.freeTierLimits;
- Line 1183825: ?anon_0_onPress (line 1183428); ?anon_0_onPress (line 1183432); setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741) —                                     r9 = r8.subscriptionNag;
- Line 1183963: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741) —                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1183996: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741); setValue (line 1183978) —                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184044: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741); setValue (line 1183978); setValue (line 1184015) —                         r5 = r3.subscriptionNag;
- Line 1184072: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741); setValue (line 1183978); setValue (line 1184015) —                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1184196: setValue (line 1183978); setValue (line 1184015); setValue (line 1184090); setValue (line 1184141) —                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1184322: setValue (line 1183978); setValue (line 1184015); setValue (line 1184090); setValue (line 1184141); setValue (line 1184216); setValue (line 1184296) —                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184361: setValue (line 1183978); setValue (line 1184015); setValue (line 1184090); setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342) —                         r5 = r1.subscriptionNag;
- Line 1184422: setValue (line 1184090); setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342) —                     r25 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1184475: setValue (line 1184090); setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342); setValue (line 1184442) —                     r38 = {'title': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184517: setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488) —                         r5 = r3.subscriptionNag;
- Line 1184545: setValue (line 1184216); setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488) —                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184598: setValue (line 1184216); setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488); setValue (line 1184563) —                         r5 = r3.subscriptionNag;
- Line 1184626: setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488); setValue (line 1184563) —                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184673: setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644) —                         r5 = r3.subscriptionNag;
- Line 1184718: setValue (line 1184342); setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644) —                     r38 = {'disabled': null, 'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184794: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644); setValue (line 1184758) —                             r7 = r5.subscriptionNag;
- Line 1184874: setValue (line 1184488); setValue (line 1184563); setValue (line 1184644); setValue (line 1184758) —                     r52 = {'accentColor': null, 'navigation': null, 'subscription': null, 'logReason': 'Upgrade button from Lens Preference'};
- Line 1184915: setValue (line 1184563); setValue (line 1184644); setValue (line 1184758) —                     r44 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1184955: setValue (line 1184563); setValue (line 1184644); setValue (line 1184758); setValue (line 1184941) —                         r6 = r4.subscriptionNag;
- Line 1185079: setValue (line 1184758); setValue (line 1184941); setValue (line 1185020) —                     r2 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1185518: setValue (line 1185219); setValue (line 1185279); setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506) —                             r5 = r3.subscriptionNag;
- Line 1185627: setValue (line 1185279); setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615) —                             r5 = r3.subscriptionNag;
- Line 1185828: onPress (line 1185567); onPress (line 1185589); setValue (line 1185615); onPress (line 1185671); setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811) —                     r26 = {'title': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1185885: onPress (line 1185589); setValue (line 1185615); onPress (line 1185671); setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811); setValue (line 1185841) —                         r5 = r3.subscriptionNag;
- Line 1185914: onPress (line 1185589); setValue (line 1185615); onPress (line 1185671); setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811); setValue (line 1185841) —                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1185973: setValue (line 1185615); onPress (line 1185671); setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931) —                         r5 = r3.subscriptionNag;
- Line 1186136: onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121) —                             r6 = r3.subscriptionNag;
- Line 1186174: onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121) —                         r1 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1186252: setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227) —                     r23 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
- Line 1186295: setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227); setValue (line 1186272) —                         r5 = r3.subscriptionNag;
- Line 1186521: setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227); setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503) —                     r21 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': false};
- Line 1186687: setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603) —                                     r14 = r10.subscriptionNag;
- Line 1186907: setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875) —                     r6 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1186970: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926) —                     r5 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
- Line 1187086: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997) —                     r2 = r3.subscription;
- Line 1187128: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997) —                     r4 = r3.subscription;
- Line 1345440: ?anon_0_handleConnect (line 1345045); ?anon_0_handleConnect (line 1345054); onValueChange (line 1345420) —                             r6 = r3.subscriptionNag;
- Line 1372301: keyExtractor (line 1372284); renderSectionHeader (line 1372291) —                         r1 = {'title': null, 'icon': null, 'accentColor': null, 'ultimateOnly': null, 'subscription': null, 'navigation': null};
- Line 1372308: keyExtractor (line 1372284); renderSectionHeader (line 1372291) —                         r5 = r5.subscription;
- Line 1374210: skinTones (line 1373822); categoryLabel (line 1373831); get (line 1373933); get (line 1373943); get (line 1373953); get (line 1373963); RenderSection (line 1374060); onPress (line 1374174) —                                     r7 = r5.subscriptionNag;
- Line 1374412: RenderSection (line 1374060); onPress (line 1374174); onPress (line 1374327) —                                 r7 = r5.subscriptionNag;
- Line 1374436: RenderSection (line 1374060); onPress (line 1374174); onPress (line 1374327) —                         r1 = {'internalFileOptions': null, 'option': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'aggregateOptions': null, 'parquetOptions': null};
- Line 1374655: onPress (line 1374327); AggregationOptions (line 1374464); onPress (line 1374479); SectionHeader (line 1374604) —                 r7 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': 'Upgrade button for naming pattern'};
- Line 1375683: MaybeProgress (line 1375326); NamingPatternToken (line 1375384); get (line 1375493); get (line 1375565); getExportOptions (line 1375671) —                     r27 = r2.subscription;
- Line 1375752: NamingPatternToken (line 1375384); get (line 1375493); get (line 1375565); getExportOptions (line 1375671) —                     r22 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': null};
- Line 1443310: No nearby Original name marker found in the preceding 250 pseudo-source lines. —                             r58 = {'httpPush': null, 'stream': null, 'mqttPush': null, 'mqttSubscribe': null, 'subscription': null, 'customerId': null, 'rulesEnabled': null, 'numRules': null, 'numDecoders': null, 'startOnBoot': null, 'isInStudy': null, 'standardise': null, 'uncalibrated': null, 'sensorZoo': null, 'ignoringBatteryOptimizations': null};
- Line 1451187: keyExtractor (line 1450892); renderItem (line 1450898); setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171) —                                     r14 = r10.subscriptionNag;
- Line 1451221: keyExtractor (line 1450892); renderItem (line 1450898); setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171) —                                     r12 = r9.subscriptionNag;
- Line 1520390: isAsyncIterable (line 1520173); ensureAsyncIterable (line 1520185); StorageLocationScreen (line 1520217); setSelected (line 1520347) —                             r6 = r3.subscriptionNag;
- Line 1526825: onChange (line 1526443); hasEmptyRule (line 1526504); isValidState (line 1526522); getRuleKey (line 1526558); RulesEditorScreen (line 1526596) —                             r5 = r5.freeTierLimits;
- Line 1526830: onChange (line 1526443); hasEmptyRule (line 1526504); isValidState (line 1526522); getRuleKey (line 1526558); RulesEditorScreen (line 1526596) —                             r7 = r5.subscriptionNag;
- Line 1526843: onChange (line 1526443); hasEmptyRule (line 1526504); isValidState (line 1526522); getRuleKey (line 1526558); RulesEditorScreen (line 1526596) —                                 r1 = r1.freeTierLimits;

## 3. Interpretation rules

- A call to subscriptionNag is a UI prompt; its presence alone does not prove that the underlying feature is inaccessible.
- A proOnly prop/label is UI metadata unless the event handler or feature operation independently blocks execution.
- getSubscription and isPaidSubscriber must be read with their actual branch predicates. Null, free, an unknown tier string, and ultimate must not be conflated.
- A free-tier count limit is a real local gate only where it is compared against current state and the action is prevented, capped, or rolled back.
- Do not infer cloud/server enforcement from local UI code.
- No purchase/restore lifecycle is in scope for this audit.
