# Sensor Logger Android 1.72 — beforeRemove listener census

**Evidence:** checked-in 1.72 Hermes pseudo-source. Context windows are navigational reconstructions, not original JavaScript; they do not prove which native/stack action a physical back gesture emits.

Pseudo-source lines: 1552155
Lines containing beforeRemove: 18
Distinct source clusters: 18

## Listener/call-site inventory

### Cluster 1 — source line(s) 234830–234830

Nearest function marker: useKeyedChildListeners (source line 234820)

~~~text
  234812: case 0:
  234813:             r3 = a5;
  234814:             r6 = global;
  234815:             r7 = r6.Object;
  234816:             r5 = r7.defineProperty;
  234817:             r4 = '__esModule';
  234818:             r1 = {'value': true};
  234819:             r1 = r5.bind(r7)(r3, r4, r1);
  234820:             r1 = function() { // Original name: useKeyedChildListeners, environment: r2
  234821:                 r5 = _closure0_slot0;
  234822:                 r3 = r5.useRef;
  234823:                 r2 = global;
  234824:                 r7 = r2.Object;
  234825:                 r6 = r7.assign;
  234826:                 r4 = r2.Object;
  234827:                 r2 = r4.create;
  234828:                 r0 = null;
  234829:                 r4 = r2.bind(r4)(r0);
  234830:                 r2 = {'getState': null, 'beforeRemove': null};
  234831:                 r8 = {};
  234832:                 r2[0] = r8;
  234833:                 r8 = {};
  234834:                 r2[1] = r8;
  234835:                 r2 = r6.bind(r7)(r4, r2);
  234836:                 r2 = r3.bind(r5)(r2);
  234837:                 r3 = r2.current;
  234838:                 var _closure1_slot0 = r3;
  234839:                 r4 = r5.useCallback;
  234840:                 r2 = new Array(1);
  234841:                 r2[0] = r3;
  234842:                 r1 = function(a0, a1, a2) { // Environment: r1
  234843:                     r4 = a0;
  234844:                     var _closure2_slot0 = r4;
  234845:                     r3 = a1;
  234846:                     var _closure2_slot1 = r3;
  234847:                     r2 = a2;
  234848:                     var _closure2_slot2 = r2;
  234849:                     r1 = _closure1_slot0;
  234850:                     r1 = r1[r4];
  234851:                     r1[r3] = r2;
  234852:                     r0 = function() { // Environment: r0
  234853:                         _fun31674: for(var _fun31674_ip = 0; ; ) switch(_fun31674_ip) {
  234854: case 0:
  234855:                             r3 = _closure1_slot0;
  234856:                             r1 = _closure2_slot0;
  234857:                             r5 = r3[r1];
~~~

Nearby action/state/persistence lines:
- 234830: r2 = {'getState': null, 'beforeRemove': null};

### Cluster 2 — source line(s) 248530–248530

Nearest function marker: no nearby Original name marker

~~~text
  248512:                         r1[1] = r4;
  248513:                         r1 = r2.bind(r3)(r1);
  248514:                         r0 = undefined;
  248515:                         return r0;
  248516:                     };
  248517:                     r4 = r9.bind(r21)(r4, r5);
  248518:                     r4 = _closure0_slot16;
  248519:                     r4 = r4.useChildListeners;
  248520:                     r4 = r4.bind(r1)();
  248521:                     r19 = r4.listeners;
  248522:                     r10 = r4.addListener;
  248523:                     r4 = _closure0_slot24;
  248524:                     r4 = r4.useKeyedChildListeners;
  248525:                     r4 = r4.bind(r1)();
  248526:                     r18 = r4.keyedListeners;
  248527:                     r9 = r4.addKeyedListener;
  248528:                     r4 = _closure0_slot28;
  248529:                     r5 = r4.useOnAction;
  248530:                     r4 = {'router': null, 'getState': null, 'setState': null, 'key': null, 'actionListeners': null, 'beforeRemoveListeners': null, 'routerConfigOptions': null, 'emitter': null};
  248531:                     r4[0] = r8;
  248532:                     r4[1] = r13;
  248533:                     r4[2] = r12;
  248534:                     r26 = r22 == r11;
  248535:                     r14 = undefined;
  248536:                     if(r26) { _fun7051_ip = 2219; continue _fun7051 }
  248537: case 2214:
  248538:                     r14 = r22.key;
  248539: case 2219:
  248540:                     r4[3] = r14;
  248541:                     r14 = r19.action;
  248542:                     r4[4] = r14;
  248543:                     r14 = r18.beforeRemove;
  248544:                     r4[5] = r14;
  248545:                     r14 = {'routeNames': null, 'routeParamList': null, 'routeGetIdList': null};
  248546:                     r14[0] = r25;
  248547:                     r14[1] = r24;
  248548:                     r14[2] = r23;
  248549:                     r4[6] = r14;
  248550:                     r4[7] = r7;
  248551:                     r14 = r5.bind(r1)(r4);
  248552:                     r4 = _closure0_slot30;
  248553:                     r5 = r4.useOnRouteFocus;
  248554:                     r4 = {'router': null, 'key': null, 'getState': null, 'setState': null};
  248555:                     r4[0] = r8;
  248556:                     r23 = r22 == r11;
  248557:                     r11 = undefined;
~~~

Nearby action/state/persistence lines:
- 248530: r4 = {'router': null, 'getState': null, 'setState': null, 'key': null, 'actionListeners': null, 'beforeRemoveListeners': null, 'routerConfigOptions': null, 'emitter': null};
- 248543: r14 = r18.beforeRemove;
- 248554: r4 = {'router': null, 'key': null, 'getState': null, 'setState': null};

### Cluster 3 — source line(s) 248543–248543

Nearest function marker: no nearby Original name marker

~~~text
  248525:                     r4 = r4.bind(r1)();
  248526:                     r18 = r4.keyedListeners;
  248527:                     r9 = r4.addKeyedListener;
  248528:                     r4 = _closure0_slot28;
  248529:                     r5 = r4.useOnAction;
  248530:                     r4 = {'router': null, 'getState': null, 'setState': null, 'key': null, 'actionListeners': null, 'beforeRemoveListeners': null, 'routerConfigOptions': null, 'emitter': null};
  248531:                     r4[0] = r8;
  248532:                     r4[1] = r13;
  248533:                     r4[2] = r12;
  248534:                     r26 = r22 == r11;
  248535:                     r14 = undefined;
  248536:                     if(r26) { _fun7051_ip = 2219; continue _fun7051 }
  248537: case 2214:
  248538:                     r14 = r22.key;
  248539: case 2219:
  248540:                     r4[3] = r14;
  248541:                     r14 = r19.action;
  248542:                     r4[4] = r14;
  248543:                     r14 = r18.beforeRemove;
  248544:                     r4[5] = r14;
  248545:                     r14 = {'routeNames': null, 'routeParamList': null, 'routeGetIdList': null};
  248546:                     r14[0] = r25;
  248547:                     r14[1] = r24;
  248548:                     r14[2] = r23;
  248549:                     r4[6] = r14;
  248550:                     r4[7] = r7;
  248551:                     r14 = r5.bind(r1)(r4);
  248552:                     r4 = _closure0_slot30;
  248553:                     r5 = r4.useOnRouteFocus;
  248554:                     r4 = {'router': null, 'key': null, 'getState': null, 'setState': null};
  248555:                     r4[0] = r8;
  248556:                     r23 = r22 == r11;
  248557:                     r11 = undefined;
  248558:                     if(r23) { _fun7051_ip = 2308; continue _fun7051 }
  248559: case 2303:
  248560:                     r11 = r22.key;
  248561: case 2308:
  248562:                     r4[1] = r11;
  248563:                     r4[2] = r13;
  248564:                     r4[3] = r12;
  248565:                     r11 = r5.bind(r1)(r4);
  248566:                     r5 = r21.useContext;
  248567:                     r4 = _closure0_slot15;
  248568:                     r4 = r4.UnhandledActionContext;
  248569:                     r4 = r5.bind(r21)(r4);
  248570:                     var _closure1_slot41 = r4;
~~~

Nearby action/state/persistence lines:
- 248543: r14 = r18.beforeRemove;
- 248554: r4 = {'router': null, 'key': null, 'getState': null, 'setState': null};

### Cluster 4 — source line(s) 252581–252581

Nearest function marker: useOnAction (source line 252569)

~~~text
  252563:             r8 = global;
  252564:             r9 = r8.Object;
  252565:             r7 = r9.defineProperty;
  252566:             r6 = '__esModule';
  252567:             r4 = {'value': true};
  252568:             r4 = r7.bind(r9)(r5, r6, r4);
  252569:             r4 = function(a0) { // Original name: useOnAction, environment: r2
  252570:                 r4 = a0;
  252571:                 r11 = r4.router;
  252572:                 var _closure1_slot0 = r11;
  252573:                 r9 = r4.getState;
  252574:                 var _closure1_slot1 = r9;
  252575:                 r1 = r4.setState;
  252576:                 var _closure1_slot2 = r1;
  252577:                 r15 = r4.key;
  252578:                 var _closure1_slot3 = r15;
  252579:                 r18 = r4.actionListeners;
  252580:                 var _closure1_slot4 = r18;
  252581:                 r7 = r4.beforeRemoveListeners;
  252582:                 var _closure1_slot5 = r7;
  252583:                 r10 = r4.routerConfigOptions;
  252584:                 var _closure1_slot6 = r10;
  252585:                 r8 = r4.emitter;
  252586:                 var _closure1_slot7 = r8;
  252587:                 r0 = undefined;
  252588:                 var _closure1_slot8 = r0;
  252589:                 var _closure1_slot9 = r0;
  252590:                 var _closure1_slot10 = r0;
  252591:                 var _closure1_slot11 = r0;
  252592:                 var _closure1_slot12 = r0;
  252593:                 var _closure1_slot13 = r0;
  252594:                 var _closure1_slot14 = r0;
  252595:                 var _closure1_slot15 = r0;
  252596:                 r4 = _closure0_slot2;
  252597:                 r4 = r4.useNavigationBuilderContext;
  252598:                 r4 = r4.bind(r0)();
  252599:                 r14 = r4.onAction;
  252600:                 _closure1_slot8 = r14;
  252601:                 r12 = r4.onRouteFocus;
  252602:                 _closure1_slot9 = r12;
  252603:                 r6 = r4.addListener;
  252604:                 _closure1_slot10 = r6;
  252605:                 r13 = r4.onDispatchAction;
  252606:                 _closure1_slot11 = r13;
  252607:                 r17 = r4.flushUpdates;
  252608:                 _closure1_slot12 = r17;
~~~

Nearby action/state/persistence lines:
- 252575: r1 = r4.setState;
- 252581: r7 = r4.beforeRemoveListeners;

### Cluster 5 — source line(s) 252811–252811

Nearest function marker: useOnAction (source line 252569)

~~~text
  252793:                         return r9;
  252794: case 488:
  252795:                         r7 = _closure1_slot11;
  252796:                         r5 = true;
  252797:                         r7 = r7.bind(r4)(r8, r5);
  252798:                         return r5;
  252799: case 502:
  252800:                         r5 = false;
  252801:                         return r5;
  252802: case 506:
  252803:                         r5 = false;
  252804:                         return r5;
  252805:                     }
  252806:                 };
  252807:                 r1 = r10.bind(r5)(r1, r4);
  252808:                 _closure1_slot15 = r1;
  252809:                 r3 = _closure0_slot3;
  252810:                 r4 = r3.useOnPreventRemove;
  252811:                 r3 = {'getState': null, 'emitter': null, 'beforeRemoveListeners': null};
  252812:                 r3[0] = r9;
  252813:                 r3[1] = r8;
  252814:                 r3[2] = r7;
  252815:                 r3 = r4.bind(r0)(r3);
  252816:                 r4 = r5.useEffect;
  252817:                 r3 = new Array(2);
  252818:                 r3[0] = r6;
  252819:                 r3[1] = r1;
  252820:                 r2 = function() { // Environment: r2
  252821:                     _fun24110: for(var _fun24110_ip = 0; ; ) switch(_fun24110_ip) {
  252822: case 0:
  252823:                         r5 = _closure1_slot10;
  252824:                         r0 = null;
  252825:                         r1 = r5 == r0;
  252826:                         r0 = undefined;
  252827:                         r2 = undefined;
  252828:                         if(r1) { _fun24110_ip = 34; continue _fun24110 }
  252829: case 20:
  252830:                         r4 = _closure1_slot15;
  252831:                         r3 = 'action';
  252832:                         r2 = r5.bind(r0)(r3, r4);
  252833: case 34:
  252834:                         return r2;
  252835:                     }
  252836:                 };
  252837:                 r2 = r4.bind(r5)(r2, r3);
  252838:                 return r1;
~~~

Nearby action/state/persistence lines:
- 252811: r3 = {'getState': null, 'emitter': null, 'beforeRemoveListeners': null};

### Cluster 6 — source line(s) 252949–252949

Nearest function marker: useOnPreventRemove (source line 252941)

~~~text
  252931:             r9 = r1.Object;
  252932:             r8 = r9.defineProperty;
  252933:             r7 = {'enumerable': true, 'get': null};
  252934:             r5 = function() { // Original name: get, environment: r2
  252935:                 r0 = _closure0_slot4;
  252936:                 return r0;
  252937:             };
  252938:             r7[1] = r5;
  252939:             r5 = 'shouldPreventRemove';
  252940:             r5 = r8.bind(r9)(r6, r5, r7);
  252941:             r5 = function(a0) { // Original name: useOnPreventRemove, environment: r2
  252942:                 _fun7072: for(var _fun7072_ip = 0; ; ) switch(_fun7072_ip) {
  252943: case 0:
  252944:                     r4 = a0;
  252945:                     r7 = r4.getState;
  252946:                     var _closure1_slot0 = r7;
  252947:                     r8 = r4.emitter;
  252948:                     var _closure1_slot1 = r8;
  252949:                     r9 = r4.beforeRemoveListeners;
  252950:                     var _closure1_slot2 = r9;
  252951:                     r1 = undefined;
  252952:                     var _closure1_slot3 = r1;
  252953:                     var _closure1_slot4 = r1;
  252954:                     r4 = _closure0_slot1;
  252955:                     r4 = r4.useNavigationBuilderContext;
  252956:                     r4 = r4.bind(r1)();
  252957:                     r10 = r4.addKeyedListener;
  252958:                     _closure1_slot3 = r10;
  252959:                     r5 = _closure0_slot0;
  252960:                     r4 = r5.useContext;
  252961:                     r3 = _closure0_slot2;
  252962:                     r3 = r3.NavigationRouteContext;
  252963:                     r3 = r4.bind(r5)(r3);
  252964:                     r0 = null;
  252965:                     r0 = r3 == r0;
  252966:                     r6 = undefined;
  252967:                     if(r0) { _fun7072_ip = 114; continue _fun7072 }
  252968: case 109:
  252969:                     r6 = r3.key;
  252970: case 114:
  252971:                     _closure1_slot4 = r6;
  252972:                     r4 = r5.useEffect;
  252973:                     r3 = new Array(5);
  252974:                     r3[0] = r10;
  252975:                     r3[1] = r9;
  252976:                     r3[2] = r8;
~~~

Nearby action/state/persistence lines:
- 252949: r9 = r4.beforeRemoveListeners;
- 252994: r4 = 'beforeRemove';

### Cluster 7 — source line(s) 252994–252994

Nearest function marker: useOnPreventRemove (source line 252941)

~~~text
  252976:                     r3[2] = r8;
  252977:                     r3[3] = r7;
  252978:                     r3[4] = r6;
  252979:                     r2 = function() { // Environment: r2
  252980:                         _fun24112: for(var _fun24112_ip = 0; ; ) switch(_fun24112_ip) {
  252981: case 0:
  252982:                             r6 = _closure1_slot4;
  252983:                             r1 = undefined;
  252984:                             if(r6) { _fun24112_ip = 14; continue _fun24112 }
  252985: case 12:
  252986:                             return r1;
  252987: case 14:
  252988:                             r5 = _closure1_slot3;
  252989:                             r0 = null;
  252990:                             r0 = r5 == r0;
  252991:                             r2 = undefined;
  252992:                             if(r0) { _fun24112_ip = 45; continue _fun24112 }
  252993: case 29:
  252994:                             r4 = 'beforeRemove';
  252995:                             r3 = function(a0, a1) { // Environment: r3
  252996:                                 _fun31785: for(var _fun31785_ip = 0; ; ) switch(_fun31785_ip) {
  252997: case 0:
  252998:                                     r3 = a1;
  252999:                                     r4 = _closure1_slot0;
  253000:                                     r0 = undefined;
  253001:                                     r4 = r4.bind(r0)();
  253002:                                     r8 = _closure0_slot4;
  253003:                                     r7 = _closure1_slot1;
  253004:                                     r6 = _closure1_slot2;
  253005:                                     r5 = r4.routes;
  253006:                                     r1 = null;
  253007:                                     r2 = r3 == r1;
  253008:                                     r4 = undefined;
  253009:                                     if(r2) { _fun31785_ip = 52; continue _fun31785 }
  253010: case 47:
  253011:                                     r4 = r3.routes;
  253012: case 52:
  253013:                                     if(!(r4 == r1)) { _fun31785_ip = 60; continue _fun31785 }
  253014: case 56:
  253015:                                     r4 = new Array(0);
  253016: case 60:
  253017:                                     r9 = a0;
  253018:                                     r14 = undefined;
  253019:                                     r13 = r7;
  253020:                                     r12 = r6;
  253021:                                     r11 = r5;
~~~

Nearby action/state/persistence lines:
- 252994: r4 = 'beforeRemove';

### Cluster 8 — source line(s) 253245–253245

Nearest function marker: shouldPreventRemove (source line 253109)

~~~text
  253227:                     if(r11) { _fun7074_ip = 371; continue _fun7074 }
  253228: case 248:
  253229:                     r11 = r10;
  253230:                     r11 = r11.key;
  253231:                     r12 = r7[r11];
  253232:                     r13 = r12 == r0;
  253233:                     r11 = undefined;
  253234:                     if(r13) { _fun7074_ip = 275; continue _fun7074 }
  253235: case 269:
  253236:                     r11 = r12.bind(r7)(r3, r6);
  253237: case 275:
  253238:                     if(r11) { _fun7074_ip = 361; continue _fun7074 }
  253239: case 278:
  253240:                     r12 = r4.add;
  253241:                     r13 = r10;
  253242:                     r11 = r13.key;
  253243:                     r11 = r12.bind(r4)(r11);
  253244:                     r12 = r8.emit;
  253245:                     r11 = {'type': 'beforeRemove', 'target': null, 'data': null, 'canPreventDefault': true};
  253246:                     r13 = r13.key;
  253247:                     r11[1] = r13;
  253248:                     r13 = {'action': null};
  253249:                     r13[0] = r3;
  253250:                     r11[2] = r13;
  253251:                     r11 = r12.bind(r8)(r11);
  253252:                     r11 = r11.defaultPrevented;
  253253:                     if(!r11) { _fun7074_ip = 474; continue _fun7074 }
  253254: case 351: // try_end0
  253255:                     r11 = r1;
  253256:                     r11.return();
  253257:                     r11 = true;
  253258:                     return r11;
  253259: case 361:
  253260:                     r11 = r1;
  253261:                     r11.return();
  253262:                     r11 = true;
  253263:                     return r11;
  253264: case 371: // try_start_1
  253265:                     r13 = r5.get;
  253266:                     r11 = r10;
  253267:                     r12 = r11.key;
  253268:                     r9 = r13.bind(r5)(r12);
  253269:                     r11 = r11.state;
  253270:                     if(!(r11 != r0)) { _fun7074_ip = 474; continue _fun7074 }
  253271: case 398:
  253272:                     r11 = r10;
~~~

Nearby action/state/persistence lines:
- 253245: r11 = {'type': 'beforeRemove', 'target': null, 'data': null, 'canPreventDefault': true};

### Cluster 9 — source line(s) 254143–254143

Nearest function marker: usePreventRemove (source line 254033)

~~~text
  254125:                 };
  254126:                 r5 = r3.bind(r0)(r2);
  254127:                 var _closure1_slot7 = r5;
  254128:                 r3 = r4.useEffect;
  254129:                 r2 = new Array(2);
  254130:                 r2[0] = r6;
  254131:                 r2[1] = r5;
  254132:                 r1 = function() { // Environment: r1
  254133:                     _fun24129: for(var _fun24129_ip = 0; ; ) switch(_fun24129_ip) {
  254134: case 0:
  254135:                         r5 = _closure1_slot3;
  254136:                         r0 = null;
  254137:                         r0 = r5 == r0;
  254138:                         r1 = undefined;
  254139:                         if(r0) { _fun24129_ip = 37; continue _fun24129 }
  254140: case 18:
  254141:                         r4 = r5.addListener;
  254142:                         r3 = _closure1_slot7;
  254143:                         r2 = 'beforeRemove';
  254144:                         r1 = r4.bind(r5)(r2, r3);
  254145: case 37:
  254146:                         return r1;
  254147:                     }
  254148:                 };
  254149:                 r1 = r3.bind(r4)(r1, r2);
  254150:                 return r0;
  254151:             };
  254152:             r5['usePreventRemove'] = r4;
  254153:             r4 = r1[r0];
  254154:             r0 = undefined;
  254155:             r6 = r3.bind(r0)(r4);
  254156:             var _closure0_slot0 = r6;
  254157:             var _closure0_slot1 = r0;
  254158:             if(!r6) { _fun716_ip = 89; continue _fun716 }
  254159: case 78:
  254160:             r5 = r6.__esModule;
  254161:             r4 = r6;
  254162:             if(r5) { _fun716_ip = 138; continue _fun716 }
  254163: case 89:
  254164:             r5 = {};
  254165:             _closure0_slot1 = r5;
  254166:             if(!r6) { _fun716_ip = 129; continue _fun716 }
  254167: case 98:
  254168:             r9 = r8.Object;
  254169:             r8 = r9.keys;
  254170:             r9 = r8.bind(r9)(r6);
~~~

Nearby action/state/persistence lines:
- 254143: r2 = 'beforeRemove';

### Cluster 10 — source line(s) 283013–283013

Nearest function marker: useDismissedRouteError (source line 282937)

~~~text
  282995:                     r8 = r5;
  282996: case 140:
  282997:                     var _closure1_slot1 = r8;
  282998:                     r6 = r7.useEffect;
  282999:                     r5 = new Array(1);
  283000:                     r5[0] = r8;
  283001:                     r3 = function() { // Environment: r3
  283002:                         _fun24319: for(var _fun24319_ip = 0; ; ) switch(_fun24319_ip) {
  283003: case 0:
  283004:                             r5 = _closure1_slot1;
  283005:                             if(!r5) { _fun24319_ip = 69; continue _fun24319 }
  283006: case 10:
  283007:                             r1 = global;
  283008:                             r2 = r1.HermesInternal;
  283009:                             r4 = r2.concat;
  283010:                             r3 = "' was removed natively but didn't get removed from JS state. ";
  283011:                             r2 = "The screen '";
  283012:                             r3 = r4.bind(r2)(r5, r3);
  283013:                             r2 = "This can happen if the action was prevented in a 'beforeRemove' listener, which is not fully supported in native-stack.\n\n";
  283014:                             r4 = r3 + r2;
  283015:                             r3 = r1.console;
  283016:                             r2 = r3.error;
  283017:                             r1 = "Consider using a 'usePreventRemove' hook with 'headerBackButtonMenuEnabled: false' to prevent users from natively going back multiple screens.";
  283018:                             r1 = r4 + r1;
  283019:                             r1 = r2.bind(r3)(r1);
  283020: case 69:
  283021:                             r0 = undefined;
  283022:                             return r0;
  283023:                         }
  283024:                     };
  283025:                     r3 = r6.bind(r7)(r3, r5);
  283026:                     r3 = {'setNextDismissedKey': null};
  283027:                     r3[0] = r4;
  283028:                     return r3;
  283029:                 }
  283030:             };
  283031:             r3['useDismissedRouteError'] = r1;
  283032:             r1 = a6;
  283033:             r3 = r1[r0];
  283034:             r0 = undefined;
  283035:             r1 = a1;
  283036:             r4 = r1.bind(r0)(r3);
  283037:             var _closure0_slot0 = r4;
  283038:             var _closure0_slot1 = r0;
  283039:             if(!r4) { _fun860_ip = 89; continue _fun860 }
  283040: case 78:
~~~

Nearby action/state/persistence lines:
- 283013: r2 = "This can happen if the action was prevented in a 'beforeRemove' listener, which is not fully supported in native-stack.\n\n";
- 283026: r3 = {'setNextDismissedKey': null};

### Cluster 11 — source line(s) 1054672–1054672

Nearest function marker: onPress (source line 1054612)

~~~text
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
~~~

Nearby action/state/persistence lines:
- 1054672: r1 = 'beforeRemove';
- 1054680: r2 = 'RESET';
- 1054684: r3 = r3.setTimeout;

### Cluster 12 — source line(s) 1057113–1057113

Nearest function marker: onPress (source line 1057053)

~~~text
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
~~~

Nearby action/state/persistence lines:
- 1057113: r1 = 'beforeRemove';
- 1057121: r2 = 'RESET';
- 1057125: r3 = r3.setTimeout;
- 1057191: r2 = {'optionKey': null, 'accentColor': null, 'internalState': null, 'setInternalState': null};

### Cluster 13 — source line(s) 1374862–1374862

Nearest function marker: ExportScreen (source line 1374671)

~~~text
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
~~~

Nearby action/state/persistence lines:
- 1374862: r1 = 'beforeRemove';
- 1374870: r2 = 'RESET';
- 1374874: r3 = r3.setTimeout;
- 1374882: r5 = r2.setFileFormat;
- 1374888: r2 = r2.setFileName;
- 1374913: r2 = r3.setOptions;

### Cluster 14 — source line(s) 1377569–1377569

Nearest function marker: StudyMetadataView (source line 1377429)

~~~text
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
~~~

Nearby action/state/persistence lines:
- 1377569: r1 = 'beforeRemove';
- 1377577: r1 = 'RESET';
- 1377657: r1 = {'item': null, 'accentColor': null, 'counter': null, 'setMetadata': null, 'metadata': null, 'isEditable': null, 'askedType': null, 'setScrollEnabled': null};

### Cluster 15 — source line(s) 1473600–1473600

Nearest function marker: onPress (source line 1473540)

~~~text
 1473582:                     r64 = undefined;
 1473583:                     r63 = r17;
 1473584:                     r62 = r11;
 1473585:                     r15 = r65[r18](r64, r63, r62, r61, r60);
 1473586:                     r16 = r14.default;
 1473587:                     r15 = r16.useEffect;
 1473588:                     r14 = new Array(8);
 1473589:                     r14[0] = r17;
 1473590:                     r14[1] = r32;
 1473591:                     r14[2] = r35;
 1473592:                     r14[3] = r36;
 1473593:                     r14[4] = r13;
 1473594:                     r14[5] = r23;
 1473595:                     r14[6] = r30;
 1473596:                     r14[7] = r11;
 1473597:                     r13 = function() { // Environment: r25
 1473598:                         r3 = _closure1_slot0;
 1473599:                         r2 = r3.addListener;
 1473600:                         r1 = 'beforeRemove';
 1473601:                         r0 = function(a0) { // Environment: r0
 1473602:                             _fun36028: for(var _fun36028_ip = 0; ; ) switch(_fun36028_ip) {
 1473603: case 0:
 1473604:                                 r1 = a0;
 1473605:                                 r1 = r1.data;
 1473606:                                 r1 = r1.action;
 1473607:                                 r2 = r1.type;
 1473608:                                 r1 = 'RESET';
 1473609:                                 if(!(r2 !== r1)) { _fun36028_ip = 125; continue _fun36028 }
 1473610: case 27:
 1473611:                                 r0 = _closure1_slot20;
 1473612:                                 if(r0) { _fun36028_ip = 121; continue _fun36028 }
 1473613: case 37:
 1473614:                                 r2 = _closure1_slot13;
 1473615:                                 r1 = 'polygon';
 1473616:                                 if(!(r2 !== r1)) { _fun36028_ip = 92; continue _fun36028 }
 1473617: case 49:
 1473618:                                 r2 = _closure1_slot18;
 1473619:                                 r1 = {'longitude': null, 'latitude': null, 'radius': null};
 1473620:                                 r4 = _closure1_slot6;
 1473621:                                 r1[0] = r4;
 1473622:                                 r4 = _closure1_slot8;
 1473623:                                 r1[1] = r4;
 1473624:                                 r4 = _closure1_slot10;
 1473625:                                 r1[2] = r4;
 1473626:                                 r0 = undefined;
 1473627:                                 r1 = r2.bind(r0)(r1);
~~~

Nearby action/state/persistence lines:
- 1473600: r1 = 'beforeRemove';
- 1473608: r1 = 'RESET';
- 1473664: r16 = {'title': 'Search Location', 'message': 'Enter coordinates or an address', 'isVisible': null, 'setDialog': null, 'onSubmit': null, 'primaryColor': null};

### Cluster 16 — source line(s) 1526918–1526918

Nearest function marker: RulesEditorScreen (source line 1526596)

~~~text
 1526900:                     r38 = r10.bind(r11)(r8, r9);
 1526901:                     r20 = _closure0_slot10;
 1526902:                     r10 = r20.usePreventBackIfChanges;
 1526903:                     r36 = 'Some rules are incomplete, either discard your changes or continue editing.';
 1526904:                     r37 = 'Invalid Rule';
 1526905:                     r40 = undefined;
 1526906:                     r39 = r14;
 1526907:                     r8 = r41[r10](r40, r39, r38, r37, r36);
 1526908:                     r9 = r7.default;
 1526909:                     r8 = r9.useEffect;
 1526910:                     r7 = new Array(4);
 1526911:                     r7[0] = r14;
 1526912:                     r7[1] = r28;
 1526913:                     r7[2] = r21;
 1526914:                     r7[3] = r6;
 1526915:                     r6 = function() { // Environment: r27
 1526916:                         r3 = _closure1_slot0;
 1526917:                         r2 = r3.addListener;
 1526918:                         r1 = 'beforeRemove';
 1526919:                         r0 = function(a0) { // Environment: r0
 1526920:                             _fun36192: for(var _fun36192_ip = 0; ; ) switch(_fun36192_ip) {
 1526921: case 0:
 1526922:                                 r1 = a0;
 1526923:                                 r1 = r1.data;
 1526924:                                 r1 = r1.action;
 1526925:                                 r2 = r1.type;
 1526926:                                 r1 = 'RESET';
 1526927:                                 if(!(r2 !== r1)) { _fun36192_ip = 170; continue _fun36192 }
 1526928: case 30:
 1526929:                                 r4 = _closure1_slot4;
 1526930:                                 r0 = null;
 1526931:                                 r0 = r4 == r0;
 1526932:                                 r3 = false;
 1526933:                                 if(r0) { _fun36192_ip = 130; continue _fun36192 }
 1526934: case 51:
 1526935:                                 r5 = global;
 1526936:                                 r7 = r5.Array;
 1526937:                                 r6 = r7.isArray;
 1526938:                                 r6 = r6.bind(r7)(r4);
 1526939:                                 if(r6) { _fun36192_ip = 115; continue _fun36192 }
 1526940: case 72:
 1526941:                                 r3 = true;
 1526942:                                 if(!((typeof r4 === 'function' || r4 === null))) { _fun36192_ip = 130; continue _fun36192 }
 1526943: case 82:
 1526944:                                 r6 = r5.Object;
 1526945:                                 r5 = r6.values;
~~~

Nearby action/state/persistence lines:
- 1526918: r1 = 'beforeRemove';
- 1526926: r1 = 'RESET';
- 1526967: r5 = r2.setRules;
- 1526972: r2 = r2.setRulesEnabled;

### Cluster 17 — source line(s) 1529193–1529193

Nearest function marker: RuleTriggerScreen (source line 1529106)

~~~text
 1529175:                     if(r3) { _fun22634_ip = 229; continue _fun22634 }
 1529176: case 223:
 1529177:                     r12 = r7;
 1529178:                     r2 = r3;
 1529179: case 229:
 1529180:                     if(r2) { _fun22634_ip = 235; continue _fun22634 }
 1529181: case 232:
 1529182:                     r6.return();
 1529183: case 235:
 1529184:                     r7 = r5.default;
 1529185:                     r6 = r7.useEffect;
 1529186:                     r5 = new Array(3);
 1529187:                     r5[0] = r9;
 1529188:                     r5[1] = r13;
 1529189:                     r5[2] = r8;
 1529190:                     r4 = function() { // Environment: r4
 1529191:                         r3 = _closure1_slot0;
 1529192:                         r2 = r3.addListener;
 1529193:                         r1 = 'beforeRemove';
 1529194:                         r0 = function(a0) { // Environment: r0
 1529195:                             _fun36203: for(var _fun36203_ip = 0; ; ) switch(_fun36203_ip) {
 1529196: case 0:
 1529197:                                 r2 = a0;
 1529198:                                 r2 = r2.data;
 1529199:                                 r2 = r2.action;
 1529200:                                 r3 = r2.type;
 1529201:                                 r2 = 'RESET';
 1529202:                                 if(!(r3 !== r2)) { _fun36203_ip = 55; continue _fun36203 }
 1529203: case 27:
 1529204:                                 r2 = _closure1_slot1;
 1529205:                                 r4 = _closure1_slot2;
 1529206:                                 r0 = undefined;
 1529207:                                 r3 = 'On Change';
 1529208:                                 r1 = r4 === r3;
 1529209:                                 r2 = r2.bind(r0)(r1);
 1529210:                                 return r0;
 1529211: case 55:
 1529212:                                 r0 = undefined;
 1529213:                                 return r0;
 1529214:                             }
 1529215:                         };
 1529216:                         r0 = r2.bind(r3)(r1, r0);
 1529217:                         return r0;
 1529218:                     };
 1529219:                     r4 = r6.bind(r7)(r4, r5);
 1529220:                     r8 = _closure0_slot6;
~~~

Nearby action/state/persistence lines:
- 1529193: r1 = 'beforeRemove';
- 1529201: r2 = 'RESET';
- 1529253: r8 = {'options': null, 'selected': null, 'setSelected': null, 'accentColor': null};

### Cluster 18 — source line(s) 1539831–1539831

Nearest function marker: InfoEditorScreen (source line 1539675)

~~~text
 1539813:                     r12 = r12.bind(r2)();
 1539814:                     if(!(r8 == r5)) { _fun22676_ip = 405; continue _fun22676 }
 1539815: case 401:
 1539816:                     r8 = '';
 1539817: case 405:
 1539818:                     r5 = r18 !== r8;
 1539819:                     _closure1_slot10 = r5;
 1539820:                     r16 = r9.useEffect;
 1539821:                     r8 = new Array(6);
 1539822:                     r8[0] = r6;
 1539823:                     r8[1] = r5;
 1539824:                     r8[2] = r14;
 1539825:                     r8[3] = r15;
 1539826:                     r8[4] = r18;
 1539827:                     r8[5] = r7;
 1539828:                     r7 = function() { // Environment: r11
 1539829:                         r3 = _closure1_slot0;
 1539830:                         r2 = r3.addListener;
 1539831:                         r1 = 'beforeRemove';
 1539832:                         r0 = function(a0) { // Environment: r0
 1539833:                             _fun36250: for(var _fun36250_ip = 0; ; ) switch(_fun36250_ip) {
 1539834: case 0:
 1539835:                                 r2 = a0;
 1539836:                                 var _closure2_slot0 = r2;
 1539837:                                 r4 = _closure1_slot6;
 1539838:                                 if(r4) { _fun36250_ip = 193; continue _fun36250 }
 1539839: case 23:
 1539840:                                 r4 = _closure1_slot9;
 1539841:                                 r4 = r4.current;
 1539842:                                 if(r4) { _fun36250_ip = 189; continue _fun36250 }
 1539843: case 38:
 1539844:                                 r0 = _closure1_slot10;
 1539845:                                 if(r0) { _fun36250_ip = 49; continue _fun36250 }
 1539846: case 45:
 1539847:                                 r0 = undefined;
 1539848:                                 return r0;
 1539849: case 49:
 1539850:                                 r4 = _closure1_slot3;
 1539851:                                 if(r4) { _fun36250_ip = 79; continue _fun36250 }
 1539852: case 56:
 1539853:                                 r5 = _closure1_slot1;
 1539854:                                 r4 = _closure1_slot4;
 1539855:                                 r0 = undefined;
 1539856:                                 r1 = function() {
 1539857:                                     r0 = undefined;
 1539858:                                     return r0;
~~~

Nearby action/state/persistence lines:
- 1539831: r1 = 'beforeRemove';
- 1539863: r1 = r2.preventDefault;
- 1539914: r1 = r2.preventDefault;

## Full app-screen beforeRemove handler windows

App-level beforeRemove call sites: 8

### App handler — source line 1054672

Nearest function marker: onPress (source line 1054612)

~~~text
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
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1054490: AggregationSettingsScreen

### App handler — source line 1057113

Nearest function marker: onPress (source line 1057053)

~~~text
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
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1056940: ParquetSettingsScreen

### App handler — source line 1374862

Nearest function marker: ExportScreen (source line 1374671)

~~~text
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
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1374671: ExportScreen

### App handler — source line 1377569

Nearest function marker: StudyMetadataView (source line 1377429)

~~~text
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
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1377429: StudyMetadataView

### App handler — source line 1473600

Nearest function marker: onPress (source line 1473540)

~~~text
 1473582:                     r64 = undefined;
 1473583:                     r63 = r17;
 1473584:                     r62 = r11;
 1473585:                     r15 = r65[r18](r64, r63, r62, r61, r60);
 1473586:                     r16 = r14.default;
 1473587:                     r15 = r16.useEffect;
 1473588:                     r14 = new Array(8);
 1473589:                     r14[0] = r17;
 1473590:                     r14[1] = r32;
 1473591:                     r14[2] = r35;
 1473592:                     r14[3] = r36;
 1473593:                     r14[4] = r13;
 1473594:                     r14[5] = r23;
 1473595:                     r14[6] = r30;
 1473596:                     r14[7] = r11;
 1473597:                     r13 = function() { // Environment: r25
 1473598:                         r3 = _closure1_slot0;
 1473599:                         r2 = r3.addListener;
 1473600:                         r1 = 'beforeRemove';
 1473601:                         r0 = function(a0) { // Environment: r0
 1473602:                             _fun36028: for(var _fun36028_ip = 0; ; ) switch(_fun36028_ip) {
 1473603: case 0:
 1473604:                                 r1 = a0;
 1473605:                                 r1 = r1.data;
 1473606:                                 r1 = r1.action;
 1473607:                                 r2 = r1.type;
 1473608:                                 r1 = 'RESET';
 1473609:                                 if(!(r2 !== r1)) { _fun36028_ip = 125; continue _fun36028 }
 1473610: case 27:
 1473611:                                 r0 = _closure1_slot20;
 1473612:                                 if(r0) { _fun36028_ip = 121; continue _fun36028 }
 1473613: case 37:
 1473614:                                 r2 = _closure1_slot13;
 1473615:                                 r1 = 'polygon';
 1473616:                                 if(!(r2 !== r1)) { _fun36028_ip = 92; continue _fun36028 }
 1473617: case 49:
 1473618:                                 r2 = _closure1_slot18;
 1473619:                                 r1 = {'longitude': null, 'latitude': null, 'radius': null};
 1473620:                                 r4 = _closure1_slot6;
 1473621:                                 r1[0] = r4;
 1473622:                                 r4 = _closure1_slot8;
 1473623:                                 r1[1] = r4;
 1473624:                                 r4 = _closure1_slot10;
 1473625:                                 r1[2] = r4;
 1473626:                                 r0 = undefined;
 1473627:                                 r1 = r2.bind(r0)(r1);
 1473628:                                 _fun36028_ip = 117; continue _fun36028;
 1473629: case 92:
 1473630:                                 r2 = _closure1_slot18;
 1473631:                                 r1 = {'polygon': null};
 1473632:                                 r3 = _closure1_slot15;
 1473633:                                 r1[0] = r3;
 1473634:                                 r0 = undefined;
 1473635:                                 r1 = r2.bind(r0)(r1);
 1473636: case 117:
 1473637:                                 r0 = undefined;
 1473638:                                 return r0;
 1473639: case 121:
 1473640:                                 r0 = undefined;
 1473641:                                 return r0;
 1473642: case 125:
 1473643:                                 r0 = undefined;
 1473644:                                 return r0;
 1473645:                             }
 1473646:                         };
 1473647:                         r0 = r2.bind(r3)(r1, r0);
 1473648:                         return r0;
 1473649:                     };
 1473650:                     r13 = r15.bind(r16)(r13, r14);
 1473651:                     r13 = function(a0, a1) { // Original name: handleVertexDrag, environment: r25
 1473652:                     };
 1473653:                     _closure1_slot21 = r13;
 1473654:                     r28 = _closure0_slot14;
 1473655:                     r15 = r28.jsxs;
 1473656:                     r17 = _closure0_slot1;
 1473657:                     r14 = r17.View;
 1473658:                     r13 = {'style': null, 'children': null};
 1473659:                     r16 = {'flex': 1, 'alignItems': 'center', 'backgroundColor': 'white'};
 1473660:                     r13[0] = r16;
 1473661:                     r19 = r28.jsx;
 1473662:                     r16 = _closure0_slot12;
 1473663:                     r18 = r16.Prompt;
 1473664:                     r16 = {'title': 'Search Location', 'message': 'Enter coordinates or an address', 'isVisible': null, 'setDialog': null, 'onSubmit': null, 'primaryColor': null};
 1473665:                     r16[2] = r34;
 1473666:                     r16[3] = r22;
 1473667:                     r22 = function(a0) { // Original name: onSubmit, environment: r25
 1473668:                         r2 = _closure1_slot19;
 1473669:                         r0 = undefined;
 1473670:                         r1 = a0;
 1473671:                         r1 = r2.bind(r0)(r1);
 1473672:                         return r1;
 1473673:                     };
 1473674:                     r16[4] = r22;
 1473675:                     r16[5] = r31;
 1473676:                     r18 = r19.bind(r8)(r18, r16);
 1473677:                     r16 = new Array(4);
 1473678:                     r16[0] = r18;
 1473679:                     r34 = r28.jsxs;
 1473680:                     r19 = r17.View;
 1473681:                     r18 = {'style': null, 'children': null};
 1473682:                     r22 = {};
 1473683:                     r63 = r22;
 1473684:                     r62 = r33;
 1473685:                     r33 = copyDataProperties(r64, r63);
 1473686:                     r43 = 'center';
 1473687:                     r22['alignItems'] = r43;
 1473688:                     r18[0] = r22;
 1473689:                     r39 = r28.jsx;
 1473690:                     r38 = r17.Text;
 1473691:                     r33 = {'style': null, 'children': null};
 1473692:                     r22 = {};
 1473693:                     r54 = _closure0_slot19;
 1473694:                     r62 = r54.title;
 1473695:                     r63 = r22;
 1473696:                     r40 = copyDataProperties(r64, r63);
 1473697:                     r22['color'] = r31;
 1473698:                     r22['marginTop'] = r2;
 1473699:                     r33[0] = r22;
 1473700:                     r1 = 0;
 1473701:                     r11 = r32 >= r1;
 1473702:                     r48 = 'S';
 1473703:                     if(!r11) { _fun21813_ip = 1367; continue _fun21813 }
 1473704: case 1363:
 1473705:                     r48 = 'N';
 1473706: case 1367:
 1473707:                     r11 = r35 >= r1;
 1473708:                     r47 = 'W';
 1473709:                     if(!r11) { _fun21813_ip = 1382; continue _fun21813 }
 1473710: case 1378:
 1473711:                     r47 = 'E';
 1473712: case 1382:
 1473713:                     r22 = global;
 1473714:                     r42 = r22.Math;
 1473715:                     r40 = r42.abs;
 1473716:                     r42 = r40.bind(r42)(r32);
 1473717:                     r40 = r42.toFixed;
 1473718:                     r4 = 4;
 1473719:                     r46 = r40.bind(r42)(r4);
 1473720:                     r42 = r22.Math;
 1473721:                     r40 = r42.abs;
 1473722:                     r42 = r40.bind(r42)(r35);
 1473723:                     r40 = r42.toFixed;
 1473724:                     r59 = r40.bind(r42)(r4);
 1473725:                     r40 = r22.HermesInternal;
 1473726:                     r44 = r40.concat;
 1473727:                     r42 = '° ';
 1473728:                     r60 = ', ';
 1473729:                     r56 = '';
 1473730:                     r64 = r56;
 1473731:                     r63 = r46;
 1473732:                     r62 = r42;
 1473733:                     r61 = r48;
 1473734:                     r58 = r42;
 1473735:                     r57 = r47;
 1473736:                     r40 = r65[r44](r64, r63, r62, r61, r60, r59, r58, r57);
 1473737:                     r33[1] = r40;
 1473738:                     r33 = r39.bind(r8)(r38, r33);
 1473739:                     r38 = new Array(5);
 1473740:                     r38[0] = r33;
 1473741:                     r40 = r28.jsx;
 1473742:                     r39 = r17.Text;
 1473743:                     r33 = {'style': null, 'children': null};
 1473744:                     r42 = {};
 1473745:                     r62 = r54.infoTextStyle;
 1473746:                     r63 = r42;
 1473747:                     r44 = copyDataProperties(r64, r63);
 1473748:                     r53 = _closure0_slot2;
 1473749:                     r44 = r53.default;
 1473750:                     r44 = r44.grey3;
 1473751:                     r42['color'] = r44;
 1473752:                     r4 = 10;
 1473753:                     r42['marginVertical'] = r4;
 1473754:                     r42['textAlign'] = r43;
 1473755:                     r33[0] = r42;
 1473756:                     r23 = r23 === r41;
 1473757:                     r41 = 'Pan and zoom to select a location\nAdjust slider to select radius';
 1473758:                     if(r23) { _fun21813_ip = 1639; continue _fun21813 }
 1473759: case 1587:
 1473760:                     r42 = r30.length;
 1473761:                     r4 = 3;
 1473762:                     r11 = r42 < r4;
 1473763:                     r42 = 'Tap map to place at least 3 vertices';
 1473764:                     if(r11) { _fun21813_ip = 1636; continue _fun21813 }
 1473765: case 1606:
 1473766:                     r46 = r30.length;
 1473767:                     r43 = r22.HermesInternal;
 1473768:                     r45 = r43.concat;
 1473769:                     r44 = ' placed)';
 1473770:                     r43 = 'Tap map to place vertices (';
 1473771:                     r42 = r45.bind(r43)(r46, r44);
 1473772: case 1636:
 1473773:                     r41 = r42;
 1473774: case 1639:
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1472706: MapSelectorScreen

### App handler — source line 1526918

Nearest function marker: RulesEditorScreen (source line 1526596)

~~~text
 1526900:                     r38 = r10.bind(r11)(r8, r9);
 1526901:                     r20 = _closure0_slot10;
 1526902:                     r10 = r20.usePreventBackIfChanges;
 1526903:                     r36 = 'Some rules are incomplete, either discard your changes or continue editing.';
 1526904:                     r37 = 'Invalid Rule';
 1526905:                     r40 = undefined;
 1526906:                     r39 = r14;
 1526907:                     r8 = r41[r10](r40, r39, r38, r37, r36);
 1526908:                     r9 = r7.default;
 1526909:                     r8 = r9.useEffect;
 1526910:                     r7 = new Array(4);
 1526911:                     r7[0] = r14;
 1526912:                     r7[1] = r28;
 1526913:                     r7[2] = r21;
 1526914:                     r7[3] = r6;
 1526915:                     r6 = function() { // Environment: r27
 1526916:                         r3 = _closure1_slot0;
 1526917:                         r2 = r3.addListener;
 1526918:                         r1 = 'beforeRemove';
 1526919:                         r0 = function(a0) { // Environment: r0
 1526920:                             _fun36192: for(var _fun36192_ip = 0; ; ) switch(_fun36192_ip) {
 1526921: case 0:
 1526922:                                 r1 = a0;
 1526923:                                 r1 = r1.data;
 1526924:                                 r1 = r1.action;
 1526925:                                 r2 = r1.type;
 1526926:                                 r1 = 'RESET';
 1526927:                                 if(!(r2 !== r1)) { _fun36192_ip = 170; continue _fun36192 }
 1526928: case 30:
 1526929:                                 r4 = _closure1_slot4;
 1526930:                                 r0 = null;
 1526931:                                 r0 = r4 == r0;
 1526932:                                 r3 = false;
 1526933:                                 if(r0) { _fun36192_ip = 130; continue _fun36192 }
 1526934: case 51:
 1526935:                                 r5 = global;
 1526936:                                 r7 = r5.Array;
 1526937:                                 r6 = r7.isArray;
 1526938:                                 r6 = r6.bind(r7)(r4);
 1526939:                                 if(r6) { _fun36192_ip = 115; continue _fun36192 }
 1526940: case 72:
 1526941:                                 r3 = true;
 1526942:                                 if(!((typeof r4 === 'function' || r4 === null))) { _fun36192_ip = 130; continue _fun36192 }
 1526943: case 82:
 1526944:                                 r6 = r5.Object;
 1526945:                                 r5 = r6.values;
 1526946:                                 r7 = r5.bind(r6)(r4);
 1526947:                                 r6 = r7.every;
 1526948:                                 r5 = _closure0_slot30;
 1526949:                                 r3 = r6.bind(r7)(r5);
 1526950:                                 _fun36192_ip = 130; continue _fun36192;
 1526951: case 115:
 1526952:                                 r6 = r4.every;
 1526953:                                 r5 = _closure0_slot30;
 1526954:                                 r3 = r6.bind(r4)(r5);
 1526955: case 130:
 1526956:                                 if(!r3) { _fun36192_ip = 166; continue _fun36192 }
 1526957: case 133:
 1526958:                                 r3 = r4.some;
 1526959:                                 r2 = _closure0_slot29;
 1526960:                                 r2 = r3.bind(r4)(r2);
 1526961:                                 if(r2) { _fun36192_ip = 166; continue _fun36192 }
 1526962: case 150:
 1526963:                                 r2 = _closure1_slot2;
 1526964:                                 r0 = undefined;
 1526965:                                 r1 = function(a0) { // Environment: r1
 1526966:                                     r2 = _closure0_slot11;
 1526967:                                     r5 = r2.setRules;
 1526968:                                     r4 = _closure1_slot4;
 1526969:                                     r0 = undefined;
 1526970:                                     r3 = a0;
 1526971:                                     r3 = r5.bind(r0)(r3, r4);
 1526972:                                     r2 = r2.setRulesEnabled;
 1526973:                                     r1 = _closure1_slot6;
 1526974:                                     r1 = r2.bind(r0)(r3, r1);
 1526975:                                     return r1;
 1526976:                                 };
 1526977:                                 r1 = r2.bind(r0)(r1);
 1526978: case 166:
 1526979:                                 r0 = undefined;
 1526980:                                 return r0;
 1526981: case 170:
 1526982:                                 r0 = undefined;
 1526983:                                 return r0;
 1526984:                             }
 1526985:                         };
 1526986:                         r0 = r2.bind(r3)(r1, r0);
 1526987:                         return r0;
 1526988:                     };
 1526989:                     r6 = r8.bind(r9)(r6, r7);
 1526990:                     r4 = r4.getAccentColor;
 1526991:                     r24 = r4.bind(r2)(r5);
 1526992:                     _closure1_slot8 = r24;
 1526993:                     r4 = _closure0_slot17;
 1526994:                     r4 = r4.useHorizontalSafePadding;
 1526995:                     r11 = r4.bind(r2)();
 1526996:                     r18 = _closure0_slot18;
 1526997:                     r6 = r18.jsxs;
 1526998:                     r4 = _closure0_slot4;
 1526999:                     r5 = r4.View;
 1527000:                     r4 = {'style': null, 'children': null};
 1527001:                     r7 = {'flex': 1, 'backgroundColor': null};
 1527002:                     r8 = _closure0_slot8;
 1527003:                     r8 = r8.default;
 1527004:                     r8 = r8.white;
 1527005:                     r7[1] = r8;
 1527006:                     r4[0] = r7;
 1527007:                     r9 = r20.renderIf;
 1527008:                     r8 = r16;
 1527009:                     if(!r8) { _fun22617_ip = 623; continue _fun22617 }
 1527010: case 620:
 1527011:                     r8 = r13;
 1527012: case 623:
 1527013:                     r26 = function(a0) { // Original name: renderItem, environment: r27
 1527014:                         _fun30936: for(var _fun30936_ip = 0; ; ) switch(_fun30936_ip) {
 1527015: case 0:
 1527016:                             r1 = a0;
 1527017:                             r12 = r1.item;
 1527018:                             r13 = r1.drag;
 1527019:                             r8 = r1.isActive;
 1527020:                             r11 = r1.getIndex;
 1527021:                             r7 = _closure0_slot18;
 1527022:                             r3 = r7.jsx;
 1527023:                             r9 = _closure0_slot5;
 1527024:                             r2 = r9.ScaleDecorator;
 1527025:                             r6 = r7.jsx;
 1527026:                             r4 = _closure0_slot4;
 1527027:                             r5 = r4.TouchableOpacity;
 1527028:                             r4 = {'onPress': null, 'onLongPress': null, 'delayLongPress': null, 'disabled': null, 'children': null};
 1527029:                             r0 = undefined;
 1527030:                             r14 = function() { // Original name: onPress
 1527031:                                 r0 = undefined;
 1527032:                                 return r0;
 1527033:                             };
 1527034:                             r4[0] = r14;
 1527035:                             r4[1] = r13;
 1527036:                             r9 = r9.DRAG_LONG_PRESS_DELAY_MS;
 1527037:                             r4[2] = r9;
 1527038:                             if(r8) { _fun30936_ip = 104; continue _fun30936 }
 1527039: case 100:
 1527040:                             r8 = _closure1_slot7;
 1527041: case 104:
 1527042:                             r4[3] = r8;
 1527043:                             r9 = r7.jsx;
 1527044:                             r8 = _closure0_slot28;
 1527045:                             r7 = {'item': null, 'ruleIndex': null, 'accentColor': null, 'showActionSheetWithOptions': null, 'setData': null, 'navigation': null, 'viewOnly': null};
 1527046:                             r7[0] = r12;
 1527047:                             r11 = r11.bind(r0)();
 1527048:                             r7[1] = r11;
 1527049:                             r11 = _closure1_slot6;
 1527050:                             if(r11) { _fun30936_ip = 158; continue _fun30936 }
 1527051: case 142:
 1527052:                             r1 = _closure0_slot8;
 1527053:                             r1 = r1.default;
 1527054:                             r11 = r1.grey3;
 1527055:                             _fun30936_ip = 162; continue _fun30936;
 1527056: case 158:
 1527057:                             r11 = _closure1_slot8;
 1527058: case 162:
 1527059:                             r1 = {'children': null};
 1527060:                             r7[2] = r11;
 1527061:                             r11 = _closure1_slot3;
 1527062:                             r7[3] = r11;
 1527063:                             r11 = _closure1_slot5;
 1527064:                             r7[4] = r11;
 1527065:                             r11 = _closure1_slot0;
 1527066:                             r7[5] = r11;
 1527067:                             r10 = _closure1_slot7;
 1527068:                             r7[6] = r10;
 1527069:                             r7 = r9.bind(r0)(r8, r7);
 1527070:                             r4[4] = r7;
 1527071:                             r4 = r6.bind(r0)(r5, r4);
 1527072:                             r1[0] = r4;
 1527073:                             r1 = r3.bind(r0)(r2, r1);
 1527074:                             return r1;
 1527075:                         }
 1527076:                     };
 1527077:                     r12 = r18.jsx;
 1527078:                     r10 = r20.HintBar;
 1527079:                     r7 = {'title': null, 'message': null, 'accentColor': null};
 1527080:                     r7[0] = r16;
 1527081:                     r7[1] = r13;
 1527082:                     r7[2] = r24;
 1527083:                     r7 = r12.bind(r2)(r10, r7);
 1527084:                     r8 = r9.bind(r2)(r8, r7);
 1527085:                     r7 = new Array(2);
 1527086:                     r7[0] = r8;
 1527087:                     r10 = r18.jsxs;
 1527088:                     r16 = _closure0_slot5;
 1527089:                     r9 = r16.NestableScrollContainer;
 1527090:                     r8 = {'contentContainerStyle': null, 'children': null};
 1527091:                     r8[0] = r11;
 1527092:                     r13 = r18.jsx;
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1526596: RulesEditorScreen

### App handler — source line 1529193

Nearest function marker: RuleTriggerScreen (source line 1529106)

~~~text
 1529175:                     if(r3) { _fun22634_ip = 229; continue _fun22634 }
 1529176: case 223:
 1529177:                     r12 = r7;
 1529178:                     r2 = r3;
 1529179: case 229:
 1529180:                     if(r2) { _fun22634_ip = 235; continue _fun22634 }
 1529181: case 232:
 1529182:                     r6.return();
 1529183: case 235:
 1529184:                     r7 = r5.default;
 1529185:                     r6 = r7.useEffect;
 1529186:                     r5 = new Array(3);
 1529187:                     r5[0] = r9;
 1529188:                     r5[1] = r13;
 1529189:                     r5[2] = r8;
 1529190:                     r4 = function() { // Environment: r4
 1529191:                         r3 = _closure1_slot0;
 1529192:                         r2 = r3.addListener;
 1529193:                         r1 = 'beforeRemove';
 1529194:                         r0 = function(a0) { // Environment: r0
 1529195:                             _fun36203: for(var _fun36203_ip = 0; ; ) switch(_fun36203_ip) {
 1529196: case 0:
 1529197:                                 r2 = a0;
 1529198:                                 r2 = r2.data;
 1529199:                                 r2 = r2.action;
 1529200:                                 r3 = r2.type;
 1529201:                                 r2 = 'RESET';
 1529202:                                 if(!(r3 !== r2)) { _fun36203_ip = 55; continue _fun36203 }
 1529203: case 27:
 1529204:                                 r2 = _closure1_slot1;
 1529205:                                 r4 = _closure1_slot2;
 1529206:                                 r0 = undefined;
 1529207:                                 r3 = 'On Change';
 1529208:                                 r1 = r4 === r3;
 1529209:                                 r2 = r2.bind(r0)(r1);
 1529210:                                 return r0;
 1529211: case 55:
 1529212:                                 r0 = undefined;
 1529213:                                 return r0;
 1529214:                             }
 1529215:                         };
 1529216:                         r0 = r2.bind(r3)(r1, r0);
 1529217:                         return r0;
 1529218:                     };
 1529219:                     r4 = r6.bind(r7)(r4, r5);
 1529220:                     r8 = _closure0_slot6;
 1529221:                     r6 = r8.jsxs;
 1529222:                     r7 = _closure0_slot1;
 1529223:                     r5 = r7.ScrollView;
 1529224:                     r4 = {'style': null, 'contentContainerStyle': null, 'children': null};
 1529225:                     r9 = {'flex': 1, 'backgroundColor': null};
 1529226:                     r16 = _closure0_slot2;
 1529227:                     r15 = r16.default;
 1529228:                     r15 = r15.white;
 1529229:                     r9[1] = r15;
 1529230:                     r4[0] = r9;
 1529231:                     r9 = {'padding': 20};
 1529232:                     r19 = r9;
 1529233:                     r18 = r10;
 1529234:                     r10 = copyDataProperties(r20, r19);
 1529235:                     r4[1] = r9;
 1529236:                     r10 = r8.jsx;
 1529237:                     r9 = r7.Text;
 1529238:                     r7 = {'style': null, 'children': 'Choose when rule actions should fire relative to condition changes. Rules are evaluated on every data point and also at least once every 60 seconds.'};
 1529239:                     r15 = {'fontFamily': null, 'fontSize': 15, 'color': null, 'marginBottom': 10};
 1529240:                     r17 = r16.default;
 1529241:                     r17 = r17.regularFont;
 1529242:                     r15[0] = r17;
 1529243:                     r16 = r16.default;
 1529244:                     r16 = r16.grey3;
 1529245:                     r15[2] = r16;
 1529246:                     r7[0] = r15;
 1529247:                     r9 = r10.bind(r1)(r9, r7);
 1529248:                     r7 = new Array(2);
 1529249:                     r7[0] = r9;
 1529250:                     r10 = r8.jsx;
 1529251:                     r8 = _closure0_slot4;
 1529252:                     r9 = r8.MultiOptionSelector;
 1529253:                     r8 = {'options': null, 'selected': null, 'setSelected': null, 'accentColor': null};
 1529254:                     r14 = _closure0_slot7;
 1529255:                     r8[0] = r14;
 1529256:                     r8[1] = r13;
 1529257:                     r8[2] = r12;
 1529258:                     r8[3] = r11;
 1529259:                     r8 = r10.bind(r1)(r9, r8);
 1529260:                     r7[1] = r8;
 1529261:                     r4[2] = r7;
 1529262:                     r4 = r6.bind(r1)(r5, r4);
 1529263:                     return r4;
 1529264:                 }
 1529265:             };
 1529266:             var _closure0_slot8 = r4;
 1529267:             r4 = global;
 1529268:             r9 = r4.Object;
 1529269:             r7 = r9.defineProperty;
 1529270:             r6 = '__esModule';
 1529271:             r5 = {'value': true};
 1529272:             r5 = r7.bind(r9)(r8, r6, r5);
 1529273:             r7 = r4.Object;
 1529274:             r6 = r7.defineProperty;
 1529275:             r5 = {'enumerable': true, 'get': null};
 1529276:             r4 = function() { // Original name: get, environment: r2
 1529277:                 r0 = _closure0_slot8;
 1529278:                 return r0;
 1529279:             };
 1529280:             r5[1] = r4;
 1529281:             r4 = 'default';
 1529282:             r4 = r6.bind(r7)(r8, r4, r5);
 1529283:             r4 = r1[r0];
 1529284:             r0 = undefined;
 1529285:             r6 = r3.bind(r0)(r4);
 1529286:             if(!r6) { _fun3130_ip = 113; continue _fun3130 }
 1529287: case 102:
 1529288:             r5 = r6.__esModule;
 1529289:             r4 = r6;
 1529290:             if(r5) { _fun3130_ip = 126; continue _fun3130 }
 1529291: case 113:
 1529292:             r5 = {'default': null};
 1529293:             r5[0] = r6;
 1529294:             r4 = r5;
 1529295: case 126:
 1529296:             var _closure0_slot0 = r4;
 1529297:             r4 = r1[r1];
 1529298:             r4 = r3.bind(r0)(r4);
 1529299:             var _closure0_slot1 = r4;
 1529300:             r4 = r1[r2];
 1529301:             r6 = r3.bind(r0)(r4);
 1529302:             if(!r6) { _fun3130_ip = 166; continue _fun3130 }
 1529303: case 155:
 1529304:             r5 = r6.__esModule;
 1529305:             r4 = r6;
 1529306:             if(r5) { _fun3130_ip = 179; continue _fun3130 }
 1529307: case 166:
 1529308:             r5 = {'default': null};
 1529309:             r5[0] = r6;
 1529310:             r4 = r5;
 1529311: case 179:
 1529312:             var _closure0_slot2 = r4;
 1529313:             r4 = r1[r3];
 1529314:             r4 = r3.bind(r0)(r4);
 1529315:             var _closure0_slot3 = r4;
 1529316:             r4 = r1[r4];
 1529317:             r4 = r3.bind(r0)(r4);
 1529318:             var _closure0_slot4 = r4;
 1529319:             r4 = r1[r5];
 1529320:             r4 = r3.bind(r0)(r4);
 1529321:             var _closure0_slot5 = r4;
 1529322:             r1 = r1[r6];
 1529323:             r1 = r3.bind(r0)(r1);
 1529324:             var _closure0_slot6 = r1;
 1529325:             r1 = new Array(2);
 1529326:             r3 = {'label': 'Every Time', 'description': 'Fires actions repeatedly as long as all conditions are met.'};
 1529327:             r1[0] = r3;
 1529328:             r3 = {'label': 'On Change', 'description': 'Fires actions only once when conditions first become true. It resets when any condition becomes false, allowing it to fire again. Use this for one-time actions like playing a sound at a specific duration.'};
 1529329:             r1[1] = r3;
 1529330:             var _closure0_slot7 = r1;
 1529331:             return r0;
 1529332:         }
 1529333:     };
 1529334:     r3 = r8.bind(r2)(r3, r7, r6);
 1529335:     r8 = r0.__d;
 1529336:     r7 = 3124;
 1529337:     r6 = [53, 295, 2918, 615, 1563, 1853, 3038, 2503, 3037, 3121, 2403, 230];
 1529338:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1529339:         _fun3131: for(var _fun3131_ip = 0; ; ) switch(_fun3131_ip) {
 1529340: case 0:
 1529341:             r3 = a1;
 1529342:             r8 = a5;
 1529343:             r1 = a6;
 1529344:             r4 = function(a0) { // Original name: NotificationEditorScreen, environment: r2
 1529345:                 _fun22636: for(var _fun22636_ip = 0; ; ) switch(_fun22636_ip) {
 1529346: case 0:
 1529347:                     r6 = a0;
 1529348:                     r5 = r6.navigation;
 1529349:                     var _closure1_slot0 = r5;
 1529350:                     r6 = r6.route;
 1529351:                     r2 = undefined;
 1529352:                     var _closure1_slot1 = r2;
 1529353:                     var _closure1_slot2 = r2;
 1529354:                     var _closure1_slot3 = r2;
 1529355:                     var _closure1_slot4 = r2;
 1529356:                     var _closure1_slot5 = r2;
 1529357:                     var _closure1_slot6 = r2;
 1529358:                     var _closure1_slot7 = r2;
 1529359:                     var _closure1_slot8 = r2;
 1529360:                     var _closure1_slot9 = r2;
 1529361:                     r7 = _closure0_slot4;
 1529362:                     r8 = r7.useStore;
 1529363:                     r10 = r8.bind(r2)();
 1529364:                     r8 = r10;
 1529365:                     r9 = r8[Symbol.iterator];
 1529366:                     r8 = r9().next;
 1529367:                     r10 = r8().value;
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1528391: RulesHelpScreen
- Line 1528908: RulesSettingsScreen
- Line 1529106: RuleTriggerScreen

### App handler — source line 1539831

Nearest function marker: InfoEditorScreen (source line 1539675)

~~~text
 1539813:                     r12 = r12.bind(r2)();
 1539814:                     if(!(r8 == r5)) { _fun22676_ip = 405; continue _fun22676 }
 1539815: case 401:
 1539816:                     r8 = '';
 1539817: case 405:
 1539818:                     r5 = r18 !== r8;
 1539819:                     _closure1_slot10 = r5;
 1539820:                     r16 = r9.useEffect;
 1539821:                     r8 = new Array(6);
 1539822:                     r8[0] = r6;
 1539823:                     r8[1] = r5;
 1539824:                     r8[2] = r14;
 1539825:                     r8[3] = r15;
 1539826:                     r8[4] = r18;
 1539827:                     r8[5] = r7;
 1539828:                     r7 = function() { // Environment: r11
 1539829:                         r3 = _closure1_slot0;
 1539830:                         r2 = r3.addListener;
 1539831:                         r1 = 'beforeRemove';
 1539832:                         r0 = function(a0) { // Environment: r0
 1539833:                             _fun36250: for(var _fun36250_ip = 0; ; ) switch(_fun36250_ip) {
 1539834: case 0:
 1539835:                                 r2 = a0;
 1539836:                                 var _closure2_slot0 = r2;
 1539837:                                 r4 = _closure1_slot6;
 1539838:                                 if(r4) { _fun36250_ip = 193; continue _fun36250 }
 1539839: case 23:
 1539840:                                 r4 = _closure1_slot9;
 1539841:                                 r4 = r4.current;
 1539842:                                 if(r4) { _fun36250_ip = 189; continue _fun36250 }
 1539843: case 38:
 1539844:                                 r0 = _closure1_slot10;
 1539845:                                 if(r0) { _fun36250_ip = 49; continue _fun36250 }
 1539846: case 45:
 1539847:                                 r0 = undefined;
 1539848:                                 return r0;
 1539849: case 49:
 1539850:                                 r4 = _closure1_slot3;
 1539851:                                 if(r4) { _fun36250_ip = 79; continue _fun36250 }
 1539852: case 56:
 1539853:                                 r5 = _closure1_slot1;
 1539854:                                 r4 = _closure1_slot4;
 1539855:                                 r0 = undefined;
 1539856:                                 r1 = function() {
 1539857:                                     r0 = undefined;
 1539858:                                     return r0;
 1539859:                                 };
 1539860:                                 r1 = r5.bind(r0)(r4, r1);
 1539861:                                 _fun36250_ip = 185; continue _fun36250;
 1539862: case 79:
 1539863:                                 r1 = r2.preventDefault;
 1539864:                                 r1 = r1.bind(r2)();
 1539865:                                 r1 = _closure0_slot1;
 1539866:                                 r6 = r1.Alert;
 1539867:                                 r5 = r6.alert;
 1539868:                                 r1 = {'text': 'Discard', 'style': 'destructive', 'onPress': null};
 1539869:                                 r4 = function() { // Original name: onPress, environment: r3
 1539870:                                     r2 = _closure1_slot0;
 1539871:                                     r1 = r2.dispatch;
 1539872:                                     r0 = _closure2_slot0;
 1539873:                                     r0 = r0.data;
 1539874:                                     r0 = r0.action;
 1539875:                                     r0 = r1.bind(r2)(r0);
 1539876:                                     return r0;
 1539877:                                 };
 1539878:                                 r1[2] = r4;
 1539879:                                 r4 = new Array(3);
 1539880:                                 r4[0] = r1;
 1539881:                                 r1 = {'text': 'Save', 'onPress': null};
 1539882:                                 r3 = function() { // Original name: onPress, environment: r3
 1539883:                                     r5 = _closure1_slot7;
 1539884:                                     r1 = true;
 1539885:                                     r0 = undefined;
 1539886:                                     r3 = r5.bind(r0)(r1);
 1539887:                                     r3 = _closure1_slot9;
 1539888:                                     r3['current'] = r1;
 1539889:                                     r4 = _closure1_slot1;
 1539890:                                     r3 = _closure1_slot4;
 1539891:                                     r3 = r4.bind(r0)(r3, r5);
 1539892:                                     r4 = _closure1_slot0;
 1539893:                                     r3 = r4.dispatch;
 1539894:                                     r2 = _closure2_slot0;
 1539895:                                     r2 = r2.data;
 1539896:                                     r2 = r2.action;
 1539897:                                     r2 = r3.bind(r4)(r2);
 1539898:                                     return r0;
 1539899:                                 };
 1539900:                                 r1[1] = r3;
 1539901:                                 r4[1] = r1;
 1539902:                                 r1 = {'text': 'Cancel', 'style': 'cancel'};
 1539903:                                 r4[2] = r1;
 1539904:                                 r3 = 'You have unsaved changes.';
 1539905:                                 r1 = 'Unsaved Changes';
 1539906:                                 r1 = r5.bind(r6)(r1, r3, r4);
 1539907: case 185:
 1539908:                                 r0 = undefined;
 1539909:                                 return r0;
 1539910: case 189:
 1539911:                                 r0 = undefined;
 1539912:                                 return r0;
 1539913: case 193:
 1539914:                                 r1 = r2.preventDefault;
 1539915:                                 r1 = r1.bind(r2)();
 1539916:                                 r0 = undefined;
 1539917:                                 return r0;
 1539918:                             }
 1539919:                         };
 1539920:                         r0 = r2.bind(r3)(r1, r0);
 1539921:                         return r0;
 1539922:                     };
 1539923:                     r7 = r16.bind(r9)(r7, r8);
 1539924:                     r8 = r9.useLayoutEffect;
 1539925:                     r7 = new Array(4);
 1539926:                     r7[0] = r15;
 1539927:                     r7[1] = r14;
 1539928:                     r7[2] = r6;
 1539929:                     r7[3] = r13;
 1539930:                     r6 = function() { // Environment: r11
 1539931:                         _fun31036: for(var _fun31036_ip = 0; ; ) switch(_fun31036_ip) {
 1539932: case 0:
 1539933:                             r1 = _closure1_slot3;
 1539934:                             if(!r1) { _fun31036_ip = 17; continue _fun31036 }
 1539935: case 10:
 1539936:                             r1 = _closure1_slot6;
 1539937:                             if(r1) { _fun31036_ip = 40; continue _fun31036 }
 1539938: case 17:
 1539939:                             r3 = _closure1_slot0;
 1539940:                             r2 = r3.setOptions;
 1539941:                             r1 = {'headerRight': undefined};
 1539942:                             r1 = r2.bind(r3)(r1);
 1539943:                             _fun31036_ip = 70; continue _fun31036;
 1539944: case 40:
 1539945:                             r3 = _closure1_slot0;
 1539946:                             r2 = r3.setOptions;
 1539947:                             r1 = {'headerRight': null};
 1539948:                             r4 = function() { // Original name: headerRight, environment: r4
 1539949:                                 r5 = _closure0_slot7;
 1539950:                                 r3 = r5.jsx;
 1539951:                                 r4 = _closure0_slot1;
 1539952:                                 r2 = r4.View;
 1539953:                                 r1 = {'style': null, 'children': null};
 1539954:                                 r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1539955:                                 r1[0] = r6;
 1539956:                                 r6 = r5.jsx;
 1539957:                                 r5 = r4.ActivityIndicator;
 1539958:                                 r4 = {'color': null};
 1539959:                                 r7 = _closure1_slot2;
 1539960:                                 r4[0] = r7;
 1539961:                                 r0 = undefined;
 1539962:                                 r4 = r6.bind(r0)(r5, r4);
 1539963:                                 r1[1] = r4;
 1539964:                                 r1 = r3.bind(r0)(r2, r1);
 1539965:                                 return r1;
 1539966:                             };
 1539967:                             r1[0] = r4;
 1539968:                             r1 = r2.bind(r3)(r1);
 1539969: case 70:
 1539970:                             r0 = undefined;
 1539971:                             return r0;
 1539972:                         }
 1539973:                     };
 1539974:                     r6 = r8.bind(r9)(r6, r7);
 1539975:                     r16 = _closure0_slot7;
 1539976:                     r8 = r16.jsxs;
 1539977:                     r15 = _closure0_slot1;
 1539978:                     r7 = r15.View;
 1539979:                     r6 = {'style': null, 'children': null};
 1539980:                     r9 = {'flex': 1, 'backgroundColor': null};
 1539981:                     r21 = _closure0_slot2;
 1539982:                     r14 = r21.default;
 1539983:                     r14 = r14.white;
 1539984:                     r9[1] = r14;
 1539985:                     r25 = r9;
 1539986:                     r24 = r12;
 1539987:                     r12 = copyDataProperties(r26, r25);
 1539988:                     r6[0] = r9;
 1539989:                     r14 = r16.jsx;
 1539990:                     r9 = _closure0_slot4;
 1539991:                     r12 = r9.ScrollableSegmentedControl;
 1539992:                     r9 = {'values': null, 'selectedIndex': null, 'onChange': null, 'style': null, 'accentColor': null};
 1539993:                     r17 = ['Edit', 'Preview'];
 1539994:                     r9[0] = r17;
 1539995:                     r9[1] = r10;
 1539996:                     r17 = function(a0) { // Original name: handleTabChange, environment: r11
 1539997:                         _fun31033: for(var _fun31033_ip = 0; ; ) switch(_fun31033_ip) {
 1539998: case 0:
 1539999:                             r2 = a0;
 1540000:                             r3 = _closure1_slot8;
 1540001:                             r1 = undefined;
 1540002:                             r3 = r3.bind(r1)(r2);
 1540003:                             r0 = 1;
 1540004:                             if(!(r2 === r0)) { _fun31033_ip = 47; continue _fun31033 }
 1540005: case 24:
~~~

Nearby screen/component markers (lookback 900 lines):
- Line 1539675: InfoEditorScreen

## Screen-level prologue and beforeRemove wiring

### AggregationSettingsScreen — source lines 1054490–1054901

~~~text
 1054482:                 r5[4] = r8;
 1054483:                 r5 = r7.bind(r0)(r6, r5);
 1054484:                 r4[2] = r5;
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
~~~

### ParquetSettingsScreen — source lines 1056940–1057342

~~~text
 1056932:                 r5[4] = r8;
 1056933:                 r5 = r7.bind(r0)(r6, r5);
 1056934:                 r4[2] = r5;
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
~~~

### ExportScreen — source lines 1374671–1375091

~~~text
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
~~~

### StudyMetadataView — source lines 1377429–1377798

~~~text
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
~~~

### MapSelectorScreen — source lines 1472706–1473829

~~~text
 1472698:     r7 = 3040;
 1472699:     r6 = [53, 295, 615, 2939, 1563, 1859, 1854, 1853, 1717, 2443, 2931, 2459, 2403, 230];
 1472700:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1472701:         _fun3047: for(var _fun3047_ip = 0; ; ) switch(_fun3047_ip) {
 1472702: case 0:
 1472703:             r7 = a1;
 1472704:             r4 = a5;
 1472705:             r5 = a6;
 1472706:             r1 = function(a0) { // Original name: MapSelectorScreen, environment: r2
 1472707:                 _fun21813: for(var _fun21813_ip = 0; ; ) switch(_fun21813_ip) {
 1472708: case 0:
 1472709:                     r13 = a0;
 1472710:                     r17 = r13.navigation;
 1472711:                     var _closure1_slot0 = r17;
 1472712:                     r13 = r13.route;
 1472713:                     var _closure1_slot1 = r13;
 1472714:                     r8 = undefined;
 1472715:                     var _closure1_slot2 = r8;
 1472716:                     var _closure1_slot3 = r8;
 1472717:                     var _closure1_slot4 = r8;
 1472718:                     var _closure1_slot5 = r8;
 1472719:                     var _closure1_slot6 = r8;
 1472720:                     var _closure1_slot7 = r8;
 1472721:                     var _closure1_slot8 = r8;
 1472722:                     var _closure1_slot9 = r8;
 1472723:                     var _closure1_slot10 = r8;
 1472724:                     var _closure1_slot11 = r8;
 1472725:                     var _closure1_slot12 = r8;
 1472726:                     var _closure1_slot13 = r8;
 1472727:                     var _closure1_slot14 = r8;
 1472728:                     var _closure1_slot15 = r8;
 1472729:                     var _closure1_slot16 = r8;
 1472730:                     var _closure1_slot17 = r8;
 1472731:                     var _closure1_slot18 = r8;
 1472732:                     var _closure1_slot19 = r8;
 1472733:                     var _closure1_slot20 = r8;
 1472734:                     var _closure1_slot21 = r8;
 1472735:                     r14 = _closure0_slot5;
 1472736:                     r15 = r14.useStore;
 1472737:                     r18 = r15.bind(r8)();
 1472738:                     r15 = r18;
 1472739:                     r16 = r15[Symbol.iterator];
 1472740:                     r15 = r16().next;
 1472741:                     r18 = r15().value;
 1472742:                     r15 = r16;
 1472743:                     r11 = r15 === r8;
 1472744:                     r15 = undefined;
 1472745:                     if(r11) { _fun21813_ip = 149; continue _fun21813 }
 1472746: case 146:
 1472747:                     r15 = r18;
 1472748: case 149:
 1472749:                     if(r11) { _fun21813_ip = 155; continue _fun21813 }
 1472750: case 152:
 1472751:                     r16.return();
 1472752: case 155:
 1472753:                     r14 = r14.getAccentColor;
 1472754:                     r31 = r14.bind(r8)(r15);
 1472755:                     _closure1_slot2 = r31;
 1472756:                     r14 = _closure0_slot0;
 1472757:                     r16 = r14.default;
 1472758:                     r15 = r16.useRef;
 1472759:                     r10 = null;
 1472760:                     r29 = r15.bind(r16)(r10);
 1472761:                     _closure1_slot3 = r29;
 1472762:                     r16 = r14.default;
 1472763:                     r15 = r16.useRef;
 1472764:                     r11 = false;
 1472765:                     r15 = r15.bind(r16)(r11);
 1472766:                     _closure1_slot4 = r15;
 1472767:                     r15 = _closure0_slot13;
 1472768:                     r16 = r15.useHorizontalSafePadding;
 1472769:                     r37 = r16.bind(r8)();
 1472770:                     r15 = r15.useHorizontalSafePadding;
 1472771:                     r2 = 20;
 1472772:                     r33 = r15.bind(r8)(r2);
 1472773:                     r15 = r13.params;
 1472774:                     r15 = r15.polygon;
 1472775:                     r10 = r15 != r10;
 1472776:                     if(!r10) { _fun21813_ip = 284; continue _fun21813 }
 1472777: case 262:
 1472778:                     r15 = r13.params;
 1472779:                     r15 = r15.polygon;
 1472780:                     r15 = r15.length;
 1472781:                     r4 = 0;
 1472782:                     r10 = r15 > r4;
 1472783: case 284:
 1472784:                     _closure1_slot5 = r10;
 1472785:                     r18 = r14.default;
 1472786:                     r16 = r18.useState;
 1472787:                     r15 = function() { // Environment: r25
 1472788:                         _fun30511: for(var _fun30511_ip = 0; ; ) switch(_fun30511_ip) {
 1472789: case 0:
 1472790:                             r4 = undefined;
 1472791:                             r1 = undefined;
 1472792:                             r2 = _closure1_slot5;
 1472793:                             r3 = _closure1_slot1;
 1472794:                             r0 = r3.params;
 1472795:                             if(r2) { _fun30511_ip = 55; continue _fun30511 }
 1472796: case 23:
 1472797:                             r5 = r0.longitude;
 1472798:                             r2 = -0.1278;
 1472799:                             if(!r5) { _fun30511_ip = 53; continue _fun30511 }
 1472800: case 42:
 1472801:                             r3 = r3.params;
 1472802:                             r2 = r3.longitude;
 1472803: case 53:
 1472804:                             return r2;
 1472805: case 55:
 1472806:                             r0 = r0.polygon;
 1472807:                             r1 = 0;
 1472808:                             r2 = r0;
 1472809:                             r3 = r2[Symbol.iterator];
 1472810:                             r2 = r3().next;
 1472811: case 69:
 1472812:                             r5 = r2;
 1472813:                             r5 = r5().value;
 1472814:                             r6 = r3;
 1472815:                             if(!(r6 !== r4)) { _fun30511_ip = 105; continue _fun30511 }
 1472816: case 83: // try_start_0
 1472817:                             r6 = r1;
 1472818:                             r5 = r5.longitude;
 1472819:                             r1 = r6 + r5;
 1472820:                             _fun30511_ip = 69; continue _fun30511;
 1472821: case 98: // try_end0 // catch_target0
 1472822:                             CatchBlockStart(arg_register=2);
 1472823:                             r3.return();
 1472824:                             throw r2;
 1472825: case 105:
 1472826:                             r0 = r0.length;
 1472827:                             r0 = r1 / r0;
 1472828:                             return r0;
 1472829:                         }
 1472830:                     };
 1472831:                     r16 = r16.bind(r18)(r15);
 1472832:                     r18 = r16;
 1472833:                     r15 = r18[Symbol.iterator];
 1472834:                     r18 = r15().next;
 1472835:                     r16 = r18;
 1472836:                     r16 = r16().value;
 1472837:                     r19 = r15;
 1472838:                     r9 = r19 === r8;
 1472839:                     r35 = undefined;
 1472840:                     if(r9) { _fun21813_ip = 336; continue _fun21813 }
 1472841: case 333:
 1472842:                     r35 = r16;
 1472843: case 336:
 1472844:                     _closure1_slot6 = r35;
 1472845:                     r16 = undefined;
 1472846:                     if(r9) { _fun21813_ip = 370; continue _fun21813 }
 1472847: case 345:
 1472848:                     r18 = r18().value;
 1472849:                     r19 = r15;
 1472850:                     r12 = r19 === r8;
 1472851:                     r16 = undefined;
 1472852:                     r9 = r12;
 1472853:                     if(r12) { _fun21813_ip = 370; continue _fun21813 }
 1472854: case 364:
 1472855:                     r16 = r18;
 1472856:                     r9 = r12;
 1472857: case 370:
 1472858:                     _closure1_slot7 = r16;
 1472859:                     if(r9) { _fun21813_ip = 380; continue _fun21813 }
 1472860: case 377:
 1472861:                     r15.return();
 1472862: case 380:
 1472863:                     r18 = r14.default;
 1472864:                     r16 = r18.useState;
 1472865:                     r15 = function() { // Environment: r25
 1472866:                         _fun30512: for(var _fun30512_ip = 0; ; ) switch(_fun30512_ip) {
 1472867: case 0:
 1472868:                             r4 = undefined;
 1472869:                             r1 = undefined;
 1472870:                             r2 = _closure1_slot5;
 1472871:                             r3 = _closure1_slot1;
 1472872:                             r0 = r3.params;
 1472873:                             if(r2) { _fun30512_ip = 55; continue _fun30512 }
 1472874: case 23:
 1472875:                             r5 = r0.latitude;
 1472876:                             r2 = 51.5074;
 1472877:                             if(!r5) { _fun30512_ip = 53; continue _fun30512 }
 1472878: case 42:
 1472879:                             r3 = r3.params;
 1472880:                             r2 = r3.latitude;
 1472881: case 53:
 1472882:                             return r2;
 1472883: case 55:
 1472884:                             r0 = r0.polygon;
 1472885:                             r1 = 0;
 1472886:                             r2 = r0;
 1472887:                             r3 = r2[Symbol.iterator];
 1472888:                             r2 = r3().next;
 1472889: case 69:
 1472890:                             r5 = r2;
 1472891:                             r5 = r5().value;
 1472892:                             r6 = r3;
 1472893:                             if(!(r6 !== r4)) { _fun30512_ip = 105; continue _fun30512 }
 1472894: case 83: // try_start_0
 1472895:                             r6 = r1;
 1472896:                             r5 = r5.latitude;
 1472897:                             r1 = r6 + r5;
 1472898:                             _fun30512_ip = 69; continue _fun30512;
 1472899: case 98: // try_end0 // catch_target0
 1472900:                             CatchBlockStart(arg_register=2);
 1472901:                             r3.return();
 1472902:                             throw r2;
 1472903: case 105:
 1472904:                             r0 = r0.length;
 1472905:                             r0 = r1 / r0;
 1472906:                             return r0;
 1472907:                         }
 1472908:                     };
 1472909:                     r16 = r16.bind(r18)(r15);
 1472910:                     r18 = r16;
 1472911:                     r15 = r18[Symbol.iterator];
 1472912:                     r18 = r15().next;
 1472913:                     r16 = r18;
 1472914:                     r16 = r16().value;
 1472915:                     r19 = r15;
 1472916:                     r9 = r19 === r8;
 1472917:                     r32 = undefined;
 1472918:                     if(r9) { _fun21813_ip = 428; continue _fun21813 }
 1472919: case 425:
 1472920:                     r32 = r16;
 1472921: case 428:
 1472922:                     _closure1_slot8 = r32;
 1472923:                     r16 = undefined;
 1472924:                     if(r9) { _fun21813_ip = 462; continue _fun21813 }
 1472925: case 437:
 1472926:                     r18 = r18().value;
 1472927:                     r19 = r15;
 1472928:                     r12 = r19 === r8;
 1472929:                     r16 = undefined;
 1472930:                     r9 = r12;
 1472931:                     if(r12) { _fun21813_ip = 462; continue _fun21813 }
 1472932: case 456:
 1472933:                     r16 = r18;
 1472934:                     r9 = r12;
 1472935: case 462:
 1472936:                     _closure1_slot9 = r16;
 1472937:                     if(r9) { _fun21813_ip = 472; continue _fun21813 }
 1472938: case 469:
 1472939:                     r15.return();
 1472940: case 472:
 1472941:                     r18 = r14.default;
 1472942:                     r16 = r18.useState;
 1472943:                     r15 = r13.params;
 1472944:                     r19 = r15.radius;
 1472945:                     r15 = 0.5;
 1472946:                     if(!r19) { _fun21813_ip = 517; continue _fun21813 }
 1472947: case 506:
 1472948:                     r19 = r13.params;
 1472949:                     r15 = r19.radius;
 1472950: case 517:
 1472951:                     r16 = r16.bind(r18)(r15);
 1472952:                     r18 = r16;
 1472953:                     r15 = r18[Symbol.iterator];
 1472954:                     r18 = r15().next;
 1472955:                     r16 = r18;
 1472956:                     r16 = r16().value;
 1472957:                     r19 = r15;
 1472958:                     r9 = r19 === r8;
 1472959:                     r36 = undefined;
 1472960:                     if(r9) { _fun21813_ip = 550; continue _fun21813 }
 1472961: case 547:
 1472962:                     r36 = r16;
 1472963: case 550:
 1472964:                     _closure1_slot10 = r36;
 1472965:                     r16 = undefined;
 1472966:                     if(r9) { _fun21813_ip = 584; continue _fun21813 }
 1472967: case 559:
 1472968:                     r18 = r18().value;
 1472969:                     r19 = r15;
 1472970:                     r12 = r19 === r8;
 1472971:                     r16 = undefined;
 1472972:                     r9 = r12;
 1472973:                     if(r12) { _fun21813_ip = 584; continue _fun21813 }
 1472974: case 578:
 1472975:                     r16 = r18;
 1472976:                     r9 = r12;
 1472977: case 584:
 1472978:                     _closure1_slot11 = r16;
 1472979:                     if(r9) { _fun21813_ip = 594; continue _fun21813 }
 1472980: case 591:
 1472981:                     r15.return();
 1472982: case 594:
 1472983:                     r16 = r14.default;
 1472984:                     r15 = r16.useState;
 1472985:                     r24 = 'standard';
 1472986:                     r16 = r15.bind(r16)(r24);
 1472987:                     r18 = r16;
 1472988:                     r15 = r18[Symbol.iterator];
 1472989:                     r18 = r15().next;
 1472990:                     r16 = r18;
 1472991:                     r16 = r16().value;
 1472992:                     r19 = r15;
 1472993:                     r9 = r19 === r8;
 1472994:                     r26 = undefined;
 1472995:                     if(r9) { _fun21813_ip = 641; continue _fun21813 }
 1472996: case 638:
 1472997:                     r26 = r16;
 1472998: case 641:
 1472999:                     r16 = undefined;
 1473000:                     if(r9) { _fun21813_ip = 671; continue _fun21813 }
 1473001: case 646:
 1473002:                     r18 = r18().value;
 1473003:                     r19 = r15;
 1473004:                     r12 = r19 === r8;
 1473005:                     r16 = undefined;
 1473006:                     r9 = r12;
 1473007:                     if(r12) { _fun21813_ip = 671; continue _fun21813 }
 1473008: case 665:
 1473009:                     r16 = r18;
 1473010:                     r9 = r12;
 1473011: case 671:
 1473012:                     _closure1_slot12 = r16;
 1473013:                     if(r9) { _fun21813_ip = 681; continue _fun21813 }
 1473014: case 678:
 1473015:                     r15.return();
 1473016: case 681:
 1473017:                     r18 = r14.default;
 1473018:                     r16 = r18.useState;
 1473019:                     r41 = 'circle';
 1473020:                     r15 = r41;
 1473021:                     if(!r10) { _fun21813_ip = 705; continue _fun21813 }
 1473022: case 701:
 1473023:                     r15 = 'polygon';
 1473024: case 705:
 1473025:                     r16 = r16.bind(r18)(r15);
 1473026:                     r18 = r16;
 1473027:                     r15 = r18[Symbol.iterator];
 1473028:                     r18 = r15().next;
 1473029:                     r16 = r18;
 1473030:                     r16 = r16().value;
 1473031:                     r19 = r15;
 1473032:                     r9 = r19 === r8;
 1473033:                     r23 = undefined;
 1473034:                     if(r9) { _fun21813_ip = 738; continue _fun21813 }
 1473035: case 735:
 1473036:                     r23 = r16;
 1473037: case 738:
 1473038:                     _closure1_slot13 = r23;
 1473039:                     r16 = undefined;
 1473040:                     if(r9) { _fun21813_ip = 772; continue _fun21813 }
 1473041: case 747:
 1473042:                     r18 = r18().value;
 1473043:                     r19 = r15;
 1473044:                     r12 = r19 === r8;
 1473045:                     r16 = undefined;
 1473046:                     r9 = r12;
 1473047:                     if(r12) { _fun21813_ip = 772; continue _fun21813 }
 1473048: case 766:
 1473049:                     r16 = r18;
 1473050:                     r9 = r12;
 1473051: case 772:
 1473052:                     _closure1_slot14 = r16;
 1473053:                     if(r9) { _fun21813_ip = 782; continue _fun21813 }
 1473054: case 779:
 1473055:                     r15.return();
 1473056: case 782:
 1473057:                     r18 = r14.default;
 1473058:                     r16 = r18.useState;
 1473059:                     if(r10) { _fun21813_ip = 801; continue _fun21813 }
 1473060: case 795:
 1473061:                     r15 = new Array(0);
 1473062:                     _fun21813_ip = 812; continue _fun21813;
 1473063: case 801:
 1473064:                     r19 = r13.params;
 1473065:                     r15 = r19.polygon;
 1473066: case 812:
 1473067:                     r16 = r16.bind(r18)(r15);
 1473068:                     r18 = r16;
 1473069:                     r15 = r18[Symbol.iterator];
 1473070:                     r18 = r15().next;
 1473071:                     r16 = r18;
 1473072:                     r16 = r16().value;
 1473073:                     r19 = r15;
 1473074:                     r10 = r19 === r8;
 1473075:                     r30 = undefined;
 1473076:                     if(r10) { _fun21813_ip = 845; continue _fun21813 }
 1473077: case 842:
 1473078:                     r30 = r16;
 1473079: case 845:
 1473080:                     _closure1_slot15 = r30;
 1473081:                     r16 = undefined;
 1473082:                     if(r10) { _fun21813_ip = 879; continue _fun21813 }
 1473083: case 854:
 1473084:                     r18 = r18().value;
 1473085:                     r19 = r15;
 1473086:                     r9 = r19 === r8;
 1473087:                     r16 = undefined;
 1473088:                     r10 = r9;
 1473089:                     if(r9) { _fun21813_ip = 879; continue _fun21813 }
 1473090: case 873:
 1473091:                     r16 = r18;
 1473092:                     r10 = r9;
 1473093: case 879:
 1473094:                     _closure1_slot16 = r16;
 1473095:                     if(r10) { _fun21813_ip = 889; continue _fun21813 }
 1473096: case 886:
 1473097:                     r15.return();
 1473098: case 889:
 1473099:                     r16 = r14.default;
 1473100:                     r15 = r16.useState;
 1473101:                     r18 = r15.bind(r16)(r11);
 1473102:                     r16 = r18;
 1473103:                     r15 = r16[Symbol.iterator];
 1473104:                     r16 = r15().next;
 1473105:                     r18 = r16;
 1473106:                     r18 = r18().value;
 1473107:                     r19 = r15;
 1473108:                     r11 = r19 === r8;
 1473109:                     r34 = undefined;
 1473110:                     if(r11) { _fun21813_ip = 932; continue _fun21813 }
 1473111: case 929:
 1473112:                     r34 = r18;
 1473113: case 932:
 1473114:                     r22 = undefined;
 1473115:                     if(r11) { _fun21813_ip = 962; continue _fun21813 }
 1473116: case 937:
 1473117:                     r16 = r16().value;
 1473118:                     r18 = r15;
 1473119:                     r10 = r18 === r8;
 1473120:                     r22 = undefined;
 1473121:                     r11 = r10;
 1473122:                     if(r10) { _fun21813_ip = 962; continue _fun21813 }
 1473123: case 956:
 1473124:                     r22 = r16;
 1473125:                     r11 = r10;
 1473126: case 962:
 1473127:                     _closure1_slot17 = r22;
 1473128:                     if(r11) { _fun21813_ip = 972; continue _fun21813 }
 1473129: case 969:
 1473130:                     r15.return();
 1473131: case 972:
 1473132:                     r13 = r13.params;
 1473133:                     r13 = r13.onChange;
 1473134:                     _closure1_slot18 = r13;
 1473135:                     r15 = async function(a0) { // Original name: handleSearch, environment: r25
 1473136:                         r0 = undefined;
 1473137:                         r2 = undefined;
 1473138:                         r2 = arguments;
 1473139:                         r4 = r2;
 1473140:                         r3 = makeAsyncIterator;
 1473141:                         r2 = function* (a0) { // Original name: ?anon_0_handleSearch, environment: r2
 1473142:                             r2 = a0;
 1473143:                             var _closure2_slot0 = r2;
 1473144:                             r0 = 0;
 1473145:                             var _closure2_slot5 = r0;
 1473146:                             var _closure2_slot6 = r0;
 1473147:                             var _closure2_slot4 = r0;
 1473148:                             r1 = function* (a0) { // Original name: ?anon_0_handleSearch, environment: r1
 1473149:                                 _fun38166: for(var _fun38166_ip = 0; ; ) switch(_fun38166_ip) {
 1473150: case 0:
 1473151:                                     r0 = _closure2_slot6;
 1473152:                                     r2 = r0;
 1473153:                                     r4 = 2;
 1473154:                                     if(!(r0 !== r4)) { _fun38166_ip = 1138; continue _fun38166 }
 1473155: case 20:
 1473156:                                     r0 = arguments[1];
 1473157:                                     r3 = a0;
 1473158:                                     r24 = r2;
 1473159:                                     r7 = 3;
 1473160:                                     r5 = 1;
 1473161:                                     r23 = 0;
 1473162:                                     r22 = undefined;
 1473163:                                     r21 = null;
 1473164:                                     r20 = 180;
 1473165:                                     r19 = -180;
 1473166:                                     r18 = 90;
 1473167:                                     r17 = global;
 1473168:                                     r16 = -90;
 1473169:                                     r13 = 'Geocoding error:';
 1473170:                                     r12 = 'Could not find a location for that search.';
 1473171:                                     r11 = 'Not Found';
 1473172:                                     r10 = 4;
 1473173:                                     r9 = 'granted';
 1473174:                                     r8 = 5;
 1473175:                                     if(!(r24 !== r7)) { _fun38166_ip = 1108; continue _fun38166 }
 1473176: case 97: // try_start_0
 1473177:                                     r2 = r4;
 1473178:                                     _closure2_slot6 = r4;
 1473179:                                     r24 = _closure2_slot5;
 1473180:                                     if(!(r23 !== r24)) { _fun38166_ip = 798; continue _fun38166 }
 1473181: case 115:
 1473182:                                     if(!(r5 !== r24)) { _fun38166_ip = 715; continue _fun38166 }
 1473183: case 122:
 1473184:                                     if(!(r4 !== r24)) { _fun38166_ip = 537; continue _fun38166 }
 1473185: case 129:
 1473186:                                     if(!(r7 !== r24)) { _fun38166_ip = 452; continue _fun38166 }
 1473187: case 136:
 1473188:                                     if(!(r10 !== r24)) { _fun38166_ip = 223; continue _fun38166 }
 1473189: case 140:
 1473190:                                     if(!(r3 !== r5)) { _fun38166_ip = 214; continue _fun38166 }
 1473191: case 144:
 1473192:                                     if(!(r3 !== r4)) { _fun38166_ip = 191; continue _fun38166 }
 1473193: case 148:
 1473194:                                     r24 = _closure2_slot1;
 1473195:                                     r25 = r0.status;
 1473196:                                     _env_r24_slot2 = r25;
 1473197:                                     r24 = _env_r24_slot2;
 1473198:                                     if(!(r24 !== r9)) { _fun38166_ip = 572; continue _fun38166 }
 1473199: case 172:
 1473200:                                     _closure2_slot4 = r23;
 1473201:                                     r2 = r7;
 1473202:                                     _closure2_slot6 = r7;
 1473203: case 183: // try_end0
 1473204:                                     r24 = {'value': undefined, 'done': true};
 1473205:                                     return r24;
 1473206: case 191: // try_start_1
 1473207:                                     _closure2_slot4 = r23;
 1473208:                                     r2 = r7;
 1473209:                                     _closure2_slot6 = r7;
 1473210: case 202: // try_end1
 1473211:                                     r24 = {'value': null, 'done': true};
 1473212:                                     r24[0] = r0;
 1473213:                                     return r24;
 1473214: case 214: // try_start_2
 1473215:                                     r2 = r7;
 1473216:                                     _closure2_slot6 = r7;
 1473217:                                     throw r0;
 1473218: case 223:
 1473219:                                     if(!(r3 !== r5)) { _fun38166_ip = 443; continue _fun38166 }
 1473220: case 230:
 1473221:                                     if(!(r3 !== r4)) { _fun38166_ip = 420; continue _fun38166 }
 1473222: case 237:
 1473223:                                     r24 = _closure2_slot1;
 1473224:                                     _env_r24_slot3 = r0;
 1473225:                                     r25 = _env_r24_slot3;
 1473226:                                     if(!r25) { _fun38166_ip = 265; continue _fun38166 }
 1473227: case 252:
 1473228:                                     r24 = _env_r24_slot3;
 1473229:                                     r24 = r24.length;
 1473230:                                     if(!(!(r24 > r23))) { _fun38166_ip = 295; continue _fun38166 }
 1473231: case 265:
 1473232:                                     r24 = _closure2_slot2;
 1473233:                                     r24 = _closure1_slot1;
 1473234:                                     r25 = r24.Alert;
 1473235:                                     r24 = r25.alert;
 1473236:                                     r24 = r24.bind(r25)(r11, r12);
 1473237:                                     _fun38166_ip = 411; continue _fun38166;
 1473238: case 295:
 1473239:                                     r25 = _closure2_slot1;
 1473240:                                     r24 = _closure2_slot2;
 1473241:                                     r26 = _env_r25_slot3;
 1473242:                                     r26 = r26[r0];
 1473243:                                     r27 = r26.latitude;
 1473244:                                     _env_r25_slot4 = r27;
 1473245:                                     r26 = r26.longitude;
 1473246:                                     _env_r25_slot5 = r26;
 1473247:                                     r27 = _closure1_slot9;
 1473248:                                     r26 = _env_r25_slot4;
 1473249:                                     r26 = r27.bind(r22)(r26);
 1473250:                                     r26 = _closure1_slot7;
 1473251:                                     r25 = _env_r25_slot5;
 1473252:                                     r25 = r26.bind(r22)(r25);
 1473253:                                     r24 = _closure1_slot3;
 1473254:                                     r26 = r24.current;
 1473255:                                     if(!(r26 != r21)) { _fun38166_ip = 411; continue _fun38166 }
 1473256: case 370:
 1473257:                                     r27 = _closure2_slot1;
 1473258:                                     r25 = r26.animateToRegion;
 1473259:                                     r24 = {'latitude': null, 'longitude': null, 'latitudeDelta': 0.02, 'longitudeDelta': 0.02};
 1473260:                                     r28 = _env_r27_slot4;
 1473261:                                     r24[0] = r28;
 1473262:                                     r27 = _env_r27_slot5;
 1473263:                                     r24[1] = r27;
 1473264:                                     r24 = r25.bind(r26)(r24);
 1473265: case 411:
 1473266:                                     _closure2_slot4 = r23;
 1473267:                                     _fun38166_ip = 783; continue _fun38166;
 1473268: case 420:
 1473269:                                     _closure2_slot4 = r23;
 1473270:                                     r2 = r7;
 1473271:                                     _closure2_slot6 = r7;
 1473272: case 431: // try_end2
 1473273:                                     r24 = {'value': null, 'done': true};
 1473274:                                     r24[0] = r0;
 1473275:                                     return r24;
 1473276: case 443: // try_start_3
 1473277:                                     r2 = r7;
 1473278:                                     _closure2_slot6 = r7;
 1473279:                                     throw r0;
 1473280: case 452:
 1473281:                                     if(!(r3 !== r5)) { _fun38166_ip = 528; continue _fun38166 }
 1473282: case 456:
 1473283:                                     if(!(r3 !== r4)) { _fun38166_ip = 505; continue _fun38166 }
 1473284: case 460:
 1473285:                                     r24 = _closure2_slot2;
 1473286:                                     r25 = _closure1_slot11;
 1473287:                                     r24 = r25.requestForegroundPermissionsAsync;
 1473288:                                     r25 = r24.bind(r25)();
 1473289:                                     _closure2_slot5 = r8;
 1473290:                                     r2 = r5;
 1473291:                                     _closure2_slot6 = r5;
 1473292: case 493: // try_end3
 1473293:                                     r24 = {'value': null, 'done': false};
 1473294:                                     r24[0] = r25;
 1473295:                                     return r24;
 1473296: case 505: // try_start_4
 1473297:                                     _closure2_slot4 = r23;
 1473298:                                     r2 = r7;
 1473299:                                     _closure2_slot6 = r7;
 1473300: case 516: // try_end4
 1473301:                                     r24 = {'value': null, 'done': true};
 1473302:                                     r24[0] = r0;
 1473303:                                     return r24;
 1473304: case 528: // try_start_5
 1473305:                                     r2 = r7;
 1473306:                                     _closure2_slot6 = r7;
 1473307:                                     throw r0;
 1473308: case 537:
 1473309:                                     if(!(r3 !== r5)) { _fun38166_ip = 706; continue _fun38166 }
 1473310: case 544:
 1473311:                                     if(!(r3 !== r4)) { _fun38166_ip = 683; continue _fun38166 }
 1473312: case 551:
 1473313:                                     r24 = _closure2_slot1;
 1473314:                                     r25 = r0.status;
 1473315:                                     _closure1_slot1 = r25;
 1473316:                                     r24 = _closure1_slot1;
 1473317:                                     if(!(r24 === r9)) { _fun38166_ip = 626; continue _fun38166 }
 1473318: case 572:
 1473319:                                     r24 = _closure2_slot1;
 1473320:                                     r25 = _closure2_slot2;
 1473321:                                     r26 = _closure1_slot11;
 1473322:                                     r25 = r26.geocodeAsync;
 1473323:                                     r24 = _closure1_slot0;
 1473324:                                     r25 = r25.bind(r26)(r24);
 1473325:                                     _closure2_slot5 = r10;
 1473326:                                     r2 = r5;
 1473327:                                     _closure2_slot6 = r5;
 1473328: case 614: // try_end5
 1473329:                                     r24 = {'value': null, 'done': false};
 1473330:                                     r24[0] = r25;
 1473331:                                     return r24;
 1473332: case 626: // try_start_6
 1473333:                                     r24 = _closure2_slot1;
 1473334:                                     r26 = r17.Promise;
 1473335:                                     r25 = Object.create(r26.prototype);
 1473336:                                     r30 = function(a0) { // Environment: r24
 1473337:                                         r1 = _closure1_slot1;
 1473338:                                         r5 = r1.Alert;
 1473339:                                         r4 = r5.alert;
 1473340:                                         r1 = {'text': 'OK', 'onPress': null};
 1473341:                                         r2 = a0;
 1473342:                                         r1[1] = r2;
 1473343:                                         r3 = new Array(1);
 1473344:                                         r3[0] = r1;
 1473345:                                         r2 = 'Location permission is required to search for places.';
 1473346:                                         r1 = 'Permission Required';
 1473347:                                         r1 = r4.bind(r5)(r1, r2, r3);
 1473348:                                         r0 = undefined;
 1473349:                                         return r0;
 1473350:                                     };
 1473351:                                     r31 = r25;
 1473352:                                     r24 = new r32[r26](r31, r30);
 1473353:                                     _closure2_slot5 = r7;
 1473354:                                     r2 = r5;
 1473355:                                     _closure2_slot6 = r5;
 1473356: case 667: // try_end6
 1473357:                                     r25 = r24 instanceof Object ? r24 : r25;
 1473358:                                     r24 = {'value': null, 'done': false};
 1473359:                                     r24[0] = r25;
 1473360:                                     return r24;
 1473361: case 683: // try_start_7
 1473362:                                     _closure2_slot4 = r23;
 1473363:                                     r2 = r7;
 1473364:                                     _closure2_slot6 = r7;
 1473365: case 694: // try_end7
 1473366:                                     r24 = {'value': null, 'done': true};
 1473367:                                     r24[0] = r0;
 1473368:                                     return r24;
 1473369: case 706: // try_start_8
 1473370:                                     r2 = r7;
 1473371:                                     _closure2_slot6 = r7;
 1473372:                                     throw r0;
 1473373: case 715:
 1473374:                                     r25 = _closure2_slot1;
 1473375:                                     r24 = _closure2_slot2;
 1473376:                                     r26 = _closure2_slot3;
 1473377:                                     r6 = r26;
 1473378:                                     _closure2_slot4 = r23;
 1473379:                                     _closure1_slot6 = r26;
 1473380:                                     r27 = r17.console;
 1473381:                                     r26 = r27.log;
 1473382:                                     r25 = _closure1_slot6;
 1473383:                                     r25 = r26.bind(r27)(r13, r25);
 1473384:                                     r24 = _closure1_slot1;
 1473385:                                     r25 = r24.Alert;
 1473386:                                     r24 = r25.alert;
 1473387:                                     r24 = r24.bind(r25)(r11, r12);
 1473388: case 783:
 1473389:                                     r2 = r7;
 1473390:                                     _closure2_slot6 = r7;
 1473391: case 790: // try_end8
 1473392:                                     r24 = {'value': undefined, 'done': true};
 1473393:                                     return r24;
 1473394: case 798: // try_start_9
 1473395:                                     var _closure2_slot2 = r15;
 1473396:                                     var _closure2_slot1 = r24;
 1473397:                                     r26 = _closure2_slot0;
 1473398:                                     var _closure2_slot0 = r26;
 1473399:                                     var _closure2_slot1 = r22;
 1473400:                                     var _closure2_slot2 = r22;
 1473401:                                     var _closure2_slot3 = r22;
 1473402:                                     var _closure2_slot4 = r22;
 1473403:                                     var _closure2_slot5 = r22;
 1473404:                                     if(!r26) { _fun38166_ip = 856; continue _fun38166 }
 1473405: case 844:
 1473406:                                     r25 = r26.trim;
 1473407:                                     r25 = r25.bind(r26)();
 1473408:                                     if(r25) { _fun38166_ip = 871; continue _fun38166 }
 1473409: case 856:
 1473410:                                     r2 = r7;
 1473411:                                     _closure2_slot6 = r7;
 1473412: case 863: // try_end9
 1473413:                                     r25 = {'value': undefined, 'done': true};
 1473414:                                     return r25;
 1473415: case 871: // try_start_10
 1473416:                                     r25 = r26.trim;
 1473417:                                     r26 = r25.bind(r26)();
 1473418:                                     _closure2_slot0 = r26;
 1473419:                                     r25 = r26.match;
 1473420:                                     r24 = /^(-?\d+\.?\d*)\s*,\s*(-?\d+\.?\d*)$/;
 1473421:                                     r24 = r25.bind(r26)(r24);
 1473422:                                     if(!r24) { _fun38166_ip = 957; continue _fun38166 }
 1473423: case 911:
 1473424:                                     r26 = r17.parseFloat;
 1473425:                                     r25 = r24[r1];
 1473426:                                     r28 = r26.bind(r22)(r25);
 1473427:                                     r25 = r17.parseFloat;
 1473428:                                     r24 = r24[r2];
 1473429:                                     r27 = r25.bind(r22)(r24);
 1473430:                                     if(!(r28 >= r16)) { _fun38166_ip = 957; continue _fun38166 }
 1473431: case 945:
 1473432:                                     if(!(r28 <= r18)) { _fun38166_ip = 957; continue _fun38166 }
 1473433: case 949:
 1473434:                                     if(!(r27 >= r19)) { _fun38166_ip = 957; continue _fun38166 }
 1473435: case 953:
 1473436:                                     if(!(!(r27 <= r20))) { _fun38166_ip = 998; continue _fun38166 }
 1473437: case 957:
 1473438:                                     _closure2_slot4 = r5;
 1473439:                                     r25 = _closure1_slot11;
 1473440:                                     r24 = r25.getForegroundPermissionsAsync;
 1473441:                                     r25 = r24.bind(r25)();
 1473442:                                     _closure2_slot5 = r4;
 1473443:                                     r2 = r5;
 1473444:                                     _closure2_slot6 = r5;
 1473445: case 986: // try_end10
 1473446:                                     r24 = {'value': null, 'done': false};
 1473447:                                     r24[0] = r25;
 1473448:                                     return r24;
 1473449: case 998: // try_start_11
 1473450:                                     r24 = _closure1_slot9;
 1473451:                                     r24 = r24.bind(r22)(r28);
 1473452:                                     r24 = _closure1_slot7;
 1473453:                                     r24 = r24.bind(r22)(r27);
 1473454:                                     r24 = _closure1_slot3;
 1473455:                                     r26 = r24.current;
 1473456:                                     if(!(r26 != r21)) { _fun38166_ip = 1058; continue _fun38166 }
 1473457: case 1029:
 1473458:                                     r25 = r26.animateToRegion;
 1473459:                                     r24 = {'latitude': null, 'longitude': null, 'latitudeDelta': 0.02, 'longitudeDelta': 0.02};
 1473460:                                     r24[0] = r28;
 1473461:                                     r24[1] = r27;
 1473462:                                     r24 = r25.bind(r26)(r24);
 1473463: case 1058:
 1473464:                                     r2 = r7;
 1473465:                                     _closure2_slot6 = r7;
 1473466: case 1065: // try_end11
 1473467:                                     r24 = {'value': undefined, 'done': true};
 1473468:                                     return r24;
 1473469: case 1073: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11
 1473470:                                     CatchBlockStart(arg_register=24);
 1473471:                                     r6 = r24;
 1473472:                                     var _closure2_slot3 = r24;
 1473473:                                     r24 = _closure2_slot4;
 1473474:                                     if(!(r23 !== r24)) { _fun38166_ip = 1099; continue _fun38166 }
 1473475: case 1090:
 1473476:                                     _closure2_slot5 = r5;
 1473477:                                     _fun38166_ip = 97; continue _fun38166;
 1473478: case 1099:
 1473479:                                     r2 = r7;
 1473480:                                     _closure2_slot6 = r7;
 1473481:                                     throw r6;
 1473482: case 1108:
 1473483:                                     if(!(r3 !== r5)) { _fun38166_ip = 1136; continue _fun38166 }
 1473484: case 1112:
 1473485:                                     if(!(r3 !== r4)) { _fun38166_ip = 1124; continue _fun38166 }
 1473486: case 1116:
 1473487:                                     r3 = {'value': undefined, 'done': true};
 1473488:                                     return r3;
 1473489: case 1124:
 1473490:                                     r3 = {'value': null, 'done': true};
 1473491:                                     r3[0] = r0;
 1473492:                                     return r3;
 1473493: case 1136:
 1473494:                                     throw r0;
 1473495: case 1138:
 1473496:                                     r0 = 3;
 1473497:                                     r2 = r0;
 1473498:                                     _closure2_slot6 = r0;
 1473499:                                     r30 = 'Generator functions may not be called on executing generators';
 1473500:                                     r0 = throwTypeError(r31);
 1473501:                                 }
 1473502:                             };
 1473503:                             return r1;
 1473504:                         };
 1473505:                         r1 = this;
 1473506:                         r2 = r3.bind(r0)(r2, r1, r4);
 1473507:                         return r2;
 1473508:                     };
 1473509:                     _closure1_slot19 = r15;
 1473510:                     r19 = r14.default;
 1473511:                     r18 = r19.useLayoutEffect;
 1473512:                     r16 = new Array(3);
 1473513:                     r16[0] = r17;
 1473514:                     r16[1] = r23;
 1473515:                     r16[2] = r31;
 1473516:                     r15 = function() { // Environment: r25
 1473517:                         _fun30514: for(var _fun30514_ip = 0; ; ) switch(_fun30514_ip) {
 1473518: case 0:
 1473519:                             r2 = _closure1_slot13;
 1473520:                             r1 = 'circle';
 1473521:                             if(!(r2 !== r1)) { _fun30514_ip = 38; continue _fun30514 }
 1473522: case 15:
 1473523:                             r3 = _closure1_slot0;
 1473524:                             r2 = r3.setOptions;
 1473525:                             r1 = {'headerRight': undefined};
 1473526:                             r1 = r2.bind(r3)(r1);
 1473527:                             _fun30514_ip = 68; continue _fun30514;
 1473528: case 38:
 1473529:                             r3 = _closure1_slot0;
 1473530:                             r2 = r3.setOptions;
 1473531:                             r1 = {'headerRight': null};
 1473532:                             r4 = function() { // Original name: headerRight, environment: r4
 1473533:                                 r5 = _closure0_slot14;
 1473534:                                 r3 = r5.jsx;
 1473535:                                 r1 = _closure0_slot1;
 1473536:                                 r2 = r1.TouchableOpacity;
 1473537:                                 r1 = {'style': null, 'onPress': null, 'children': null};
 1473538:                                 r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1473539:                                 r1[0] = r6;
 1473540:                                 r6 = function() { // Original name: onPress, environment: r7
 1473541:                                     r2 = _closure1_slot17;
 1473542:                                     r0 = true;
 1473543:                                     r1 = undefined;
 1473544:                                     r2 = r2.bind(r1)(r0);
 1473545:                                     return r2;
 1473546:                                 };
 1473547:                                 r1[1] = r6;
 1473548:                                 r6 = r5.jsx;
 1473549:                                 r4 = _closure0_slot7;
 1473550:                                 r5 = r4.default;
 1473551:                                 r4 = {'name': 'search', 'color': null, 'size': 20};
 1473552:                                 r7 = _closure1_slot2;
 1473553:                                 r4[1] = r7;
 1473554:                                 r0 = undefined;
 1473555:                                 r4 = r6.bind(r0)(r5, r4);
 1473556:                                 r1[2] = r4;
 1473557:                                 r1 = r3.bind(r0)(r2, r1);
 1473558:                                 return r1;
 1473559:                             };
 1473560:                             r1[0] = r4;
 1473561:                             r1 = r2.bind(r3)(r1);
 1473562: case 68:
 1473563:                             r0 = undefined;
 1473564:                             return r0;
 1473565:                         }
 1473566:                     };
 1473567:                     r15 = r18.bind(r19)(r15, r16);
 1473568:                     r15 = 'polygon';
 1473569:                     r21 = r23 === r15;
 1473570:                     r11 = r21;
 1473571:                     if(!r21) { _fun21813_ip = 1060; continue _fun21813 }
 1473572: case 1048:
 1473573:                     r15 = r30.length;
 1473574:                     r4 = 3;
 1473575:                     r11 = r15 < r4;
 1473576: case 1060:
 1473577:                     _closure1_slot20 = r11;
 1473578:                     r20 = _closure0_slot8;
 1473579:                     r18 = r20.usePreventBackIfChanges;
 1473580:                     r60 = 'A polygon requires at least 3 vertices. Discard and go back?';
 1473581:                     r61 = 'Incomplete Polygon';
 1473582:                     r64 = undefined;
 1473583:                     r63 = r17;
 1473584:                     r62 = r11;
 1473585:                     r15 = r65[r18](r64, r63, r62, r61, r60);
 1473586:                     r16 = r14.default;
 1473587:                     r15 = r16.useEffect;
 1473588:                     r14 = new Array(8);
 1473589:                     r14[0] = r17;
 1473590:                     r14[1] = r32;
 1473591:                     r14[2] = r35;
 1473592:                     r14[3] = r36;
 1473593:                     r14[4] = r13;
 1473594:                     r14[5] = r23;
 1473595:                     r14[6] = r30;
 1473596:                     r14[7] = r11;
 1473597:                     r13 = function() { // Environment: r25
 1473598:                         r3 = _closure1_slot0;
 1473599:                         r2 = r3.addListener;
 1473600:                         r1 = 'beforeRemove';
 1473601:                         r0 = function(a0) { // Environment: r0
 1473602:                             _fun36028: for(var _fun36028_ip = 0; ; ) switch(_fun36028_ip) {
 1473603: case 0:
 1473604:                                 r1 = a0;
 1473605:                                 r1 = r1.data;
 1473606:                                 r1 = r1.action;
 1473607:                                 r2 = r1.type;
 1473608:                                 r1 = 'RESET';
 1473609:                                 if(!(r2 !== r1)) { _fun36028_ip = 125; continue _fun36028 }
 1473610: case 27:
 1473611:                                 r0 = _closure1_slot20;
 1473612:                                 if(r0) { _fun36028_ip = 121; continue _fun36028 }
 1473613: case 37:
 1473614:                                 r2 = _closure1_slot13;
 1473615:                                 r1 = 'polygon';
 1473616:                                 if(!(r2 !== r1)) { _fun36028_ip = 92; continue _fun36028 }
 1473617: case 49:
 1473618:                                 r2 = _closure1_slot18;
 1473619:                                 r1 = {'longitude': null, 'latitude': null, 'radius': null};
 1473620:                                 r4 = _closure1_slot6;
 1473621:                                 r1[0] = r4;
 1473622:                                 r4 = _closure1_slot8;
 1473623:                                 r1[1] = r4;
 1473624:                                 r4 = _closure1_slot10;
 1473625:                                 r1[2] = r4;
 1473626:                                 r0 = undefined;
 1473627:                                 r1 = r2.bind(r0)(r1);
 1473628:                                 _fun36028_ip = 117; continue _fun36028;
 1473629: case 92:
 1473630:                                 r2 = _closure1_slot18;
 1473631:                                 r1 = {'polygon': null};
 1473632:                                 r3 = _closure1_slot15;
 1473633:                                 r1[0] = r3;
 1473634:                                 r0 = undefined;
 1473635:                                 r1 = r2.bind(r0)(r1);
 1473636: case 117:
 1473637:                                 r0 = undefined;
 1473638:                                 return r0;
 1473639: case 121:
 1473640:                                 r0 = undefined;
 1473641:                                 return r0;
 1473642: case 125:
 1473643:                                 r0 = undefined;
 1473644:                                 return r0;
 1473645:                             }
 1473646:                         };
 1473647:                         r0 = r2.bind(r3)(r1, r0);
 1473648:                         return r0;
 1473649:                     };
 1473650:                     r13 = r15.bind(r16)(r13, r14);
 1473651:                     r13 = function(a0, a1) { // Original name: handleVertexDrag, environment: r25
 1473652:                     };
 1473653:                     _closure1_slot21 = r13;
 1473654:                     r28 = _closure0_slot14;
 1473655:                     r15 = r28.jsxs;
 1473656:                     r17 = _closure0_slot1;
 1473657:                     r14 = r17.View;
 1473658:                     r13 = {'style': null, 'children': null};
 1473659:                     r16 = {'flex': 1, 'alignItems': 'center', 'backgroundColor': 'white'};
 1473660:                     r13[0] = r16;
 1473661:                     r19 = r28.jsx;
 1473662:                     r16 = _closure0_slot12;
 1473663:                     r18 = r16.Prompt;
 1473664:                     r16 = {'title': 'Search Location', 'message': 'Enter coordinates or an address', 'isVisible': null, 'setDialog': null, 'onSubmit': null, 'primaryColor': null};
 1473665:                     r16[2] = r34;
 1473666:                     r16[3] = r22;
 1473667:                     r22 = function(a0) { // Original name: onSubmit, environment: r25
 1473668:                         r2 = _closure1_slot19;
 1473669:                         r0 = undefined;
 1473670:                         r1 = a0;
 1473671:                         r1 = r2.bind(r0)(r1);
 1473672:                         return r1;
 1473673:                     };
 1473674:                     r16[4] = r22;
 1473675:                     r16[5] = r31;
 1473676:                     r18 = r19.bind(r8)(r18, r16);
 1473677:                     r16 = new Array(4);
 1473678:                     r16[0] = r18;
 1473679:                     r34 = r28.jsxs;
 1473680:                     r19 = r17.View;
 1473681:                     r18 = {'style': null, 'children': null};
 1473682:                     r22 = {};
 1473683:                     r63 = r22;
 1473684:                     r62 = r33;
 1473685:                     r33 = copyDataProperties(r64, r63);
 1473686:                     r43 = 'center';
 1473687:                     r22['alignItems'] = r43;
 1473688:                     r18[0] = r22;
 1473689:                     r39 = r28.jsx;
 1473690:                     r38 = r17.Text;
 1473691:                     r33 = {'style': null, 'children': null};
 1473692:                     r22 = {};
 1473693:                     r54 = _closure0_slot19;
 1473694:                     r62 = r54.title;
 1473695:                     r63 = r22;
 1473696:                     r40 = copyDataProperties(r64, r63);
 1473697:                     r22['color'] = r31;
 1473698:                     r22['marginTop'] = r2;
 1473699:                     r33[0] = r22;
 1473700:                     r1 = 0;
 1473701:                     r11 = r32 >= r1;
 1473702:                     r48 = 'S';
 1473703:                     if(!r11) { _fun21813_ip = 1367; continue _fun21813 }
 1473704: case 1363:
 1473705:                     r48 = 'N';
 1473706: case 1367:
 1473707:                     r11 = r35 >= r1;
 1473708:                     r47 = 'W';
 1473709:                     if(!r11) { _fun21813_ip = 1382; continue _fun21813 }
 1473710: case 1378:
 1473711:                     r47 = 'E';
 1473712: case 1382:
 1473713:                     r22 = global;
 1473714:                     r42 = r22.Math;
 1473715:                     r40 = r42.abs;
 1473716:                     r42 = r40.bind(r42)(r32);
 1473717:                     r40 = r42.toFixed;
 1473718:                     r4 = 4;
 1473719:                     r46 = r40.bind(r42)(r4);
 1473720:                     r42 = r22.Math;
 1473721:                     r40 = r42.abs;
 1473722:                     r42 = r40.bind(r42)(r35);
 1473723:                     r40 = r42.toFixed;
 1473724:                     r59 = r40.bind(r42)(r4);
 1473725:                     r40 = r22.HermesInternal;
 1473726:                     r44 = r40.concat;
 1473727:                     r42 = '° ';
 1473728:                     r60 = ', ';
 1473729:                     r56 = '';
 1473730:                     r64 = r56;
 1473731:                     r63 = r46;
 1473732:                     r62 = r42;
 1473733:                     r61 = r48;
 1473734:                     r58 = r42;
 1473735:                     r57 = r47;
 1473736:                     r40 = r65[r44](r64, r63, r62, r61, r60, r59, r58, r57);
 1473737:                     r33[1] = r40;
 1473738:                     r33 = r39.bind(r8)(r38, r33);
 1473739:                     r38 = new Array(5);
 1473740:                     r38[0] = r33;
 1473741:                     r40 = r28.jsx;
 1473742:                     r39 = r17.Text;
 1473743:                     r33 = {'style': null, 'children': null};
 1473744:                     r42 = {};
 1473745:                     r62 = r54.infoTextStyle;
 1473746:                     r63 = r42;
 1473747:                     r44 = copyDataProperties(r64, r63);
 1473748:                     r53 = _closure0_slot2;
 1473749:                     r44 = r53.default;
 1473750:                     r44 = r44.grey3;
 1473751:                     r42['color'] = r44;
 1473752:                     r4 = 10;
 1473753:                     r42['marginVertical'] = r4;
 1473754:                     r42['textAlign'] = r43;
 1473755:                     r33[0] = r42;
 1473756:                     r23 = r23 === r41;
 1473757:                     r41 = 'Pan and zoom to select a location\nAdjust slider to select radius';
 1473758:                     if(r23) { _fun21813_ip = 1639; continue _fun21813 }
 1473759: case 1587:
 1473760:                     r42 = r30.length;
 1473761:                     r4 = 3;
 1473762:                     r11 = r42 < r4;
 1473763:                     r42 = 'Tap map to place at least 3 vertices';
 1473764:                     if(r11) { _fun21813_ip = 1636; continue _fun21813 }
 1473765: case 1606:
 1473766:                     r46 = r30.length;
 1473767:                     r43 = r22.HermesInternal;
 1473768:                     r45 = r43.concat;
 1473769:                     r44 = ' placed)';
 1473770:                     r43 = 'Tap map to place vertices (';
 1473771:                     r42 = r45.bind(r43)(r46, r44);
 1473772: case 1636:
 1473773:                     r41 = r42;
 1473774: case 1639:
 1473775:                     r33[1] = r41;
 1473776:                     r33 = r40.bind(r8)(r39, r33);
 1473777:                     r38[1] = r33;
 1473778:                     r41 = r28.jsx;
 1473779:                     r33 = _closure0_slot10;
 1473780:                     r40 = r33.ScrollableSegmentedControl;
 1473781:                     r39 = {'values': null, 'selectedIndex': null, 'onChange': null, 'style': null, 'accentColor': null};
 1473782:                     r42 = ['Circle', 'Polygon'];
 1473783:                     r39[0] = r42;
 1473784:                     r5 = 1;
 1473785:                     r4 = r5;
 1473786:                     if(!r23) { _fun21813_ip = 1699; continue _fun21813 }
 1473787: case 1697:
 1473788:                     r4 = 0;
 1473789: case 1699:
 1473790:                     r39[1] = r4;
 1473791:                     r42 = function(a0) { // Original name: onChange, environment: r25
 1473792:                         _fun30519: for(var _fun30519_ip = 0; ; ) switch(_fun30519_ip) {
 1473793: case 0:
 1473794:                             r5 = 'polygon';
 1473795:                             r0 = 0;
 1473796:                             r2 = a0;
 1473797:                             r4 = r5;
 1473798:                             if(!(r2 === r0)) { _fun30519_ip = 20; continue _fun30519 }
 1473799: case 16:
 1473800:                             r4 = 'circle';
 1473801: case 20:
 1473802:                             r2 = 'circle';
 1473803:                             if(!(r4 === r2)) { _fun30519_ip = 52; continue _fun30519 }
 1473804: case 31:
 1473805:                             r2 = _closure1_slot13;
 1473806:                             if(!(r2 === r5)) { _fun30519_ip = 52; continue _fun30519 }
 1473807: case 39:
 1473808:                             r2 = _closure1_slot15;
 1473809:                             r2 = r2.length;
 1473810:                             if(!(!(r2 > r0))) { _fun30519_ip = 65; continue _fun30519 }
 1473811: case 52:
 1473812:                             r2 = _closure1_slot14;
 1473813:                             r1 = undefined;
 1473814:                             r2 = r2.bind(r1)(r4);
 1473815:                             _fun30519_ip = 138; continue _fun30519;
 1473816: case 65:
 1473817:                             r2 = _closure0_slot1;
 1473818:                             r6 = r2.Alert;
 1473819:                             r5 = r6.alert;
 1473820:                             r4 = new Array(2);
 1473821:                             r2 = {'text': 'Cancel', 'style': 'cancel'};
 1473822:                             r4[0] = r2;
 1473823:                             r2 = {'text': 'Discard', 'style': 'destructive', 'onPress': null};
 1473824:                             r3 = function() { // Original name: onPress, environment: r3
 1473825:                                 r3 = _closure1_slot16;
 1473826:                                 r0 = undefined;
 1473827:                                 r2 = new Array(0);
 1473828:                                 r2 = r3.bind(r0)(r2);
 1473829:                                 r2 = _closure1_slot14;
~~~

### RulesEditorScreen — source lines 1526596–1527147

~~~text
 1526588:                     r1 = global;
 1526589:                     r1 = r1.String;
 1526590:                     r0 = undefined;
 1526591:                     r1 = r1.bind(r0)(r2);
 1526592:                     return r1;
 1526593:                 }
 1526594:             };
 1526595:             var _closure0_slot33 = r3;
 1526596:             r3 = function(a0) { // Original name: RulesEditorScreen, environment: r2
 1526597:                 _fun22617: for(var _fun22617_ip = 0; ; ) switch(_fun22617_ip) {
 1526598: case 0:
 1526599:                     r4 = a0;
 1526600:                     r14 = r4.navigation;
 1526601:                     var _closure1_slot0 = r14;
 1526602:                     r8 = r4.route;
 1526603:                     r2 = undefined;
 1526604:                     var _closure1_slot1 = r2;
 1526605:                     var _closure1_slot2 = r2;
 1526606:                     var _closure1_slot3 = r2;
 1526607:                     var _closure1_slot4 = r2;
 1526608:                     var _closure1_slot5 = r2;
 1526609:                     var _closure1_slot6 = r2;
 1526610:                     var _closure1_slot7 = r2;
 1526611:                     var _closure1_slot8 = r2;
 1526612:                     r4 = _closure0_slot11;
 1526613:                     r5 = r4.useStore;
 1526614:                     r5 = r5.bind(r2)();
 1526615:                     r9 = r5;
 1526616:                     r7 = r9[Symbol.iterator];
 1526617:                     r9 = r7().next;
 1526618:                     r5 = r9;
 1526619:                     r6 = r5().value;
 1526620:                     r5 = r7;
 1526621:                     r1 = r5 === r2;
 1526622:                     r5 = undefined;
 1526623:                     if(r1) { _fun22617_ip = 100; continue _fun22617 }
 1526624: case 97:
 1526625:                     r5 = r6;
 1526626: case 100:
 1526627:                     _closure1_slot1 = r5;
 1526628:                     r6 = undefined;
 1526629:                     if(r1) { _fun22617_ip = 134; continue _fun22617 }
 1526630: case 109:
 1526631:                     r9 = r9().value;
 1526632:                     r10 = r7;
 1526633:                     r3 = r10 === r2;
 1526634:                     r6 = undefined;
 1526635:                     r1 = r3;
 1526636:                     if(r3) { _fun22617_ip = 134; continue _fun22617 }
 1526637: case 128:
 1526638:                     r6 = r9;
 1526639:                     r1 = r3;
 1526640: case 134:
 1526641:                     _closure1_slot2 = r6;
 1526642:                     if(r1) { _fun22617_ip = 144; continue _fun22617 }
 1526643: case 141:
 1526644:                     r7.return();
 1526645: case 144:
 1526646:                     r7 = _closure0_slot0;
 1526647:                     r7 = r7.useActionSheet;
 1526648:                     r7 = r7.bind(r2)();
 1526649:                     r7 = r7.showActionSheetWithOptions;
 1526650:                     _closure1_slot3 = r7;
 1526651:                     r7 = _closure0_slot3;
 1526652:                     r11 = r7.default;
 1526653:                     r10 = r11.useState;
 1526654:                     r9 = function() { // Environment: r27
 1526655:                         r2 = _closure0_slot11;
 1526656:                         r3 = r2.getRules;
 1526657:                         r2 = _closure1_slot1;
 1526658:                         r0 = undefined;
 1526659:                         r3 = r3.bind(r0)(r2);
 1526660:                         r2 = r3.map;
 1526661:                         r1 = function(a0) { // Environment: r1
 1526662:                             r1 = a0;
 1526663:                             r0 = {};
 1526664:                             r5 = r0;
 1526665:                             r4 = r1;
 1526666:                             r2 = copyDataProperties(r6, r5);
 1526667:                             r3 = r1.if;
 1526668:                             r2 = r3.map;
 1526669:                             r1 = function(a0) { // Environment: r1
 1526670:                                 _fun36191: for(var _fun36191_ip = 0; ; ) switch(_fun36191_ip) {
 1526671: case 0:
 1526672:                                     r4 = a0;
 1526673:                                     r3 = r4.type;
 1526674:                                     r2 = 'mqtt';
 1526675:                                     r1 = r4;
 1526676:                                     if(!(r3 === r2)) { _fun36191_ip = 68; continue _fun36191 }
 1526677: case 19:
 1526678:                                     r2 = r4.messageWindow;
 1526679:                                     r0 = undefined;
 1526680:                                     r1 = r4;
 1526681:                                     if(!(r2 === r0)) { _fun36191_ip = 68; continue _fun36191 }
 1526682: case 34:
 1526683:                                     r2 = {};
 1526684:                                     r6 = r2;
 1526685:                                     r5 = r4;
 1526686:                                     r4 = copyDataProperties(r7, r6);
 1526687:                                     r3 = _closure0_slot13;
 1526688:                                     r3 = r3.MQTT_WITHIN_30_S_OF_RECEIPT;
 1526689:                                     r2['messageWindow'] = r3;
 1526690:                                     r1 = r2;
 1526691: case 68:
 1526692:                                     return r1;
 1526693:                                 }
 1526694:                             };
 1526695:                             r1 = r2.bind(r3)(r1);
 1526696:                             r0['if'] = r1;
 1526697:                             return r0;
 1526698:                         };
 1526699:                         r1 = r2.bind(r3)(r1);
 1526700:                         return r1;
 1526701:                     };
 1526702:                     r11 = r10.bind(r11)(r9);
 1526703:                     r10 = r11;
 1526704:                     r9 = r10[Symbol.iterator];
 1526705:                     r10 = r9().next;
 1526706:                     r11 = r10;
 1526707:                     r11 = r11().value;
 1526708:                     r12 = r9;
 1526709:                     r1 = r12 === r2;
 1526710:                     r28 = undefined;
 1526711:                     if(r1) { _fun22617_ip = 220; continue _fun22617 }
 1526712: case 217:
 1526713:                     r28 = r11;
 1526714: case 220:
 1526715:                     _closure1_slot4 = r28;
 1526716:                     r23 = undefined;
 1526717:                     if(r1) { _fun22617_ip = 254; continue _fun22617 }
 1526718: case 229:
 1526719:                     r10 = r10().value;
 1526720:                     r11 = r9;
 1526721:                     r3 = r11 === r2;
 1526722:                     r23 = undefined;
 1526723:                     r1 = r3;
 1526724:                     if(r3) { _fun22617_ip = 254; continue _fun22617 }
 1526725: case 248:
 1526726:                     r23 = r10;
 1526727:                     r1 = r3;
 1526728: case 254:
 1526729:                     _closure1_slot5 = r23;
 1526730:                     if(r1) { _fun22617_ip = 264; continue _fun22617 }
 1526731: case 261:
 1526732:                     r9.return();
 1526733: case 264:
 1526734:                     r11 = r7.default;
 1526735:                     r10 = r11.useState;
 1526736:                     r9 = r4.getRulesEnabled;
 1526737:                     r9 = r9.bind(r2)(r5);
 1526738:                     r11 = r10.bind(r11)(r9);
 1526739:                     r10 = r11;
 1526740:                     r9 = r10[Symbol.iterator];
 1526741:                     r10 = r9().next;
 1526742:                     r11 = r10;
 1526743:                     r11 = r11().value;
 1526744:                     r12 = r9;
 1526745:                     r1 = r12 === r2;
 1526746:                     r21 = undefined;
 1526747:                     if(r1) { _fun22617_ip = 318; continue _fun22617 }
 1526748: case 315:
 1526749:                     r21 = r11;
 1526750: case 318:
 1526751:                     _closure1_slot6 = r21;
 1526752:                     r15 = undefined;
 1526753:                     if(r1) { _fun22617_ip = 352; continue _fun22617 }
 1526754: case 327:
 1526755:                     r10 = r10().value;
 1526756:                     r11 = r9;
 1526757:                     r3 = r11 === r2;
 1526758:                     r15 = undefined;
 1526759:                     r1 = r3;
 1526760:                     if(r3) { _fun22617_ip = 352; continue _fun22617 }
 1526761: case 346:
 1526762:                     r15 = r10;
 1526763:                     r1 = r3;
 1526764: case 352:
 1526765:                     if(r1) { _fun22617_ip = 358; continue _fun22617 }
 1526766: case 355:
 1526767:                     r9.return();
 1526768: case 358:
 1526769:                     r8 = r8.params;
 1526770:                     r16 = r8.hintTitle;
 1526771:                     r13 = r8.hintMessage;
 1526772:                     r19 = r8.isInStudy;
 1526773:                     _closure1_slot7 = r19;
 1526774:                     r11 = r7.default;
 1526775:                     r10 = r11.useMemo;
 1526776:                     r9 = new Array(4);
 1526777:                     r9[0] = r28;
 1526778:                     r9[1] = r5;
 1526779:                     r9[2] = r14;
 1526780:                     r9[3] = r19;
 1526781:                     r8 = function() { // Environment: r27
 1526782:                         _fun30933: for(var _fun30933_ip = 0; ; ) switch(_fun30933_ip) {
 1526783: case 0:
 1526784:                             r6 = _closure1_slot4;
 1526785:                             r4 = _closure1_slot5;
 1526786:                             r9 = _closure1_slot1;
 1526787:                             r8 = _closure1_slot0;
 1526788:                             r5 = _closure1_slot7;
 1526789:                             r7 = r6.length;
 1526790:                             r0 = _closure0_slot19;
 1526791:                             if(!(r7 >= r0)) { _fun30933_ip = 102; continue _fun30933 }
 1526792: case 39:
 1526793:                             r7 = _closure0_slot4;
 1526794:                             r12 = r7.Alert;
 1526795:                             r11 = r12.alert;
 1526796:                             r7 = global;
 1526797:                             r7 = r7.HermesInternal;
 1526798:                             r13 = r7.concat;
 1526799:                             r10 = '.';
 1526800:                             r7 = 'Maximum number of rules is ';
 1526801:                             r10 = r13.bind(r7)(r0, r10);
 1526802:                             r7 = 'Maximum Rules Reached';
 1526803:                             r7 = r11.bind(r12)(r7, r10);
 1526804:                             r0 = undefined;
 1526805:                             r7 = function(a0) { // Environment: r3
 1526806:                                 r3 = a0;
 1526807:                                 r2 = r3.slice;
 1526808:                                 r1 = _closure0_slot19;
 1526809:                                 r0 = 0;
 1526810:                                 r2 = r2.bind(r3)(r0, r1);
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
 1526853:                         }
 1526854:                     };
 1526855:                     r8 = r10.bind(r11)(r8, r9);
 1526856:                     r11 = r7.default;
 1526857:                     r10 = r11.useMemo;
 1526858:                     r9 = new Array(1);
 1526859:                     r9[0] = r28;
 1526860:                     r8 = function() { // Environment: r27
 1526861:                         _fun30934: for(var _fun30934_ip = 0; ; ) switch(_fun30934_ip) {
 1526862: case 0:
 1526863:                             r4 = _closure1_slot4;
 1526864:                             r0 = null;
 1526865:                             r0 = r4 == r0;
 1526866:                             r3 = false;
 1526867:                             if(r0) { _fun30934_ip = 100; continue _fun30934 }
 1526868: case 21:
 1526869:                             r1 = global;
 1526870:                             r6 = r1.Array;
 1526871:                             r5 = r6.isArray;
 1526872:                             r5 = r5.bind(r6)(r4);
 1526873:                             if(r5) { _fun30934_ip = 85; continue _fun30934 }
 1526874: case 42:
 1526875:                             r3 = true;
 1526876:                             if(!((typeof r4 === 'function' || r4 === null))) { _fun30934_ip = 100; continue _fun30934 }
 1526877: case 52:
 1526878:                             r5 = r1.Object;
 1526879:                             r1 = r5.values;
 1526880:                             r6 = r1.bind(r5)(r4);
 1526881:                             r5 = r6.every;
 1526882:                             r1 = _closure0_slot30;
 1526883:                             r3 = r5.bind(r6)(r1);
 1526884:                             _fun30934_ip = 100; continue _fun30934;
 1526885: case 85:
 1526886:                             r5 = r4.every;
 1526887:                             r1 = _closure0_slot30;
 1526888:                             r3 = r5.bind(r4)(r1);
 1526889: case 100:
 1526890:                             r1 = !r3;
 1526891:                             if(!r3) { _fun30934_ip = 120; continue _fun30934 }
 1526892: case 106:
 1526893:                             r3 = r4.some;
 1526894:                             r2 = _closure0_slot29;
 1526895:                             r1 = r3.bind(r4)(r2);
 1526896: case 120:
 1526897:                             return r1;
 1526898:                         }
 1526899:                     };
 1526900:                     r38 = r10.bind(r11)(r8, r9);
 1526901:                     r20 = _closure0_slot10;
 1526902:                     r10 = r20.usePreventBackIfChanges;
 1526903:                     r36 = 'Some rules are incomplete, either discard your changes or continue editing.';
 1526904:                     r37 = 'Invalid Rule';
 1526905:                     r40 = undefined;
 1526906:                     r39 = r14;
 1526907:                     r8 = r41[r10](r40, r39, r38, r37, r36);
 1526908:                     r9 = r7.default;
 1526909:                     r8 = r9.useEffect;
 1526910:                     r7 = new Array(4);
 1526911:                     r7[0] = r14;
 1526912:                     r7[1] = r28;
 1526913:                     r7[2] = r21;
 1526914:                     r7[3] = r6;
 1526915:                     r6 = function() { // Environment: r27
 1526916:                         r3 = _closure1_slot0;
 1526917:                         r2 = r3.addListener;
 1526918:                         r1 = 'beforeRemove';
 1526919:                         r0 = function(a0) { // Environment: r0
 1526920:                             _fun36192: for(var _fun36192_ip = 0; ; ) switch(_fun36192_ip) {
 1526921: case 0:
 1526922:                                 r1 = a0;
 1526923:                                 r1 = r1.data;
 1526924:                                 r1 = r1.action;
 1526925:                                 r2 = r1.type;
 1526926:                                 r1 = 'RESET';
 1526927:                                 if(!(r2 !== r1)) { _fun36192_ip = 170; continue _fun36192 }
 1526928: case 30:
 1526929:                                 r4 = _closure1_slot4;
 1526930:                                 r0 = null;
 1526931:                                 r0 = r4 == r0;
 1526932:                                 r3 = false;
 1526933:                                 if(r0) { _fun36192_ip = 130; continue _fun36192 }
 1526934: case 51:
 1526935:                                 r5 = global;
 1526936:                                 r7 = r5.Array;
 1526937:                                 r6 = r7.isArray;
 1526938:                                 r6 = r6.bind(r7)(r4);
 1526939:                                 if(r6) { _fun36192_ip = 115; continue _fun36192 }
 1526940: case 72:
 1526941:                                 r3 = true;
 1526942:                                 if(!((typeof r4 === 'function' || r4 === null))) { _fun36192_ip = 130; continue _fun36192 }
 1526943: case 82:
 1526944:                                 r6 = r5.Object;
 1526945:                                 r5 = r6.values;
 1526946:                                 r7 = r5.bind(r6)(r4);
 1526947:                                 r6 = r7.every;
 1526948:                                 r5 = _closure0_slot30;
 1526949:                                 r3 = r6.bind(r7)(r5);
 1526950:                                 _fun36192_ip = 130; continue _fun36192;
 1526951: case 115:
 1526952:                                 r6 = r4.every;
 1526953:                                 r5 = _closure0_slot30;
 1526954:                                 r3 = r6.bind(r4)(r5);
 1526955: case 130:
 1526956:                                 if(!r3) { _fun36192_ip = 166; continue _fun36192 }
 1526957: case 133:
 1526958:                                 r3 = r4.some;
 1526959:                                 r2 = _closure0_slot29;
 1526960:                                 r2 = r3.bind(r4)(r2);
 1526961:                                 if(r2) { _fun36192_ip = 166; continue _fun36192 }
 1526962: case 150:
 1526963:                                 r2 = _closure1_slot2;
 1526964:                                 r0 = undefined;
 1526965:                                 r1 = function(a0) { // Environment: r1
 1526966:                                     r2 = _closure0_slot11;
 1526967:                                     r5 = r2.setRules;
 1526968:                                     r4 = _closure1_slot4;
 1526969:                                     r0 = undefined;
 1526970:                                     r3 = a0;
 1526971:                                     r3 = r5.bind(r0)(r3, r4);
 1526972:                                     r2 = r2.setRulesEnabled;
 1526973:                                     r1 = _closure1_slot6;
 1526974:                                     r1 = r2.bind(r0)(r3, r1);
 1526975:                                     return r1;
 1526976:                                 };
 1526977:                                 r1 = r2.bind(r0)(r1);
 1526978: case 166:
 1526979:                                 r0 = undefined;
 1526980:                                 return r0;
 1526981: case 170:
 1526982:                                 r0 = undefined;
 1526983:                                 return r0;
 1526984:                             }
 1526985:                         };
 1526986:                         r0 = r2.bind(r3)(r1, r0);
 1526987:                         return r0;
 1526988:                     };
 1526989:                     r6 = r8.bind(r9)(r6, r7);
 1526990:                     r4 = r4.getAccentColor;
 1526991:                     r24 = r4.bind(r2)(r5);
 1526992:                     _closure1_slot8 = r24;
 1526993:                     r4 = _closure0_slot17;
 1526994:                     r4 = r4.useHorizontalSafePadding;
 1526995:                     r11 = r4.bind(r2)();
 1526996:                     r18 = _closure0_slot18;
 1526997:                     r6 = r18.jsxs;
 1526998:                     r4 = _closure0_slot4;
 1526999:                     r5 = r4.View;
 1527000:                     r4 = {'style': null, 'children': null};
 1527001:                     r7 = {'flex': 1, 'backgroundColor': null};
 1527002:                     r8 = _closure0_slot8;
 1527003:                     r8 = r8.default;
 1527004:                     r8 = r8.white;
 1527005:                     r7[1] = r8;
 1527006:                     r4[0] = r7;
 1527007:                     r9 = r20.renderIf;
 1527008:                     r8 = r16;
 1527009:                     if(!r8) { _fun22617_ip = 623; continue _fun22617 }
 1527010: case 620:
 1527011:                     r8 = r13;
 1527012: case 623:
 1527013:                     r26 = function(a0) { // Original name: renderItem, environment: r27
 1527014:                         _fun30936: for(var _fun30936_ip = 0; ; ) switch(_fun30936_ip) {
 1527015: case 0:
 1527016:                             r1 = a0;
 1527017:                             r12 = r1.item;
 1527018:                             r13 = r1.drag;
 1527019:                             r8 = r1.isActive;
 1527020:                             r11 = r1.getIndex;
 1527021:                             r7 = _closure0_slot18;
 1527022:                             r3 = r7.jsx;
 1527023:                             r9 = _closure0_slot5;
 1527024:                             r2 = r9.ScaleDecorator;
 1527025:                             r6 = r7.jsx;
 1527026:                             r4 = _closure0_slot4;
 1527027:                             r5 = r4.TouchableOpacity;
 1527028:                             r4 = {'onPress': null, 'onLongPress': null, 'delayLongPress': null, 'disabled': null, 'children': null};
 1527029:                             r0 = undefined;
 1527030:                             r14 = function() { // Original name: onPress
 1527031:                                 r0 = undefined;
 1527032:                                 return r0;
 1527033:                             };
 1527034:                             r4[0] = r14;
 1527035:                             r4[1] = r13;
 1527036:                             r9 = r9.DRAG_LONG_PRESS_DELAY_MS;
 1527037:                             r4[2] = r9;
 1527038:                             if(r8) { _fun30936_ip = 104; continue _fun30936 }
 1527039: case 100:
 1527040:                             r8 = _closure1_slot7;
 1527041: case 104:
 1527042:                             r4[3] = r8;
 1527043:                             r9 = r7.jsx;
 1527044:                             r8 = _closure0_slot28;
 1527045:                             r7 = {'item': null, 'ruleIndex': null, 'accentColor': null, 'showActionSheetWithOptions': null, 'setData': null, 'navigation': null, 'viewOnly': null};
 1527046:                             r7[0] = r12;
 1527047:                             r11 = r11.bind(r0)();
 1527048:                             r7[1] = r11;
 1527049:                             r11 = _closure1_slot6;
 1527050:                             if(r11) { _fun30936_ip = 158; continue _fun30936 }
 1527051: case 142:
 1527052:                             r1 = _closure0_slot8;
 1527053:                             r1 = r1.default;
 1527054:                             r11 = r1.grey3;
 1527055:                             _fun30936_ip = 162; continue _fun30936;
 1527056: case 158:
 1527057:                             r11 = _closure1_slot8;
 1527058: case 162:
 1527059:                             r1 = {'children': null};
 1527060:                             r7[2] = r11;
 1527061:                             r11 = _closure1_slot3;
 1527062:                             r7[3] = r11;
 1527063:                             r11 = _closure1_slot5;
 1527064:                             r7[4] = r11;
 1527065:                             r11 = _closure1_slot0;
 1527066:                             r7[5] = r11;
 1527067:                             r10 = _closure1_slot7;
 1527068:                             r7[6] = r10;
 1527069:                             r7 = r9.bind(r0)(r8, r7);
 1527070:                             r4[4] = r7;
 1527071:                             r4 = r6.bind(r0)(r5, r4);
 1527072:                             r1[0] = r4;
 1527073:                             r1 = r3.bind(r0)(r2, r1);
 1527074:                             return r1;
 1527075:                         }
 1527076:                     };
 1527077:                     r12 = r18.jsx;
 1527078:                     r10 = r20.HintBar;
 1527079:                     r7 = {'title': null, 'message': null, 'accentColor': null};
 1527080:                     r7[0] = r16;
 1527081:                     r7[1] = r13;
 1527082:                     r7[2] = r24;
 1527083:                     r7 = r12.bind(r2)(r10, r7);
 1527084:                     r8 = r9.bind(r2)(r8, r7);
 1527085:                     r7 = new Array(2);
 1527086:                     r7[0] = r8;
 1527087:                     r10 = r18.jsxs;
 1527088:                     r16 = _closure0_slot5;
 1527089:                     r9 = r16.NestableScrollContainer;
 1527090:                     r8 = {'contentContainerStyle': null, 'children': null};
 1527091:                     r8[0] = r11;
 1527092:                     r13 = r18.jsx;
 1527093:                     r12 = _closure0_slot37;
 1527094:                     r11 = {'isInStudy': null, 'accentColor': null, 'enabled': null, 'setEnabled': null, 'navigation': null, 'setData': null};
 1527095:                     r11[0] = r19;
 1527096:                     r11[1] = r24;
 1527097:                     r11[2] = r21;
 1527098:                     r11[3] = r15;
 1527099:                     r11[4] = r14;
 1527100:                     r11[5] = r23;
 1527101:                     r12 = r13.bind(r2)(r12, r11);
 1527102:                     r11 = new Array(3);
 1527103:                     r11[0] = r12;
 1527104:                     r13 = r20.renderIf;
 1527105:                     r14 = r28.length;
 1527106:                     r21 = r18.jsxs;
 1527107:                     r15 = r18.Fragment;
 1527108:                     r12 = {'children': null};
 1527109:                     r29 = r18.jsx;
 1527110:                     r25 = r20.ZeroState;
 1527111:                     r22 = {'title': 'No Rules', 'subtitle': 'Add a rule to get started, or view the Gallery for inspiration.', 'iconName': 'rocket', 'accentColor': null, 'additionalStyles': null};
 1527112:                     r22[3] = r24;
 1527113:                     r30 = {'marginTop': 50};
 1527114:                     r22[4] = r30;
 1527115:                     r22 = r29.bind(r2)(r25, r22);
 1527116:                     r25 = new Array(2);
 1527117:                     r25[0] = r22;
 1527118:                     r30 = r20.renderIf;
 1527119:                     r1 = !r19;
 1527120:                     r32 = r18.jsx;
 1527121:                     r31 = r18.Fragment;
 1527122:                     r29 = {'children': null};
 1527123:                     r34 = r18.jsx;
 1527124:                     r22 = _closure0_slot36;
 1527125:                     r33 = {'accentColor': null, 'additionalStyles': null, 'setData': null};
 1527126:                     r33[0] = r24;
 1527127:                     r35 = {'marginRight': 'auto', 'marginTop': 4294967211};
 1527128:                     r33[1] = r35;
 1527129:                     r33[2] = r23;
 1527130:                     r33 = r34.bind(r2)(r22, r33);
 1527131:                     r29[0] = r33;
 1527132:                     r29 = r32.bind(r2)(r31, r29);
 1527133:                     r29 = r30.bind(r2)(r1, r29);
 1527134:                     r25[1] = r29;
 1527135:                     r12[0] = r25;
 1527136:                     r12 = r21.bind(r2)(r15, r12);
 1527137:                     r0 = 0;
 1527138:                     r1 = r14 === r0;
 1527139:                     r12 = r13.bind(r2)(r1, r12);
 1527140:                     r11[1] = r12;
 1527141:                     r13 = r20.renderIf;
 1527142:                     r12 = r28.length;
 1527143:                     r1 = r12 > r0;
 1527144:                     r15 = r18.jsxs;
 1527145:                     r14 = r18.Fragment;
 1527146:                     r12 = {'children': null};
 1527147:                     r25 = r18.jsx;
~~~

### RuleTriggerScreen — source lines 1529106–1529422

~~~text
 1529098:     r7 = 3123;
 1529099:     r6 = [53, 295, 615, 1563, 1853, 2403, 230];
 1529100:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1529101:         _fun3130: for(var _fun3130_ip = 0; ; ) switch(_fun3130_ip) {
 1529102: case 0:
 1529103:             r3 = a1;
 1529104:             r8 = a5;
 1529105:             r1 = a6;
 1529106:             r4 = function(a0) { // Original name: RuleTriggerScreen, environment: r2
 1529107:                 _fun22634: for(var _fun22634_ip = 0; ; ) switch(_fun22634_ip) {
 1529108: case 0:
 1529109:                     r5 = a0;
 1529110:                     r9 = r5.navigation;
 1529111:                     var _closure1_slot0 = r9;
 1529112:                     r6 = r5.route;
 1529113:                     r1 = undefined;
 1529114:                     var _closure1_slot1 = r1;
 1529115:                     var _closure1_slot2 = r1;
 1529116:                     r5 = _closure0_slot3;
 1529117:                     r7 = r5.useStore;
 1529118:                     r10 = r7.bind(r1)();
 1529119:                     r7 = r10;
 1529120:                     r8 = r7[Symbol.iterator];
 1529121:                     r7 = r8().next;
 1529122:                     r10 = r7().value;
 1529123:                     r7 = r8;
 1529124:                     r2 = r7 === r1;
 1529125:                     r7 = undefined;
 1529126:                     if(r2) { _fun22634_ip = 76; continue _fun22634 }
 1529127: case 73:
 1529128:                     r7 = r10;
 1529129: case 76:
 1529130:                     if(r2) { _fun22634_ip = 82; continue _fun22634 }
 1529131: case 79:
 1529132:                     r8.return();
 1529133: case 82:
 1529134:                     r5 = r5.getAccentColor;
 1529135:                     r11 = r5.bind(r1)(r7);
 1529136:                     r5 = r6.params;
 1529137:                     r8 = r5.onChange;
 1529138:                     _closure1_slot1 = r8;
 1529139:                     r5 = _closure0_slot5;
 1529140:                     r5 = r5.useHorizontalSafePadding;
 1529141:                     r0 = 20;
 1529142:                     r10 = r5.bind(r1)(r0);
 1529143:                     r5 = _closure0_slot0;
 1529144:                     r12 = r5.default;
 1529145:                     r7 = r12.useState;
 1529146:                     r6 = r6.params;
 1529147:                     r13 = r6.triggerOnChange;
 1529148:                     r6 = 'Every Time';
 1529149:                     if(!r13) { _fun22634_ip = 162; continue _fun22634 }
 1529150: case 158:
 1529151:                     r6 = 'On Change';
 1529152: case 162:
 1529153:                     r12 = r7.bind(r12)(r6);
 1529154:                     r7 = r12;
 1529155:                     r6 = r7[Symbol.iterator];
 1529156:                     r7 = r6().next;
 1529157:                     r12 = r7;
 1529158:                     r12 = r12().value;
 1529159:                     r13 = r6;
 1529160:                     r2 = r13 === r1;
 1529161:                     r13 = undefined;
 1529162:                     if(r2) { _fun22634_ip = 195; continue _fun22634 }
 1529163: case 192:
 1529164:                     r13 = r12;
 1529165: case 195:
 1529166:                     _closure1_slot2 = r13;
 1529167:                     r12 = undefined;
 1529168:                     if(r2) { _fun22634_ip = 229; continue _fun22634 }
 1529169: case 204:
 1529170:                     r7 = r7().value;
 1529171:                     r15 = r6;
 1529172:                     r3 = r15 === r1;
 1529173:                     r12 = undefined;
 1529174:                     r2 = r3;
 1529175:                     if(r3) { _fun22634_ip = 229; continue _fun22634 }
 1529176: case 223:
 1529177:                     r12 = r7;
 1529178:                     r2 = r3;
 1529179: case 229:
 1529180:                     if(r2) { _fun22634_ip = 235; continue _fun22634 }
 1529181: case 232:
 1529182:                     r6.return();
 1529183: case 235:
 1529184:                     r7 = r5.default;
 1529185:                     r6 = r7.useEffect;
 1529186:                     r5 = new Array(3);
 1529187:                     r5[0] = r9;
 1529188:                     r5[1] = r13;
 1529189:                     r5[2] = r8;
 1529190:                     r4 = function() { // Environment: r4
 1529191:                         r3 = _closure1_slot0;
 1529192:                         r2 = r3.addListener;
 1529193:                         r1 = 'beforeRemove';
 1529194:                         r0 = function(a0) { // Environment: r0
 1529195:                             _fun36203: for(var _fun36203_ip = 0; ; ) switch(_fun36203_ip) {
 1529196: case 0:
 1529197:                                 r2 = a0;
 1529198:                                 r2 = r2.data;
 1529199:                                 r2 = r2.action;
 1529200:                                 r3 = r2.type;
 1529201:                                 r2 = 'RESET';
 1529202:                                 if(!(r3 !== r2)) { _fun36203_ip = 55; continue _fun36203 }
 1529203: case 27:
 1529204:                                 r2 = _closure1_slot1;
 1529205:                                 r4 = _closure1_slot2;
 1529206:                                 r0 = undefined;
 1529207:                                 r3 = 'On Change';
 1529208:                                 r1 = r4 === r3;
 1529209:                                 r2 = r2.bind(r0)(r1);
 1529210:                                 return r0;
 1529211: case 55:
 1529212:                                 r0 = undefined;
 1529213:                                 return r0;
 1529214:                             }
 1529215:                         };
 1529216:                         r0 = r2.bind(r3)(r1, r0);
 1529217:                         return r0;
 1529218:                     };
 1529219:                     r4 = r6.bind(r7)(r4, r5);
 1529220:                     r8 = _closure0_slot6;
 1529221:                     r6 = r8.jsxs;
 1529222:                     r7 = _closure0_slot1;
 1529223:                     r5 = r7.ScrollView;
 1529224:                     r4 = {'style': null, 'contentContainerStyle': null, 'children': null};
 1529225:                     r9 = {'flex': 1, 'backgroundColor': null};
 1529226:                     r16 = _closure0_slot2;
 1529227:                     r15 = r16.default;
 1529228:                     r15 = r15.white;
 1529229:                     r9[1] = r15;
 1529230:                     r4[0] = r9;
 1529231:                     r9 = {'padding': 20};
 1529232:                     r19 = r9;
 1529233:                     r18 = r10;
 1529234:                     r10 = copyDataProperties(r20, r19);
 1529235:                     r4[1] = r9;
 1529236:                     r10 = r8.jsx;
 1529237:                     r9 = r7.Text;
 1529238:                     r7 = {'style': null, 'children': 'Choose when rule actions should fire relative to condition changes. Rules are evaluated on every data point and also at least once every 60 seconds.'};
 1529239:                     r15 = {'fontFamily': null, 'fontSize': 15, 'color': null, 'marginBottom': 10};
 1529240:                     r17 = r16.default;
 1529241:                     r17 = r17.regularFont;
 1529242:                     r15[0] = r17;
 1529243:                     r16 = r16.default;
 1529244:                     r16 = r16.grey3;
 1529245:                     r15[2] = r16;
 1529246:                     r7[0] = r15;
 1529247:                     r9 = r10.bind(r1)(r9, r7);
 1529248:                     r7 = new Array(2);
 1529249:                     r7[0] = r9;
 1529250:                     r10 = r8.jsx;
 1529251:                     r8 = _closure0_slot4;
 1529252:                     r9 = r8.MultiOptionSelector;
 1529253:                     r8 = {'options': null, 'selected': null, 'setSelected': null, 'accentColor': null};
 1529254:                     r14 = _closure0_slot7;
 1529255:                     r8[0] = r14;
 1529256:                     r8[1] = r13;
 1529257:                     r8[2] = r12;
 1529258:                     r8[3] = r11;
 1529259:                     r8 = r10.bind(r1)(r9, r8);
 1529260:                     r7[1] = r8;
 1529261:                     r4[2] = r7;
 1529262:                     r4 = r6.bind(r1)(r5, r4);
 1529263:                     return r4;
 1529264:                 }
 1529265:             };
 1529266:             var _closure0_slot8 = r4;
 1529267:             r4 = global;
 1529268:             r9 = r4.Object;
 1529269:             r7 = r9.defineProperty;
 1529270:             r6 = '__esModule';
 1529271:             r5 = {'value': true};
 1529272:             r5 = r7.bind(r9)(r8, r6, r5);
 1529273:             r7 = r4.Object;
 1529274:             r6 = r7.defineProperty;
 1529275:             r5 = {'enumerable': true, 'get': null};
 1529276:             r4 = function() { // Original name: get, environment: r2
 1529277:                 r0 = _closure0_slot8;
 1529278:                 return r0;
 1529279:             };
 1529280:             r5[1] = r4;
 1529281:             r4 = 'default';
 1529282:             r4 = r6.bind(r7)(r8, r4, r5);
 1529283:             r4 = r1[r0];
 1529284:             r0 = undefined;
 1529285:             r6 = r3.bind(r0)(r4);
 1529286:             if(!r6) { _fun3130_ip = 113; continue _fun3130 }
 1529287: case 102:
 1529288:             r5 = r6.__esModule;
 1529289:             r4 = r6;
 1529290:             if(r5) { _fun3130_ip = 126; continue _fun3130 }
 1529291: case 113:
 1529292:             r5 = {'default': null};
 1529293:             r5[0] = r6;
 1529294:             r4 = r5;
 1529295: case 126:
 1529296:             var _closure0_slot0 = r4;
 1529297:             r4 = r1[r1];
 1529298:             r4 = r3.bind(r0)(r4);
 1529299:             var _closure0_slot1 = r4;
 1529300:             r4 = r1[r2];
 1529301:             r6 = r3.bind(r0)(r4);
 1529302:             if(!r6) { _fun3130_ip = 166; continue _fun3130 }
 1529303: case 155:
 1529304:             r5 = r6.__esModule;
 1529305:             r4 = r6;
 1529306:             if(r5) { _fun3130_ip = 179; continue _fun3130 }
 1529307: case 166:
 1529308:             r5 = {'default': null};
 1529309:             r5[0] = r6;
 1529310:             r4 = r5;
 1529311: case 179:
 1529312:             var _closure0_slot2 = r4;
 1529313:             r4 = r1[r3];
 1529314:             r4 = r3.bind(r0)(r4);
 1529315:             var _closure0_slot3 = r4;
 1529316:             r4 = r1[r4];
 1529317:             r4 = r3.bind(r0)(r4);
 1529318:             var _closure0_slot4 = r4;
 1529319:             r4 = r1[r5];
 1529320:             r4 = r3.bind(r0)(r4);
 1529321:             var _closure0_slot5 = r4;
 1529322:             r1 = r1[r6];
 1529323:             r1 = r3.bind(r0)(r1);
 1529324:             var _closure0_slot6 = r1;
 1529325:             r1 = new Array(2);
 1529326:             r3 = {'label': 'Every Time', 'description': 'Fires actions repeatedly as long as all conditions are met.'};
 1529327:             r1[0] = r3;
 1529328:             r3 = {'label': 'On Change', 'description': 'Fires actions only once when conditions first become true. It resets when any condition becomes false, allowing it to fire again. Use this for one-time actions like playing a sound at a specific duration.'};
 1529329:             r1[1] = r3;
 1529330:             var _closure0_slot7 = r1;
 1529331:             return r0;
 1529332:         }
 1529333:     };
 1529334:     r3 = r8.bind(r2)(r3, r7, r6);
 1529335:     r8 = r0.__d;
 1529336:     r7 = 3124;
 1529337:     r6 = [53, 295, 2918, 615, 1563, 1853, 3038, 2503, 3037, 3121, 2403, 230];
 1529338:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1529339:         _fun3131: for(var _fun3131_ip = 0; ; ) switch(_fun3131_ip) {
 1529340: case 0:
 1529341:             r3 = a1;
 1529342:             r8 = a5;
 1529343:             r1 = a6;
 1529344:             r4 = function(a0) { // Original name: NotificationEditorScreen, environment: r2
 1529345:                 _fun22636: for(var _fun22636_ip = 0; ; ) switch(_fun22636_ip) {
 1529346: case 0:
 1529347:                     r6 = a0;
 1529348:                     r5 = r6.navigation;
 1529349:                     var _closure1_slot0 = r5;
 1529350:                     r6 = r6.route;
 1529351:                     r2 = undefined;
 1529352:                     var _closure1_slot1 = r2;
 1529353:                     var _closure1_slot2 = r2;
 1529354:                     var _closure1_slot3 = r2;
 1529355:                     var _closure1_slot4 = r2;
 1529356:                     var _closure1_slot5 = r2;
 1529357:                     var _closure1_slot6 = r2;
 1529358:                     var _closure1_slot7 = r2;
 1529359:                     var _closure1_slot8 = r2;
 1529360:                     var _closure1_slot9 = r2;
 1529361:                     r7 = _closure0_slot4;
 1529362:                     r8 = r7.useStore;
 1529363:                     r10 = r8.bind(r2)();
 1529364:                     r8 = r10;
 1529365:                     r9 = r8[Symbol.iterator];
 1529366:                     r8 = r9().next;
 1529367:                     r10 = r8().value;
 1529368:                     r8 = r9;
 1529369:                     r1 = r8 === r2;
 1529370:                     r8 = undefined;
 1529371:                     if(r1) { _fun22636_ip = 101; continue _fun22636 }
 1529372: case 98:
 1529373:                     r8 = r10;
 1529374: case 101:
 1529375:                     if(r1) { _fun22636_ip = 107; continue _fun22636 }
 1529376: case 104:
 1529377:                     r9.return();
 1529378: case 107:
 1529379:                     r7 = r7.getAccentColor;
 1529380:                     r17 = r7.bind(r2)(r8);
 1529381:                     r7 = r6.params;
 1529382:                     r7 = r7.onChange;
 1529383:                     _closure1_slot1 = r7;
 1529384:                     r7 = _closure0_slot10;
 1529385:                     r7 = r7.useHorizontalSafePadding;
 1529386:                     r0 = 20;
 1529387:                     r12 = r7.bind(r2)(r0);
 1529388:                     r7 = _closure0_slot8;
 1529389:                     r9 = r7.resolveNotificationTitle;
 1529390:                     r8 = r6.params;
 1529391:                     r8 = r8.message;
 1529392:                     r9 = r9.bind(r2)(r8);
 1529393:                     r1 = null;
 1529394:                     if(!(r9 == r1)) { _fun22636_ip = 194; continue _fun22636 }
 1529395: case 182:
 1529396:                     r7 = r7.notificationMessages;
 1529397:                     r9 = r7.conditionTriggered;
 1529398: case 194:
 1529399:                     r7 = r6.params;
 1529400:                     r8 = r7.body;
 1529401:                     if(!(r8 == r1)) { _fun22636_ip = 212; continue _fun22636 }
 1529402: case 208:
 1529403:                     r8 = '';
 1529404: case 212:
 1529405:                     r6 = r6.params;
 1529406:                     r7 = r6.icon;
 1529407:                     if(!(r7 == r1)) { _fun22636_ip = 236; continue _fun22636 }
 1529408: case 226:
 1529409:                     r6 = _closure0_slot6;
 1529410:                     r7 = r6.DEFAULT_NOTIFICATION_ICON;
 1529411: case 236:
 1529412:                     r6 = _closure0_slot0;
 1529413:                     r11 = r6.default;
 1529414:                     r10 = r11.useState;
 1529415:                     r13 = r10.bind(r11)(r9);
 1529416:                     r11 = r13;
 1529417:                     r10 = r11[Symbol.iterator];
 1529418:                     r11 = r10().next;
 1529419:                     r13 = r11;
 1529420:                     r13 = r13().value;
 1529421:                     r14 = r10;
 1529422:                     r1 = r14 === r2;
~~~

### InfoEditorScreen — source lines 1539675–1540060

~~~text
 1539667:     r7 = 3134;
 1539668:     r6 = [53, 295, 615, 2484, 2443, 1853, 2403, 230];
 1539669:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1539670:         _fun3141: for(var _fun3141_ip = 0; ; ) switch(_fun3141_ip) {
 1539671: case 0:
 1539672:             r4 = a1;
 1539673:             r10 = a5;
 1539674:             r3 = a6;
 1539675:             r5 = function(a0) { // Original name: InfoEditorScreen, environment: r2
 1539676:                 _fun22676: for(var _fun22676_ip = 0; ; ) switch(_fun22676_ip) {
 1539677: case 0:
 1539678:                     r6 = a0;
 1539679:                     r7 = r6.route;
 1539680:                     r6 = r6.navigation;
 1539681:                     var _closure1_slot0 = r6;
 1539682:                     r2 = undefined;
 1539683:                     var _closure1_slot1 = r2;
 1539684:                     var _closure1_slot2 = r2;
 1539685:                     var _closure1_slot3 = r2;
 1539686:                     var _closure1_slot4 = r2;
 1539687:                     var _closure1_slot5 = r2;
 1539688:                     var _closure1_slot6 = r2;
 1539689:                     var _closure1_slot7 = r2;
 1539690:                     var _closure1_slot8 = r2;
 1539691:                     var _closure1_slot9 = r2;
 1539692:                     var _closure1_slot10 = r2;
 1539693:                     r9 = r7.params;
 1539694:                     r8 = r9.initialInfo;
 1539695:                     r7 = r9.onSave;
 1539696:                     _closure1_slot1 = r7;
 1539697:                     r13 = r9.accentColor;
 1539698:                     _closure1_slot2 = r13;
 1539699:                     r14 = r9.isEditing;
 1539700:                     _closure1_slot3 = r14;
 1539701:                     r9 = _closure0_slot0;
 1539702:                     r12 = r9.useState;
 1539703:                     r5 = null;
 1539704:                     r10 = r8;
 1539705:                     if(!(r8 == r5)) { _fun22676_ip = 128; continue _fun22676 }
 1539706: case 124:
 1539707:                     r10 = '';
 1539708: case 128:
 1539709:                     r12 = r12.bind(r9)(r10);
 1539710:                     r15 = r12;
 1539711:                     r10 = r15[Symbol.iterator];
 1539712:                     r15 = r10().next;
 1539713:                     r12 = r15;
 1539714:                     r12 = r12().value;
 1539715:                     r16 = r10;
 1539716:                     r3 = r16 === r2;
 1539717:                     r18 = undefined;
 1539718:                     if(r3) { _fun22676_ip = 161; continue _fun22676 }
 1539719: case 158:
 1539720:                     r18 = r12;
 1539721: case 161:
 1539722:                     _closure1_slot4 = r18;
 1539723:                     r12 = undefined;
 1539724:                     if(r3) { _fun22676_ip = 195; continue _fun22676 }
 1539725: case 170:
 1539726:                     r15 = r15().value;
 1539727:                     r16 = r10;
 1539728:                     r1 = r16 === r2;
 1539729:                     r12 = undefined;
 1539730:                     r3 = r1;
 1539731:                     if(r1) { _fun22676_ip = 195; continue _fun22676 }
 1539732: case 189:
 1539733:                     r12 = r15;
 1539734:                     r3 = r1;
 1539735: case 195:
 1539736:                     _closure1_slot5 = r12;
 1539737:                     if(r3) { _fun22676_ip = 205; continue _fun22676 }
 1539738: case 202:
 1539739:                     r10.return();
 1539740: case 205:
 1539741:                     r10 = r9.useState;
 1539742:                     r3 = false;
 1539743:                     r12 = r10.bind(r9)(r3);
 1539744:                     r16 = r12;
 1539745:                     r10 = r16[Symbol.iterator];
 1539746:                     r16 = r10().next;
 1539747:                     r12 = r16;
 1539748:                     r12 = r12().value;
 1539749:                     r15 = r10;
 1539750:                     r1 = r15 === r2;
 1539751:                     r15 = undefined;
 1539752:                     if(r1) { _fun22676_ip = 245; continue _fun22676 }
 1539753: case 242:
 1539754:                     r15 = r12;
 1539755: case 245:
 1539756:                     _closure1_slot6 = r15;
 1539757:                     r12 = undefined;
 1539758:                     if(r1) { _fun22676_ip = 279; continue _fun22676 }
 1539759: case 254:
 1539760:                     r16 = r16().value;
 1539761:                     r17 = r10;
 1539762:                     r4 = r17 === r2;
 1539763:                     r12 = undefined;
 1539764:                     r1 = r4;
 1539765:                     if(r4) { _fun22676_ip = 279; continue _fun22676 }
 1539766: case 273:
 1539767:                     r12 = r16;
 1539768:                     r1 = r4;
 1539769: case 279:
 1539770:                     _closure1_slot7 = r12;
 1539771:                     if(r1) { _fun22676_ip = 289; continue _fun22676 }
 1539772: case 286:
 1539773:                     r10.return();
 1539774: case 289:
 1539775:                     r10 = r9.useState;
 1539776:                     r0 = 0;
 1539777:                     r10 = r10.bind(r9)(r0);
 1539778:                     r17 = r10;
 1539779:                     r12 = r17[Symbol.iterator];
 1539780:                     r17 = r12().next;
 1539781:                     r10 = r17;
 1539782:                     r16 = r10().value;
 1539783:                     r10 = r12;
 1539784:                     r1 = r10 === r2;
 1539785:                     r10 = undefined;
 1539786:                     if(r1) { _fun22676_ip = 329; continue _fun22676 }
 1539787: case 326:
 1539788:                     r10 = r16;
 1539789: case 329:
 1539790:                     r16 = undefined;
 1539791:                     if(r1) { _fun22676_ip = 359; continue _fun22676 }
 1539792: case 334:
 1539793:                     r17 = r17().value;
 1539794:                     r20 = r12;
 1539795:                     r4 = r20 === r2;
 1539796:                     r16 = undefined;
 1539797:                     r1 = r4;
 1539798:                     if(r4) { _fun22676_ip = 359; continue _fun22676 }
 1539799: case 353:
 1539800:                     r16 = r17;
 1539801:                     r1 = r4;
 1539802: case 359:
 1539803:                     _closure1_slot8 = r16;
 1539804:                     if(r1) { _fun22676_ip = 369; continue _fun22676 }
 1539805: case 366:
 1539806:                     r12.return();
 1539807: case 369:
 1539808:                     r12 = r9.useRef;
 1539809:                     r12 = r12.bind(r9)(r3);
 1539810:                     _closure1_slot9 = r12;
 1539811:                     r12 = _closure0_slot6;
 1539812:                     r12 = r12.useHorizontalSafePadding;
 1539813:                     r12 = r12.bind(r2)();
 1539814:                     if(!(r8 == r5)) { _fun22676_ip = 405; continue _fun22676 }
 1539815: case 401:
 1539816:                     r8 = '';
 1539817: case 405:
 1539818:                     r5 = r18 !== r8;
 1539819:                     _closure1_slot10 = r5;
 1539820:                     r16 = r9.useEffect;
 1539821:                     r8 = new Array(6);
 1539822:                     r8[0] = r6;
 1539823:                     r8[1] = r5;
 1539824:                     r8[2] = r14;
 1539825:                     r8[3] = r15;
 1539826:                     r8[4] = r18;
 1539827:                     r8[5] = r7;
 1539828:                     r7 = function() { // Environment: r11
 1539829:                         r3 = _closure1_slot0;
 1539830:                         r2 = r3.addListener;
 1539831:                         r1 = 'beforeRemove';
 1539832:                         r0 = function(a0) { // Environment: r0
 1539833:                             _fun36250: for(var _fun36250_ip = 0; ; ) switch(_fun36250_ip) {
 1539834: case 0:
 1539835:                                 r2 = a0;
 1539836:                                 var _closure2_slot0 = r2;
 1539837:                                 r4 = _closure1_slot6;
 1539838:                                 if(r4) { _fun36250_ip = 193; continue _fun36250 }
 1539839: case 23:
 1539840:                                 r4 = _closure1_slot9;
 1539841:                                 r4 = r4.current;
 1539842:                                 if(r4) { _fun36250_ip = 189; continue _fun36250 }
 1539843: case 38:
 1539844:                                 r0 = _closure1_slot10;
 1539845:                                 if(r0) { _fun36250_ip = 49; continue _fun36250 }
 1539846: case 45:
 1539847:                                 r0 = undefined;
 1539848:                                 return r0;
 1539849: case 49:
 1539850:                                 r4 = _closure1_slot3;
 1539851:                                 if(r4) { _fun36250_ip = 79; continue _fun36250 }
 1539852: case 56:
 1539853:                                 r5 = _closure1_slot1;
 1539854:                                 r4 = _closure1_slot4;
 1539855:                                 r0 = undefined;
 1539856:                                 r1 = function() {
 1539857:                                     r0 = undefined;
 1539858:                                     return r0;
 1539859:                                 };
 1539860:                                 r1 = r5.bind(r0)(r4, r1);
 1539861:                                 _fun36250_ip = 185; continue _fun36250;
 1539862: case 79:
 1539863:                                 r1 = r2.preventDefault;
 1539864:                                 r1 = r1.bind(r2)();
 1539865:                                 r1 = _closure0_slot1;
 1539866:                                 r6 = r1.Alert;
 1539867:                                 r5 = r6.alert;
 1539868:                                 r1 = {'text': 'Discard', 'style': 'destructive', 'onPress': null};
 1539869:                                 r4 = function() { // Original name: onPress, environment: r3
 1539870:                                     r2 = _closure1_slot0;
 1539871:                                     r1 = r2.dispatch;
 1539872:                                     r0 = _closure2_slot0;
 1539873:                                     r0 = r0.data;
 1539874:                                     r0 = r0.action;
 1539875:                                     r0 = r1.bind(r2)(r0);
 1539876:                                     return r0;
 1539877:                                 };
 1539878:                                 r1[2] = r4;
 1539879:                                 r4 = new Array(3);
 1539880:                                 r4[0] = r1;
 1539881:                                 r1 = {'text': 'Save', 'onPress': null};
 1539882:                                 r3 = function() { // Original name: onPress, environment: r3
 1539883:                                     r5 = _closure1_slot7;
 1539884:                                     r1 = true;
 1539885:                                     r0 = undefined;
 1539886:                                     r3 = r5.bind(r0)(r1);
 1539887:                                     r3 = _closure1_slot9;
 1539888:                                     r3['current'] = r1;
 1539889:                                     r4 = _closure1_slot1;
 1539890:                                     r3 = _closure1_slot4;
 1539891:                                     r3 = r4.bind(r0)(r3, r5);
 1539892:                                     r4 = _closure1_slot0;
 1539893:                                     r3 = r4.dispatch;
 1539894:                                     r2 = _closure2_slot0;
 1539895:                                     r2 = r2.data;
 1539896:                                     r2 = r2.action;
 1539897:                                     r2 = r3.bind(r4)(r2);
 1539898:                                     return r0;
 1539899:                                 };
 1539900:                                 r1[1] = r3;
 1539901:                                 r4[1] = r1;
 1539902:                                 r1 = {'text': 'Cancel', 'style': 'cancel'};
 1539903:                                 r4[2] = r1;
 1539904:                                 r3 = 'You have unsaved changes.';
 1539905:                                 r1 = 'Unsaved Changes';
 1539906:                                 r1 = r5.bind(r6)(r1, r3, r4);
 1539907: case 185:
 1539908:                                 r0 = undefined;
 1539909:                                 return r0;
 1539910: case 189:
 1539911:                                 r0 = undefined;
 1539912:                                 return r0;
 1539913: case 193:
 1539914:                                 r1 = r2.preventDefault;
 1539915:                                 r1 = r1.bind(r2)();
 1539916:                                 r0 = undefined;
 1539917:                                 return r0;
 1539918:                             }
 1539919:                         };
 1539920:                         r0 = r2.bind(r3)(r1, r0);
 1539921:                         return r0;
 1539922:                     };
 1539923:                     r7 = r16.bind(r9)(r7, r8);
 1539924:                     r8 = r9.useLayoutEffect;
 1539925:                     r7 = new Array(4);
 1539926:                     r7[0] = r15;
 1539927:                     r7[1] = r14;
 1539928:                     r7[2] = r6;
 1539929:                     r7[3] = r13;
 1539930:                     r6 = function() { // Environment: r11
 1539931:                         _fun31036: for(var _fun31036_ip = 0; ; ) switch(_fun31036_ip) {
 1539932: case 0:
 1539933:                             r1 = _closure1_slot3;
 1539934:                             if(!r1) { _fun31036_ip = 17; continue _fun31036 }
 1539935: case 10:
 1539936:                             r1 = _closure1_slot6;
 1539937:                             if(r1) { _fun31036_ip = 40; continue _fun31036 }
 1539938: case 17:
 1539939:                             r3 = _closure1_slot0;
 1539940:                             r2 = r3.setOptions;
 1539941:                             r1 = {'headerRight': undefined};
 1539942:                             r1 = r2.bind(r3)(r1);
 1539943:                             _fun31036_ip = 70; continue _fun31036;
 1539944: case 40:
 1539945:                             r3 = _closure1_slot0;
 1539946:                             r2 = r3.setOptions;
 1539947:                             r1 = {'headerRight': null};
 1539948:                             r4 = function() { // Original name: headerRight, environment: r4
 1539949:                                 r5 = _closure0_slot7;
 1539950:                                 r3 = r5.jsx;
 1539951:                                 r4 = _closure0_slot1;
 1539952:                                 r2 = r4.View;
 1539953:                                 r1 = {'style': null, 'children': null};
 1539954:                                 r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1539955:                                 r1[0] = r6;
 1539956:                                 r6 = r5.jsx;
 1539957:                                 r5 = r4.ActivityIndicator;
 1539958:                                 r4 = {'color': null};
 1539959:                                 r7 = _closure1_slot2;
 1539960:                                 r4[0] = r7;
 1539961:                                 r0 = undefined;
 1539962:                                 r4 = r6.bind(r0)(r5, r4);
 1539963:                                 r1[1] = r4;
 1539964:                                 r1 = r3.bind(r0)(r2, r1);
 1539965:                                 return r1;
 1539966:                             };
 1539967:                             r1[0] = r4;
 1539968:                             r1 = r2.bind(r3)(r1);
 1539969: case 70:
 1539970:                             r0 = undefined;
 1539971:                             return r0;
 1539972:                         }
 1539973:                     };
 1539974:                     r6 = r8.bind(r9)(r6, r7);
 1539975:                     r16 = _closure0_slot7;
 1539976:                     r8 = r16.jsxs;
 1539977:                     r15 = _closure0_slot1;
 1539978:                     r7 = r15.View;
 1539979:                     r6 = {'style': null, 'children': null};
 1539980:                     r9 = {'flex': 1, 'backgroundColor': null};
 1539981:                     r21 = _closure0_slot2;
 1539982:                     r14 = r21.default;
 1539983:                     r14 = r14.white;
 1539984:                     r9[1] = r14;
 1539985:                     r25 = r9;
 1539986:                     r24 = r12;
 1539987:                     r12 = copyDataProperties(r26, r25);
 1539988:                     r6[0] = r9;
 1539989:                     r14 = r16.jsx;
 1539990:                     r9 = _closure0_slot4;
 1539991:                     r12 = r9.ScrollableSegmentedControl;
 1539992:                     r9 = {'values': null, 'selectedIndex': null, 'onChange': null, 'style': null, 'accentColor': null};
 1539993:                     r17 = ['Edit', 'Preview'];
 1539994:                     r9[0] = r17;
 1539995:                     r9[1] = r10;
 1539996:                     r17 = function(a0) { // Original name: handleTabChange, environment: r11
 1539997:                         _fun31033: for(var _fun31033_ip = 0; ; ) switch(_fun31033_ip) {
 1539998: case 0:
 1539999:                             r2 = a0;
 1540000:                             r3 = _closure1_slot8;
 1540001:                             r1 = undefined;
 1540002:                             r3 = r3.bind(r1)(r2);
 1540003:                             r0 = 1;
 1540004:                             if(!(r2 === r0)) { _fun31033_ip = 47; continue _fun31033 }
 1540005: case 24:
 1540006:                             r2 = _closure0_slot1;
 1540007:                             r3 = r2.Keyboard;
 1540008:                             r2 = r3.dismiss;
 1540009:                             r2 = r2.bind(r3)();
 1540010: case 47:
 1540011:                             return r1;
 1540012:                         }
 1540013:                     };
 1540014:                     r9[2] = r17;
 1540015:                     r17 = {'marginHorizontal': 15, 'marginTop': 15};
 1540016:                     r9[3] = r17;
 1540017:                     r9[4] = r13;
 1540018:                     r12 = r14.bind(r2)(r12, r9);
 1540019:                     r9 = new Array(2);
 1540020:                     r9[0] = r12;
 1540021:                     if(!(r10 !== r0)) { _fun22676_ip = 768; continue _fun22676 }
 1540022: case 647:
 1540023:                     r10 = r18.trim;
 1540024:                     r10 = r10.bind(r18)();
 1540025:                     r14 = r16.jsx;
 1540026:                     if(r10) { _fun22676_ip = 696; continue _fun22676 }
 1540027: case 664:
 1540028:                     r10 = _closure0_slot5;
 1540029:                     r12 = r10.ZeroState;
 1540030:                     r10 = {'iconName': 'document-text-outline', 'title': 'No content to preview', 'subtitle': 'Switch to Edit tab to add markdown content', 'accentColor': null};
 1540031:                     r10[3] = r13;
 1540032:                     r10 = r14.bind(r2)(r12, r10);
 1540033:                     _fun22676_ip = 763; continue _fun22676;
 1540034: case 696:
 1540035:                     r13 = r15.ScrollView;
 1540036:                     r12 = {'style': null, 'children': null};
 1540037:                     r17 = {'flex': 1, 'marginHorizontal': 15, 'marginTop': 15};
 1540038:                     r12[0] = r17;
 1540039:                     r22 = r16.jsx;
 1540040:                     r17 = _closure0_slot3;
 1540041:                     r20 = r17.MarkdownView;
 1540042:                     r17 = {'markdown': null};
 1540043:                     r17[0] = r18;
 1540044:                     r17 = r22.bind(r2)(r20, r17);
 1540045:                     r12[1] = r17;
 1540046:                     r10 = r14.bind(r2)(r13, r12);
 1540047: case 763:
 1540048:                     _fun22676_ip = 1021; continue _fun22676;
 1540049: case 768:
 1540050:                     r22 = function(a0) { // Original name: handleTextChange, environment: r11
 1540051:                         _fun31034: for(var _fun31034_ip = 0; ; ) switch(_fun31034_ip) {
 1540052: case 0:
 1540053:                             r5 = a0;
 1540054:                             r4 = r5.length;
 1540055:                             r1 = _closure0_slot8;
 1540056:                             if(!(!(r4 > r1))) { _fun31034_ip = 35; continue _fun31034 }
 1540057: case 22:
 1540058:                             r4 = _closure1_slot5;
 1540059:                             r2 = undefined;
 1540060:                             r4 = r4.bind(r2)(r5);
~~~

## Related navigation exit API census

### navigation.goBack

Occurrences: 0

### navigation.pop

Occurrences: 0

### navigation.dispatch

Occurrences: 1

#### Source line 499750 — startIdleNavigationSpan (source line 499617)

~~~text
  499745:                         r14 = r7.concat;
  499746:                         r11 = ' to ';
  499747:                         r7 = 'Dispatched ';
  499748:                         r10 = r14.bind(r7)(r15, r11, r17);
  499749: case 346:
  499750:                         r7 = {'category': 'navigation.dispatch', 'type': 'navigation', 'message': null, 'data': null, 'level': 'info'};
  499751:                         r7[2] = r10;
  499752:                         r10 = global;
  499753:                         r15 = r10.Object;
  499754:                         r14 = r15.assign;
  499755:                         r18 = r10.Object;
  499756:                         r16 = r18.assign;
  499757:                         r11 = undefined;
  499758:                         if(!r13) { _fun25384_ip = 402; continue _fun25384 }
~~~

### navigation.reset

Occurrences: 0

## Interpretation boundary

- The inventory distinguishes app-defined beforeRemove handlers from navigation methods that may dispatch an exit action.
- A handler checking action.type proves its branch condition; it does not prove which action header back, Android system back, swipe-back or parent navigation emits.
- Do not classify a route's draft as saved/discarded until its handler branch and the actual incoming navigation action are both established.
- Keep app-imposed product restrictions out of the rebuild regardless of what an original handler checked.

