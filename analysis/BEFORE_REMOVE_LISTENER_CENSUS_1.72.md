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
 1053970:             r0 = undefined;
 1053971:             r6 = r4.bind(r0)(r1);
 1053972:             if(!r6) { _fun2447_ip = 128; continue _fun2447 }
 1053973: case 117:
 1053974:             r5 = r6.__esModule;
 1053975:             r1 = r6;
 1053976:             if(r5) { _fun2447_ip = 141; continue _fun2447 }
 1053977: case 128:
 1053978:             r5 = {'default': null};
 1053979:             r5[0] = r6;
 1053980:             r1 = r5;
 1053981: case 141:
 1053982:             var _closure0_slot0 = r1;
 1053983:             r1 = r3[r1];
 1053984:             r1 = r4.bind(r0)(r1);
 1053985:             r1 = r3[r2];
 1053986:             r1 = r4.bind(r0)(r1);
 1053987:             var _closure0_slot1 = r1;
 1053988:             r5 = r3[r3];
 1053989:             r7 = r4.bind(r0)(r5);
 1053990:             if(!r7) { _fun2447_ip = 190; continue _fun2447 }
 1053991: case 179:
 1053992:             r5 = r7.__esModule;
 1053993:             r6 = r7;
 1053994:             if(r5) { _fun2447_ip = 203; continue _fun2447 }
 1053995: case 190:
 1053996:             r5 = {'default': null};
 1053997:             r5[0] = r7;
 1053998:             r6 = r5;
 1053999: case 203:
 1054000:             var _closure0_slot2 = r6;
 1054001:             r5 = r3[r4];
 1054002:             r5 = r4.bind(r0)(r5);
 1054003:             var _closure0_slot3 = r5;
 1054004:             r5 = r3[r5];
 1054005:             r5 = r4.bind(r0)(r5);
 1054006:             var _closure0_slot4 = r5;
 1054007:             r5 = r3[r6];
 1054008:             r5 = r4.bind(r0)(r5);
 1054009:             var _closure0_slot5 = r5;
 1054010:             r5 = r3[r7];
 1054011:             r5 = r4.bind(r0)(r5);
 1054012:             var _closure0_slot6 = r5;
 1054013:             r5 = r3[r8];
 1054014:             r5 = r4.bind(r0)(r5);
 1054015:             var _closure0_slot7 = r5;
 1054016:             r5 = r3[r9];
 1054017:             r5 = r4.bind(r0)(r5);
 1054018:             var _closure0_slot8 = r5;
 1054019:             r3 = r3[r10];
 1054020:             r3 = r4.bind(r0)(r3);
 1054021:             var _closure0_slot9 = r3;
 1054022:             r3 = {'borderRadius': 100, 'marginHorizontal': 'auto', 'paddingVertical': 10, 'paddingHorizontal': 25, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center', 'marginTop': 20};
 1054023:             var _closure0_slot10 = r3;
 1054024:             r3 = {'fontSize': 20, 'color': null, 'fontFamily': null};
 1054025:             r4 = r6.default;
 1054026:             r4 = r4.white;
 1054027:             r3[1] = r4;
 1054028:             r4 = r6.default;
 1054029:             r4 = r4.boldFont;
 1054030:             r3[2] = r4;
 1054031:             var _closure0_slot11 = r3;
 1054032:             r4 = r1.StyleSheet;
 1054033:             r3 = r4.create;
 1054034:             r1 = {'item': null, 'title': null, 'subtitle': null, 'metadata': null};
 1054035:             r5 = {'paddingVertical': 12, 'paddingHorizontal': 10, 'borderBottomWidth': 1, 'borderBottomColor': null, 'flexDirection': 'row', 'alignItems': 'center'};
 1054036:             r7 = r6.default;
 1054037:             r7 = r7.grey5;
 1054038:             r5[3] = r7;
 1054039:             r1[0] = r5;
 1054040:             r5 = {'fontSize': 20, 'fontFamily': null};
 1054041:             r7 = r6.default;
 1054042:             r7 = r7.boldFont;
 1054043:             r5[1] = r7;
 1054044:             r1[1] = r5;
 1054045:             r5 = {'fontSize': 14, 'color': null, 'marginTop': 8, 'textAlign': 'center', 'marginHorizontal': 20, 'fontFamily': null};
 1054046:             r7 = r6.default;
 1054047:             r7 = r7.grey3;
 1054048:             r5[1] = r7;
 1054049:             r6 = r6.default;
 1054050:             r6 = r6.regularFont;
 1054051:             r5[5] = r6;
 1054052:             r1[2] = r5;
 1054053:             r5 = {'flexDirection': 'row', 'alignItems': 'center', 'flex': 1};
 1054054:             r1[3] = r5;
 1054055:             r1 = r3.bind(r4)(r1);
 1054056:             var _closure0_slot14 = r1;
 1054057:             return r0;
 1054058:         }
 1054059:     };
 1054060:     r3 = r8.bind(r2)(r3, r7, r6);
 1054061:     r8 = r0.__d;
 1054062:     r7 = 2441;
 1054063:     r6 = [53, 295, 615, 1814, 230];
 1054064:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1054065:         _fun2448: for(var _fun2448_ip = 0; ; ) switch(_fun2448_ip) {
 1054066: case 0:
 1054067:             r4 = a1;
 1054068:             r8 = a5;
 1054069:             r3 = a6;
 1054070:             r1 = global;
 1054071:             r9 = r1.Object;
 1054072:             r7 = r9.defineProperty;
 1054073:             r6 = '__esModule';
 1054074:             r5 = {'value': true};
 1054075:             r5 = r7.bind(r9)(r8, r6, r5);
 1054076:             r5 = function(a0) { // Original name: TipFootnote, environment: r2
 1054077:                 _fun18315: for(var _fun18315_ip = 0; ; ) switch(_fun18315_ip) {
 1054078: case 0:
 1054079:                     r5 = a0;
 1054080:                     r8 = r5.marginBottom;
 1054081:                     r4 = r5.marginTop;
 1054082:                     r14 = r5.text;
 1054083:                     r7 = r5.hideDivider;
 1054084:                     r12 = _closure0_slot4;
 1054085:                     r6 = r12.jsxs;
 1054086:                     r11 = _closure0_slot1;
 1054087:                     r5 = r11.View;
 1054088:                     r2 = null;
 1054089:                     r3 = r4 == r2;
 1054090:                     r0 = 20;
 1054091:                     r10 = r0;
 1054092:                     if(r3) { _fun18315_ip = 63; continue _fun18315 }
 1054093: case 60:
 1054094:                     r10 = r4;
 1054095: case 63:
 1054096:                     r4 = {'style': null, 'children': null};
 1054097:                     r9 = {'marginTop': null};
 1054098:                     r9[0] = r10;
 1054099:                     r4[0] = r9;
 1054100:                     r9 = null;
 1054101:                     if(r7) { _fun18315_ip = 113; continue _fun18315 }
 1054102: case 88:
 1054103:                     r13 = r12.jsx;
 1054104:                     r7 = _closure0_slot3;
 1054105:                     r10 = r7.ThinDivider;
 1054106:                     r3 = undefined;
 1054107:                     r7 = {};
 1054108:                     r9 = r13.bind(r3)(r10, r7);
 1054109: case 113:
 1054110:                     r7 = new Array(2);
 1054111:                     r7[0] = r9;
 1054112:                     r10 = r12.jsx;
 1054113:                     r9 = r11.View;
 1054114:                     r2 = r8 == r2;
 1054115:                     r15 = 50;
 1054116:                     if(r2) { _fun18315_ip = 144; continue _fun18315 }
 1054117: case 141:
 1054118:                     r15 = r8;
 1054119: case 144:
 1054120:                     r8 = {'style': null, 'children': null};
 1054121:                     r13 = {'marginBottom': null, 'alignItems': 'center'};
 1054122:                     r13[0] = r15;
 1054123:                     r8[0] = r13;
 1054124:                     r13 = r12.jsx;
 1054125:                     r12 = r11.Text;
 1054126:                     r11 = {'style': null, 'children': null};
 1054127:                     r15 = {};
 1054128:                     r17 = _closure0_slot5;
 1054129:                     r18 = r17.subtitle;
 1054130:                     r19 = r15;
 1054131:                     r17 = copyDataProperties(r20, r19);
 1054132:                     r1 = 15;
 1054133:                     r15['fontSize'] = r1;
 1054134:                     r15['marginTop'] = r0;
 1054135:                     r16 = _closure0_slot2;
 1054136:                     r16 = r16.default;
 1054137:                     r16 = r16.grey3;
 1054138:                     r15['color'] = r16;
 1054139:                     r0 = 25;
 1054140:                     r15['marginHorizontal'] = r0;
 1054141:                     r11[0] = r15;
 1054142:                     r11[1] = r14;
 1054143:                     r2 = undefined;
 1054144:                     r11 = r13.bind(r2)(r12, r11);
 1054145:                     r8[1] = r11;
 1054146:                     r8 = r10.bind(r2)(r9, r8);
 1054147:                     r7[1] = r8;
 1054148:                     r4[1] = r7;
 1054149:                     r4 = r6.bind(r2)(r5, r4);
 1054150:                     return r4;
 1054151:                 }
 1054152:             };
 1054153:             r8['TipFootnote'] = r5;
 1054154:             r5 = function(a0) { // Original name: DynamicTipFootnote, environment: r2
 1054155:                 _fun18316: for(var _fun18316_ip = 0; ; ) switch(_fun18316_ip) {
 1054156: case 0:
 1054157:                     r6 = a0;
 1054158:                     r14 = r6.marginBottom;
 1054159:                     r5 = r6.marginTop;
 1054160:                     r17 = r6.texts;
 1054161:                     var _closure1_slot0 = r17;
 1054162:                     r16 = r6.prefix;
 1054163:                     r8 = r6.hideDivider;
 1054164:                     r3 = undefined;
 1054165:                     var _closure1_slot1 = r3;
 1054166:                     var _closure1_slot2 = r3;
 1054167:                     r6 = _closure0_slot0;
 1054168:                     r9 = r6.default;
 1054169:                     r7 = r9.useState;
 1054170:                     r6 = global;
 1054171:                     r11 = r6.Math;
 1054172:                     r10 = r11.floor;
 1054173:                     r12 = r6.Math;
 1054174:                     r6 = r12.random;
 1054175:                     r12 = r6.bind(r12)();
 1054176:                     r6 = r17.length;
 1054177:                     r6 = r12 * r6;
 1054178:                     r6 = r10.bind(r11)(r6);
 1054179:                     r7 = r7.bind(r9)(r6);
 1054180:                     r9 = r7;
 1054181:                     r6 = r9[Symbol.iterator];
 1054182:                     r9 = r6().next;
 1054183:                     r7 = r9;
 1054184:                     r7 = r7().value;
 1054185:                     r10 = r6;
 1054186:                     r2 = r10 === r3;
 1054187:                     r15 = undefined;
 1054188:                     if(r2) { _fun18316_ip = 144; continue _fun18316 }
 1054189: case 141:
 1054190:                     r15 = r7;
 1054191: case 144:
 1054192:                     _closure1_slot1 = r15;
 1054193:                     r7 = undefined;
 1054194:                     if(r2) { _fun18316_ip = 178; continue _fun18316 }
 1054195: case 153:
 1054196:                     r9 = r9().value;
 1054197:                     r10 = r6;
 1054198:                     r4 = r10 === r3;
 1054199:                     r7 = undefined;
 1054200:                     r2 = r4;
 1054201:                     if(r4) { _fun18316_ip = 178; continue _fun18316 }
 1054202: case 172:
 1054203:                     r7 = r9;
 1054204:                     r2 = r4;
 1054205: case 178:
 1054206:                     _closure1_slot2 = r7;
 1054207:                     if(r2) { _fun18316_ip = 188; continue _fun18316 }
 1054208: case 185:
 1054209:                     r6.return();
 1054210: case 188:
 1054211:                     r13 = _closure0_slot4;
 1054212:                     r7 = r13.jsxs;
 1054213:                     r12 = _closure0_slot1;
 1054214:                     r6 = r12.View;
 1054215:                     r2 = null;
 1054216:                     r4 = r5 == r2;
 1054217:                     r0 = 20;
 1054218:                     r10 = r0;
 1054219:                     if(r4) { _fun18316_ip = 224; continue _fun18316 }
 1054220: case 221:
 1054221:                     r10 = r5;
 1054222: case 224:
 1054223:                     r5 = {'style': null, 'children': null};
 1054224:                     r9 = {'marginTop': null};
 1054225:                     r9[0] = r10;
 1054226:                     r5[0] = r9;
 1054227:                     r9 = null;
 1054228:                     if(r8) { _fun18316_ip = 272; continue _fun18316 }
 1054229: case 249:
 1054230:                     r11 = r13.jsx;
 1054231:                     r8 = _closure0_slot3;
 1054232:                     r10 = r8.ThinDivider;
 1054233:                     r8 = {};
 1054234:                     r9 = r11.bind(r3)(r10, r8);
 1054235: case 272:
 1054236:                     r8 = new Array(2);
 1054237:                     r8[0] = r9;
 1054238:                     r11 = r13.jsx;
 1054239:                     r10 = r12.TouchableOpacity;
 1054240:                     r9 = {'onPress': null, 'style': null, 'children': null};
 1054241:                     r18 = function() { // Original name: onPress, environment: r18
 1054242:                         r2 = _closure1_slot2;
 1054243:                         r4 = _closure1_slot1;
 1054244:                         r0 = 1;
 1054245:                         r4 = r4 + r0;
 1054246:                         r3 = _closure1_slot0;
 1054247:                         r3 = r3.length;
 1054248:                         r0 = r4 % r3;
 1054249:                         r1 = undefined;
 1054250:                         r2 = r2.bind(r1)(r0);
 1054251:                         return r1;
 1054252:                     };
 1054253:                     r9[0] = r18;
 1054254:                     r2 = r14 == r2;
 1054255:                     r18 = 50;
 1054256:                     if(r2) { _fun18316_ip = 318; continue _fun18316 }
 1054257: case 315:
 1054258:                     r18 = r14;
 1054259: case 318:
 1054260:                     r14 = {'marginBottom': null, 'alignItems': 'center'};
 1054261:                     r14[0] = r18;
 1054262:                     r9[1] = r14;
 1054263:                     r14 = r13.jsx;
 1054264:                     r13 = r12.Text;
 1054265:                     r12 = {'style': null, 'children': null};
 1054266:                     r18 = {};
 1054267:                     r20 = _closure0_slot5;
 1054268:                     r21 = r20.subtitle;
 1054269:                     r22 = r18;
 1054270:                     r20 = copyDataProperties(r23, r22);
 1054271:                     r1 = 15;
 1054272:                     r18['fontSize'] = r1;
 1054273:                     r18['marginTop'] = r0;
 1054274:                     r19 = _closure0_slot2;
 1054275:                     r19 = r19.default;
 1054276:                     r19 = r19.grey3;
 1054277:                     r18['color'] = r19;
 1054278:                     r0 = 25;
 1054279:                     r18['marginHorizontal'] = r0;
 1054280:                     r12[0] = r18;
 1054281:                     r15 = r17[r15];
 1054282:                     r15 = r16 + r15;
 1054283:                     r12[1] = r15;
 1054284:                     r12 = r14.bind(r3)(r13, r12);
 1054285:                     r9[2] = r12;
 1054286:                     r9 = r11.bind(r3)(r10, r9);
 1054287:                     r8[1] = r9;
 1054288:                     r5[1] = r8;
 1054289:                     r5 = r7.bind(r3)(r6, r5);
 1054290:                     return r5;
 1054291:                 }
 1054292:             };
 1054293:             r8['DynamicTipFootnote'] = r5;
 1054294:             r7 = r1.Object;
 1054295:             r6 = r7.defineProperty;
 1054296:             r5 = {'enumerable': true, 'get': null};
 1054297:             r1 = function() { // Original name: get, environment: r2
 1054298:                 r0 = _closure0_slot5;
 1054299:                 return r0;
 1054300:             };
 1054301:             r5[1] = r1;
 1054302:             r1 = 'styles';
 1054303:             r1 = r6.bind(r7)(r8, r1, r5);
 1054304:             r1 = r3[r0];
 1054305:             r0 = undefined;
 1054306:             r6 = r4.bind(r0)(r1);
 1054307:             if(!r6) { _fun2448_ip = 126; continue _fun2448 }
 1054308: case 115:
 1054309:             r5 = r6.__esModule;
 1054310:             r1 = r6;
 1054311:             if(r5) { _fun2448_ip = 139; continue _fun2448 }
 1054312: case 126:
 1054313:             r5 = {'default': null};
 1054314:             r5[0] = r6;
 1054315:             r1 = r5;
 1054316: case 139:
 1054317:             var _closure0_slot0 = r1;
 1054318:             r1 = r3[r1];
 1054319:             r1 = r4.bind(r0)(r1);
 1054320:             var _closure0_slot1 = r1;
 1054321:             r5 = r3[r2];
 1054322:             r7 = r4.bind(r0)(r5);
 1054323:             if(!r7) { _fun2448_ip = 179; continue _fun2448 }
 1054324: case 168:
 1054325:             r5 = r7.__esModule;
 1054326:             r6 = r7;
 1054327:             if(r5) { _fun2448_ip = 192; continue _fun2448 }
 1054328: case 179:
 1054329:             r5 = {'default': null};
 1054330:             r5[0] = r7;
 1054331:             r6 = r5;
 1054332: case 192:
 1054333:             var _closure0_slot2 = r6;
 1054334:             r5 = r3[r3];
 1054335:             r5 = r4.bind(r0)(r5);
 1054336:             var _closure0_slot3 = r5;
 1054337:             r3 = r3[r4];
 1054338:             r3 = r4.bind(r0)(r3);
 1054339:             var _closure0_slot4 = r3;
 1054340:             r4 = r1.StyleSheet;
 1054341:             r3 = r4.create;
 1054342:             r1 = {'subtitle': null};
 1054343:             r5 = {'fontSize': 14, 'color': null, 'marginTop': 8, 'textAlign': 'center', 'marginHorizontal': 20, 'fontFamily': null};
 1054344:             r7 = r6.default;
 1054345:             r7 = r7.grey3;
 1054346:             r5[1] = r7;
 1054347:             r6 = r6.default;
 1054348:             r6 = r6.regularFont;
 1054349:             r5[5] = r6;
 1054350:             r1[0] = r5;
 1054351:             r1 = r3.bind(r4)(r1);
 1054352:             var _closure0_slot5 = r1;
 1054353:             return r0;
 1054354:         }
 1054355:     };
 1054356:     r3 = r8.bind(r2)(r3, r7, r6);
 1054357:     r8 = r0.__d;
 1054358:     r7 = 2442;
 1054359:     r6 = [1854, 1815, 616, 53, 295, 615, 1563, 1814, 2441, 2443, 2403, 2444, 230];
 1054360:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1054361:         _fun2449: for(var _fun2449_ip = 0; ; ) switch(_fun2449_ip) {
 1054362: case 0:
 1054363:             r3 = a1;
 1054364:             r5 = a5;
 1054365:             r1 = a6;
 1054366:             r4 = function(a0) { // Original name: Option, environment: r2
 1054367:                 r1 = a0;
 1054368:                 r12 = r1.optionKey;
 1054369:                 var _closure1_slot0 = r12;
 1054370:                 r11 = r1.accentColor;
 1054371:                 r9 = r1.internalState;
 1054372:                 var _closure1_slot1 = r9;
 1054373:                 r1 = r1.setInternalState;
 1054374:                 var _closure1_slot2 = r1;
 1054375:                 r0 = undefined;
 1054376:                 var _closure1_slot3 = r0;
 1054377:                 r1 = _closure0_slot13;
 1054378:                 r10 = r1[r12];
 1054379:                 _closure1_slot3 = r10;
 1054380:                 r6 = _closure0_slot12;
 1054381:                 r3 = r6.jsxs;
 1054382:                 r7 = _closure0_slot4;
 1054383:                 r2 = r7.View;
 1054384:                 r1 = {'children': null};
 1054385:                 r14 = r6.jsxs;
 1054386:                 r13 = r7.View;
 1054387:                 r4 = {'style': null, 'children': null};
 1054388:                 r15 = {'flexDirection': 'row', 'justifyContent': 'space-between', 'textAlignVertical': 'center', 'alignItems': 'center'};
 1054389:                 r4[0] = r15;
 1054390:                 r18 = r6.jsx;
 1054391:                 r17 = r7.Text;
 1054392:                 r15 = {'style': null, 'children': null};
 1054393:                 r19 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'marginTop': 15, 'marginBottom': 10};
 1054394:                 r19[1] = r11;
 1054395:                 r16 = _closure0_slot5;
 1054396:                 r20 = r16.default;
 1054397:                 r20 = r20.boldFont;
 1054398:                 r19[2] = r20;
 1054399:                 r15[0] = r19;
 1054400:                 r19 = r10.title;
 1054401:                 r15[1] = r19;
 1054402:                 r17 = r18.bind(r0)(r17, r15);
 1054403:                 r15 = new Array(2);
 1054404:                 r15[0] = r17;
 1054405:                 r19 = r6.jsx;
 1054406:                 r18 = r7.TouchableOpacity;
 1054407:                 r17 = {'onPress': null, 'children': null};
 1054408:                 r20 = function() { // Original name: onPress, environment: r8
 1054409:                     r1 = _closure0_slot4;
 1054410:                     r4 = r1.Alert;
 1054411:                     r3 = r4.alert;
 1054412:                     r1 = _closure1_slot3;
 1054413:                     r2 = r1.title;
 1054414:                     r1 = r1.help;
 1054415:                     r1 = r3.bind(r4)(r2, r1);
 1054416:                     r0 = undefined;
 1054417:                     return r0;
 1054418:                 };
 1054419:                 r17[0] = r20;
 1054420:                 r22 = r6.jsx;
 1054421:                 r20 = _closure0_slot1;
 1054422:                 r21 = r20.default;
 1054423:                 r20 = {'name': 'help-circle', 'size': 22, 'color': null, 'style': null};
 1054424:                 r23 = r16.default;
 1054425:                 r23 = r23.grey5;
 1054426:                 r20[2] = r23;
 1054427:                 r23 = {'marginRight': 5};
 1054428:                 r20[3] = r23;
 1054429:                 r20 = r22.bind(r0)(r21, r20);
 1054430:                 r17[1] = r20;
 1054431:                 r17 = r19.bind(r0)(r18, r17);
 1054432:                 r15[1] = r17;
 1054433:                 r4[1] = r15;
 1054434:                 r13 = r14.bind(r0)(r13, r4);
 1054435:                 r4 = new Array(3);
 1054436:                 r4[0] = r13;
 1054437:                 r14 = r6.jsx;
 1054438:                 r13 = r7.Text;
 1054439:                 r7 = {'style': null, 'children': null};
 1054440:                 r15 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1054441:                 r17 = r16.default;
 1054442:                 r17 = r17.grey3;
 1054443:                 r15[1] = r17;
 1054444:                 r16 = r16.default;
 1054445:                 r16 = r16.regularFont;
 1054446:                 r15[2] = r16;
 1054447:                 r7[0] = r15;
 1054448:                 r15 = r10.description;
 1054449:                 r7[1] = r15;
 1054450:                 r7 = r14.bind(r0)(r13, r7);
 1054451:                 r4[1] = r7;
 1054452:                 r7 = r6.jsx;
 1054453:                 r5 = _closure0_slot9;
 1054454:                 r6 = r5.ScrollableSegmentedControl;
 1054455:                 r5 = {'accentColor': null, 'style': null, 'values': null, 'selectedIndex': null, 'onChange': null};
 1054456:                 r5[0] = r11;
 1054457:                 r11 = {'marginTop': 10};
 1054458:                 r5[1] = r11;
 1054459:                 r11 = r10.options;
 1054460:                 r5[2] = r11;
 1054461:                 r11 = r10.options;
 1054462:                 r10 = r11.indexOf;
 1054463:                 r9 = r9[r12];
 1054464:                 r9 = r10.bind(r11)(r9);
 1054465:                 r5[3] = r9;
 1054466:                 r8 = function(a0) { // Original name: onChange, environment: r8
 1054467:                     r2 = _closure1_slot2;
 1054468:                     r1 = {};
 1054469:                     r6 = _closure1_slot1;
 1054470:                     r7 = r1;
 1054471:                     r4 = copyDataProperties(r8, r7);
 1054472:                     r4 = _closure1_slot0;
 1054473:                     r3 = _closure1_slot3;
 1054474:                     r5 = r3.options;
 1054475:                     r3 = a0;
 1054476:                     r3 = r5[r3];
 1054477:                     r1[4] = r3;
 1054478:                     r0 = undefined;
 1054479:                     r1 = r2.bind(r0)(r1);
 1054480:                     return r0;
 1054481:                 };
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
 1056420:                     r10 = {'ref': null, 'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'onScroll': null, 'onContentSizeChange': null, 'onLayout': null, 'scrollEventThrottle': 16, 'children': null};
 1056421:                     r10[0] = r17;
 1056422:                     r0 = 1;
 1056423:                     r2 = r0;
 1056424:                     if(!r11) { _fun18329_ip = 1366; continue _fun18329 }
 1056425: case 1364:
 1056426:                     r2 = 0;
 1056427: case 1366:
 1056428:                     r17 = function(a0) { // Original name: handleScroll, environment: r21
 1056429:                         r1 = a0;
 1056430:                         r1 = r1.nativeEvent;
 1056431:                         r2 = r1.contentOffset;
 1056432:                         r1 = r1.layoutMeasurement;
 1056433:                         r5 = _closure1_slot14;
 1056434:                         r4 = r2.x;
 1056435:                         r5['current'] = r4;
 1056436:                         r3 = _closure1_slot22;
 1056437:                         r2 = r2.x;
 1056438:                         r1 = r1.width;
 1056439:                         r0 = undefined;
 1056440:                         r1 = r3.bind(r0)(r2, r1);
 1056441:                         return r0;
 1056442:                     };
 1056443:                     r18 = {'flexGrow': null};
 1056444:                     r18[0] = r2;
 1056445:                     r10[3] = r18;
 1056446:                     r10[4] = r17;
 1056447:                     r17 = function(a0) { // Original name: onContentSizeChange, environment: r21
 1056448:                         _fun28225: for(var _fun28225_ip = 0; ; ) switch(_fun28225_ip) {
 1056449: case 0:
 1056450:                             r4 = _closure1_slot19;
 1056451:                             r3 = _closure1_slot0;
 1056452:                             r3 = r3.length;
 1056453:                             r7 = r4 * r3;
 1056454:                             r1 = _closure1_slot17;
 1056455:                             if(!r1) { _fun28225_ip = 90; continue _fun28225 }
 1056456: case 27:
 1056457:                             r3 = _closure1_slot15;
 1056458:                             r3 = r3.current;
 1056459:                             if(r3) { _fun28225_ip = 90; continue _fun28225 }
 1056460: case 39:
 1056461:                             r4 = a0;
 1056462:                             r3 = global;
 1056463:                             r6 = r3.Math;
 1056464:                             r5 = r6.abs;
 1056465:                             r4 = r4 - r7;
 1056466:                             r4 = r5.bind(r6)(r4);
 1056467:                             r0 = 1;
 1056468:                             if(!(r4 < r0)) { _fun28225_ip = 90; continue _fun28225 }
 1056469: case 72:
 1056470:                             r3 = r3.requestAnimationFrame;
 1056471:                             r1 = undefined;
 1056472:                             r2 = function() { // Environment: r2
 1056473:                                 r4 = _closure1_slot20;
 1056474:                                 r3 = _closure1_slot1;
 1056475:                                 r0 = false;
 1056476:                                 r1 = undefined;
 1056477:                                 r3 = r4.bind(r1)(r3, r0);
 1056478:                                 r2 = _closure1_slot15;
 1056479:                                 r0 = true;
 1056480:                                 r2['current'] = r0;
 1056481:                                 return r1;
 1056482:                             };
 1056483:                             r2 = r3.bind(r1)(r2);
 1056484: case 90:
 1056485:                             r1 = undefined;
 1056486:                             return r1;
 1056487:                         }
 1056488:                     };
 1056489:                     r10[5] = r17;
 1056490:                     r17 = function(a0) { // Original name: onLayout, environment: r21
 1056491:                         r2 = _closure1_slot7;
 1056492:                         r1 = a0;
 1056493:                         r1 = r1.nativeEvent;
 1056494:                         r1 = r1.layout;
 1056495:                         r1 = r1.width;
 1056496:                         r0 = undefined;
 1056497:                         r1 = r2.bind(r0)(r1);
 1056498:                         return r1;
 1056499:                     };
 1056500:                     r10[6] = r17;
 1056501:                     if(r5) { _fun18329_ip = 1474; continue _fun18329 }
 1056502: case 1410:
 1056503:                     r25 = r16.jsx;
 1056504:                     r18 = r27.View;
 1056505:                     r17 = {'pointerEvents': 'none', 'style': null, 'children': null};
 1056506:                     r26 = {'flexDirection': 'row', 'opacity': 0, 'alignSelf': 'flex-start'};
 1056507:                     r17[1] = r26;
 1056508:                     r28 = r30.map;
 1056509:                     r26 = function(a0, a1) { // Environment: r21
 1056510:                         r6 = a1;
 1056511:                         var _closure2_slot0 = r6;
 1056512:                         r5 = _closure0_slot4;
 1056513:                         r4 = r5.jsx;
 1056514:                         r1 = _closure0_slot2;
 1056515:                         r3 = r1.View;
 1056516:                         r2 = {'style': null, 'children': null};
 1056517:                         r7 = {'paddingVertical': null, 'paddingHorizontal': null, 'flexDirection': 'row', 'alignItems': 'center'};
 1056518:                         r0 = _closure0_slot6;
 1056519:                         r7[0] = r0;
 1056520:                         r0 = _closure0_slot5;
 1056521:                         r7[1] = r0;
 1056522:                         r2[0] = r7;
 1056523:                         r7 = r5.jsx;
 1056524:                         r5 = r1.Text;
 1056525:                         r1 = {'onLayout': null, 'style': null, 'children': null};
 1056526:                         r8 = function(a0) { // Original name: onLayout, environment: r8
 1056527:                             _fun34892: for(var _fun34892_ip = 0; ; ) switch(_fun34892_ip) {
 1056528: case 0:
 1056529:                                 r1 = _closure1_slot23;
 1056530:                                 r4 = _closure2_slot0;
 1056531:                                 r3 = a0;
 1056532:                                 r3 = r3.nativeEvent;
 1056533:                                 r3 = r3.layout;
 1056534:                                 r3 = r3.width;
 1056535:                                 if(!(typeof r1 !== 'object')) { _fun34892_ip = 49; continue _fun34892 }
 1056536: case 41:
 1056537:                                 r5 = 'Trying to call a non-function';
 1056538:                                 r1 = throwTypeError(r6);
 1056539: case 49:
 1056540:                                 var _closure3_slot0 = r4;
 1056541:                                 var _closure3_slot1 = r3;
 1056542:                                 r2 = _closure1_slot5;
 1056543:                                 r0 = undefined;
 1056544:                                 r1 = function(a0) { // Environment: r1
 1056545:                                     _fun34890: for(var _fun34890_ip = 0; ; ) switch(_fun34890_ip) {
 1056546: case 0:
 1056547:                                         r1 = a0;
 1056548:                                         r4 = _closure3_slot0;
 1056549:                                         r7 = r1[r4];
 1056550:                                         if(!r7) { _fun34890_ip = 58; continue _fun34890 }
 1056551: case 17:
 1056552:                                         r2 = global;
 1056553:                                         r6 = r2.Math;
 1056554:                                         r5 = r6.abs;
 1056555:                                         r2 = _closure3_slot1;
 1056556:                                         r2 = r7 - r2;
 1056557:                                         r2 = r5.bind(r6)(r2);
 1056558:                                         r0 = 0.1;
 1056559:                                         if(!(!(r2 < r0))) { _fun34890_ip = 81; continue _fun34890 }
 1056560: case 58:
 1056561:                                         r2 = {};
 1056562:                                         r9 = r2;
 1056563:                                         r8 = r1;
 1056564:                                         r5 = copyDataProperties(r10, r9);
 1056565:                                         r3 = _closure3_slot1;
 1056566:                                         r2[4] = r3;
 1056567:                                         return r2;
 1056568: case 81:
 1056569:                                         return r1;
 1056570:                                     }
 1056571:                                 };
 1056572:                                 r1 = r2.bind(r0)(r1);
 1056573:                                 return r0;
 1056574:                             }
 1056575:                         };
 1056576:                         r1[0] = r8;
 1056577:                         r8 = {'fontSize': 14, 'fontWeight': '600'};
 1056578:                         r1[1] = r8;
 1056579:                         r8 = a0;
 1056580:                         r1[2] = r8;
 1056581:                         r0 = undefined;
 1056582:                         r1 = r7.bind(r0)(r5, r1);
 1056583:                         r2[1] = r1;
 1056584:                         r1 = global;
 1056585:                         r1 = r1.HermesInternal;
 1056586:                         r5 = r1.concat;
 1056587:                         r1 = 'm-';
 1056588:                         r1 = r5.bind(r1)(r6);
 1056589:                         r1 = r4.bind(r0)(r3, r2, r1);
 1056590:                         return r1;
 1056591:                     };
 1056592:                     r26 = r28.bind(r30)(r26);
 1056593:                     r17[2] = r26;
 1056594:                     r17 = r25.bind(r3)(r18, r17);
 1056595:                     _fun18329_ip = 1617; continue _fun18329;
 1056596: case 1474:
 1056597:                     r26 = r16.jsxs;
 1056598:                     r25 = r27.View;
 1056599:                     if(!r11) { _fun18329_ip = 1489; continue _fun18329 }
 1056600: case 1487:
 1056601:                     r0 = 0;
 1056602: case 1489:
 1056603:                     r18 = {'style': null, 'children': null};
 1056604:                     r28 = {'flexDirection': 'row', 'flexGrow': null};
 1056605:                     r28[1] = r0;
 1056606:                     r18[0] = r28;
 1056607:                     r29 = r16.jsx;
 1056608:                     r27 = r27.Animated;
 1056609:                     r28 = r27.View;
 1056610:                     r27 = {'style': null};
 1056611:                     r31 = {'position': 'absolute', 'top': 0, 'bottom': 0, 'width': null, 'backgroundColor': null, 'borderRadius': 6, 'transform': null};
 1056612:                     r31[3] = r33;
 1056613:                     r31[4] = r19;
 1056614:                     r33 = {'translateX': null};
 1056615:                     r33[0] = r32;
 1056616:                     r32 = new Array(1);
 1056617:                     r32[0] = r33;
 1056618:                     r31[6] = r32;
 1056619:                     r27[0] = r31;
 1056620:                     r28 = r29.bind(r3)(r28, r27);
 1056621:                     r27 = new Array(2);
 1056622:                     r27[0] = r28;
 1056623:                     r29 = r30.map;
 1056624:                     r28 = function(a0, a1) { // Environment: r21
 1056625:                         r4 = a0;
 1056626:                         r13 = a1;
 1056627:                         var _closure2_slot0 = r13;
 1056628:                         r9 = _closure0_slot4;
 1056629:                         r3 = r9.jsx;
 1056630:                         r5 = _closure0_slot2;
 1056631:                         r2 = r5.TouchableOpacity;
 1056632:                         r1 = {'activeOpacity': 0.7, 'onPress': null, 'style': null, 'children': null};
 1056633:                         r6 = function() { // Original name: onPress, environment: r6
 1056634:                             r3 = _closure1_slot8;
 1056635:                             r2 = _closure2_slot0;
 1056636:                             r0 = undefined;
 1056637:                             r3 = r3.bind(r0)(r2);
 1056638:                             r3 = _closure1_slot21;
 1056639:                             r3 = r3.bind(r0)(r2);
 1056640:                             r1 = _closure1_slot2;
 1056641:                             r1 = r1.bind(r0)(r2);
 1056642:                             return r0;
 1056643:                         };
 1056644:                         r1[1] = r6;
 1056645:                         r6 = {'width': null, 'minWidth': null, 'alignItems': 'center', 'justifyContent': 'center'};
 1056646:                         r12 = _closure1_slot19;
 1056647:                         r6[0] = r12;
 1056648:                         r6[1] = r12;
 1056649:                         r1[2] = r6;
 1056650:                         r7 = r9.jsx;
 1056651:                         r6 = r5.View;
 1056652:                         r5 = {'style': null, 'children': null};
 1056653:                         r10 = {'width': '100%', 'paddingVertical': null, 'paddingHorizontal': null};
 1056654:                         r0 = _closure0_slot6;
 1056655:                         r10[1] = r0;
 1056656:                         r0 = _closure0_slot5;
 1056657:                         r10[2] = r0;
 1056658:                         r5[0] = r10;
 1056659:                         r10 = r9.jsx;
 1056660:                         r9 = _closure0_slot7;
 1056661:                         r8 = {'slideAnim': null, 'x': null, 'width': null, 'accentColor': null, 'children': null};
 1056662:                         r14 = _closure1_slot16;
 1056663:                         r8[0] = r14;
 1056664:                         r13 = r13 * r12;
 1056665:                         r8[1] = r13;
 1056666:                         r8[2] = r12;
 1056667:                         r11 = _closure1_slot3;
 1056668:                         r8[3] = r11;
 1056669:                         r8[4] = r4;
 1056670:                         r0 = undefined;
 1056671:                         r8 = r10.bind(r0)(r9, r8);
 1056672:                         r5[1] = r8;
 1056673:                         r5 = r7.bind(r0)(r6, r5);
 1056674:                         r1[3] = r5;
 1056675:                         r1 = r3.bind(r0)(r2, r1, r4);
 1056676:                         return r1;
 1056677:                     };
 1056678:                     r28 = r29.bind(r30)(r28);
 1056679:                     r27[1] = r28;
 1056680:                     r18[1] = r27;
 1056681:                     r17 = r26.bind(r3)(r25, r18);
 1056682: case 1617:
 1056683:                     r10[8] = r17;
 1056684:                     r13 = r14.bind(r3)(r13, r10);
 1056685:                     r10 = new Array(2);
 1056686:                     r10[0] = r13;
 1056687:                     if(!r11) { _fun18329_ip = 1791; continue _fun18329 }
 1056688: case 1641:
 1056689:                     r14 = r16.jsxs;
 1056690:                     r13 = r16.Fragment;
 1056691:                     r17 = r16.jsx;
 1056692:                     r18 = _closure0_slot8;
 1056693:                     r15 = {'visible': null, 'direction': 'left', 'onPress': null, 'iconColor': null};
 1056694:                     r15[0] = r23;
 1056695:                     r23 = function() { // Original name: onPress, environment: r21
 1056696:                         _fun28229: for(var _fun28229_ip = 0; ; ) switch(_fun28229_ip) {
 1056697: case 0:
 1056698:                             r1 = _closure1_slot13;
 1056699:                             r4 = r1.current;
 1056700:                             r0 = null;
 1056701:                             r0 = r4 == r0;
 1056702:                             r1 = undefined;
 1056703:                             if(r0) { _fun28229_ip = 44; continue _fun28229 }
 1056704: case 23:
 1056705:                             r3 = r4.scrollTo;
 1056706:                             r2 = {'x': 0, 'animated': true};
 1056707:                             r1 = r3.bind(r4)(r2);
 1056708: case 44:
 1056709:                             return r1;
 1056710:                         }
 1056711:                     };
 1056712:                     r15[2] = r23;
 1056713:                     r23 = r19;
 1056714:                     if(r24) { _fun18329_ip = 1701; continue _fun18329 }
 1056715: case 1690:
 1056716:                     r24 = r12.default;
 1056717:                     r23 = r24.grey5;
 1056718: case 1701:
 1056719:                     r15[3] = r23;
 1056720:                     r17 = r17.bind(r3)(r18, r15);
 1056721:                     r15 = new Array(2);
 1056722:                     r15[0] = r17;
 1056723:                     r17 = r16.jsx;
 1056724:                     r16 = {'visible': null, 'direction': 'right', 'onPress': null, 'iconColor': null};
 1056725:                     r16[0] = r22;
 1056726:                     r21 = function() { // Original name: onPress, environment: r21
 1056727:                         _fun28230: for(var _fun28230_ip = 0; ; ) switch(_fun28230_ip) {
 1056728: case 0:
 1056729:                             r1 = _closure1_slot13;
 1056730:                             r4 = r1.current;
 1056731:                             r0 = null;
 1056732:                             r0 = r4 == r0;
 1056733:                             r1 = undefined;
 1056734:                             if(r0) { _fun28230_ip = 40; continue _fun28230 }
 1056735: case 23:
 1056736:                             r3 = r4.scrollToEnd;
 1056737:                             r2 = {'animated': true};
 1056738:                             r1 = r3.bind(r4)(r2);
 1056739: case 40:
 1056740:                             return r1;
 1056741:                         }
 1056742:                     };
 1056743:                     r16[2] = r21;
 1056744:                     if(r20) { _fun18329_ip = 1761; continue _fun18329 }
 1056745: case 1750:
 1056746:                     r12 = r12.default;
 1056747:                     r19 = r12.grey5;
 1056748: case 1761:
 1056749:                     r12 = {'children': null};
 1056750:                     r16[3] = r19;
 1056751:                     r16 = r17.bind(r3)(r18, r16);
 1056752:                     r15[1] = r16;
 1056753:                     r12[0] = r15;
 1056754:                     r11 = r14.bind(r3)(r13, r12);
 1056755: case 1791:
 1056756:                     r10[1] = r11;
 1056757:                     r7[2] = r10;
 1056758:                     r7 = r9.bind(r3)(r8, r7);
 1056759:                     return r7;
 1056760:                 }
 1056761:             };
 1056762:             r6['ScrollableSegmentedControl'] = r5;
 1056763:             r5 = r3[r0];
 1056764:             r1 = undefined;
 1056765:             r7 = r4.bind(r1)(r5);
 1056766:             if(!r7) { _fun2450_ip = 96; continue _fun2450 }
 1056767: case 85:
 1056768:             r6 = r7.__esModule;
 1056769:             r5 = r7;
 1056770:             if(r6) { _fun2450_ip = 109; continue _fun2450 }
 1056771: case 96:
 1056772:             r6 = {'default': null};
 1056773:             r6[0] = r7;
 1056774:             r5 = r6;
 1056775: case 109:
 1056776:             var _closure0_slot0 = r5;
 1056777:             r5 = r3[r1];
 1056778:             r5 = r4.bind(r1)(r5);
 1056779:             var _closure0_slot1 = r5;
 1056780:             r5 = r3[r2];
 1056781:             r5 = r4.bind(r1)(r5);
 1056782:             var _closure0_slot2 = r5;
 1056783:             r5 = r3[r3];
 1056784:             r7 = r4.bind(r1)(r5);
 1056785:             if(!r7) { _fun2450_ip = 162; continue _fun2450 }
 1056786: case 151:
 1056787:             r6 = r7.__esModule;
 1056788:             r5 = r7;
 1056789:             if(r6) { _fun2450_ip = 175; continue _fun2450 }
 1056790: case 162:
 1056791:             r6 = {'default': null};
 1056792:             r6[0] = r7;
 1056793:             r5 = r6;
 1056794: case 175:
 1056795:             var _closure0_slot3 = r5;
 1056796:             r3 = r3[r4];
 1056797:             r3 = r4.bind(r1)(r3);
 1056798:             var _closure0_slot4 = r3;
 1056799:             r0 = 10;
 1056800:             var _closure0_slot5 = r0;
 1056801:             r0 = 8;
 1056802:             var _closure0_slot6 = r0;
 1056803:             return r1;
 1056804:         }
 1056805:     };
 1056806:     r3 = r8.bind(r2)(r3, r7, r6);
 1056807:     r8 = r0.__d;
 1056808:     r7 = 2444;
 1056809:     r6 = [1854, 1815, 616, 53, 295, 615, 1563, 2441, 2443, 2403, 230];
 1056810:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1056811:         _fun2451: for(var _fun2451_ip = 0; ; ) switch(_fun2451_ip) {
 1056812: case 0:
 1056813:             r3 = a1;
 1056814:             r5 = a5;
 1056815:             r1 = a6;
 1056816:             r4 = function(a0) { // Original name: Option, environment: r2
 1056817:                 r1 = a0;
 1056818:                 r12 = r1.optionKey;
 1056819:                 var _closure1_slot0 = r12;
 1056820:                 r11 = r1.accentColor;
 1056821:                 r9 = r1.internalState;
 1056822:                 var _closure1_slot1 = r9;
 1056823:                 r1 = r1.setInternalState;
 1056824:                 var _closure1_slot2 = r1;
 1056825:                 r0 = undefined;
 1056826:                 var _closure1_slot3 = r0;
 1056827:                 r1 = _closure0_slot11;
 1056828:                 r10 = r1[r12];
 1056829:                 _closure1_slot3 = r10;
 1056830:                 r6 = _closure0_slot10;
 1056831:                 r3 = r6.jsxs;
 1056832:                 r7 = _closure0_slot4;
 1056833:                 r2 = r7.View;
 1056834:                 r1 = {'children': null};
 1056835:                 r14 = r6.jsxs;
 1056836:                 r13 = r7.View;
 1056837:                 r4 = {'style': null, 'children': null};
 1056838:                 r15 = {'flexDirection': 'row', 'justifyContent': 'space-between', 'alignItems': 'center'};
 1056839:                 r4[0] = r15;
 1056840:                 r18 = r6.jsx;
 1056841:                 r17 = r7.Text;
 1056842:                 r15 = {'style': null, 'children': null};
 1056843:                 r19 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'marginTop': 15, 'marginBottom': 10};
 1056844:                 r19[1] = r11;
 1056845:                 r16 = _closure0_slot5;
 1056846:                 r20 = r16.default;
 1056847:                 r20 = r20.boldFont;
 1056848:                 r19[2] = r20;
 1056849:                 r15[0] = r19;
 1056850:                 r19 = r10.title;
 1056851:                 r15[1] = r19;
 1056852:                 r17 = r18.bind(r0)(r17, r15);
 1056853:                 r15 = new Array(2);
 1056854:                 r15[0] = r17;
 1056855:                 r19 = r6.jsx;
 1056856:                 r18 = r7.TouchableOpacity;
 1056857:                 r17 = {'onPress': null, 'children': null};
 1056858:                 r20 = function() { // Original name: onPress, environment: r8
 1056859:                     r1 = _closure0_slot4;
 1056860:                     r4 = r1.Alert;
 1056861:                     r3 = r4.alert;
 1056862:                     r1 = _closure1_slot3;
 1056863:                     r2 = r1.title;
 1056864:                     r1 = r1.help;
 1056865:                     r1 = r3.bind(r4)(r2, r1);
 1056866:                     r0 = undefined;
 1056867:                     return r0;
 1056868:                 };
 1056869:                 r17[0] = r20;
 1056870:                 r22 = r6.jsx;
 1056871:                 r20 = _closure0_slot1;
 1056872:                 r21 = r20.default;
 1056873:                 r20 = {'name': 'help-circle', 'size': 22, 'color': null, 'style': null};
 1056874:                 r23 = r16.default;
 1056875:                 r23 = r23.grey5;
 1056876:                 r20[2] = r23;
 1056877:                 r23 = {'marginRight': 5};
 1056878:                 r20[3] = r23;
 1056879:                 r20 = r22.bind(r0)(r21, r20);
 1056880:                 r17[1] = r20;
 1056881:                 r17 = r19.bind(r0)(r18, r17);
 1056882:                 r15[1] = r17;
 1056883:                 r4[1] = r15;
 1056884:                 r13 = r14.bind(r0)(r13, r4);
 1056885:                 r4 = new Array(3);
 1056886:                 r4[0] = r13;
 1056887:                 r14 = r6.jsx;
 1056888:                 r13 = r7.Text;
 1056889:                 r7 = {'style': null, 'children': null};
 1056890:                 r15 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1056891:                 r17 = r16.default;
 1056892:                 r17 = r17.grey3;
 1056893:                 r15[1] = r17;
 1056894:                 r16 = r16.default;
 1056895:                 r16 = r16.regularFont;
 1056896:                 r15[2] = r16;
 1056897:                 r7[0] = r15;
 1056898:                 r15 = r10.description;
 1056899:                 r7[1] = r15;
 1056900:                 r7 = r14.bind(r0)(r13, r7);
 1056901:                 r4[1] = r7;
 1056902:                 r7 = r6.jsx;
 1056903:                 r5 = _closure0_slot8;
 1056904:                 r6 = r5.ScrollableSegmentedControl;
 1056905:                 r5 = {'accentColor': null, 'style': null, 'values': null, 'selectedIndex': null, 'onChange': null};
 1056906:                 r5[0] = r11;
 1056907:                 r11 = {'marginTop': 10};
 1056908:                 r5[1] = r11;
 1056909:                 r11 = r10.options;
 1056910:                 r5[2] = r11;
 1056911:                 r11 = r10.options;
 1056912:                 r10 = r11.indexOf;
 1056913:                 r9 = r9[r12];
 1056914:                 r9 = r10.bind(r11)(r9);
 1056915:                 r5[3] = r9;
 1056916:                 r8 = function(a0) { // Original name: onChange, environment: r8
 1056917:                     r2 = _closure1_slot2;
 1056918:                     r1 = {};
 1056919:                     r6 = _closure1_slot1;
 1056920:                     r7 = r1;
 1056921:                     r4 = copyDataProperties(r8, r7);
 1056922:                     r4 = _closure1_slot0;
 1056923:                     r3 = _closure1_slot3;
 1056924:                     r5 = r3.options;
 1056925:                     r3 = a0;
 1056926:                     r3 = r5[r3];
 1056927:                     r1[4] = r3;
 1056928:                     r0 = undefined;
 1056929:                     r1 = r2.bind(r0)(r1);
 1056930:                     return r0;
 1056931:                 };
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
~~~

### MapSelectorScreen — source lines 1472706–1473829

~~~text
 1472186:         r2 = function(a0, a1) { // Original name: resolveNotificationIcon, environment: r3
 1472187:             _fun21805: for(var _fun21805_ip = 0; ; ) switch(_fun21805_ip) {
 1472188: case 0:
 1472189:                 r8 = _closure0_slot5;
 1472190:                 r1 = _closure0_slot2;
 1472191:                 r6 = a1;
 1472192:                 var _closure1_slot0 = r6;
 1472193:                 r3 = /* fn#30506 already emitted */;
 1472194:                 var _closure1_slot0 = r3;
 1472195:                 r2 = false;
 1472196:                 var _closure1_slot1 = r2;
 1472197:                 r7 = r8.replace;
 1472198:                 r6 = _closure0_slot6;
 1472199:                 r3 = /* fn#30507 already emitted */;
 1472200:                 r10 = r7.bind(r8)(r6, r3);
 1472201:                 r3 = global;
 1472202:                 r7 = r3.Array;
 1472203:                 r6 = r7.from;
 1472204:                 r9 = r10.replace;
 1472205:                 r8 = ' ';
 1472206:                 r3 = /\s+/g;
 1472207:                 r8 = r9.bind(r10)(r3, r8);
 1472208:                 r3 = r8.trim;
 1472209:                 r3 = r3.bind(r8)();
 1472210:                 r6 = r6.bind(r7)(r3);
 1472211:                 r3 = r6.slice;
 1472212:                 r0 = 0;
 1472213:                 r7 = r3.bind(r6)(r0, r1);
 1472214:                 r6 = r7.join;
 1472215:                 r3 = '';
 1472216:                 r3 = r6.bind(r7)(r3);
 1472217:                 r1 = _closure1_slot1;
 1472218:                 if(r1) { _fun21805_ip = 163; continue _fun21805 }
 1472219: case 152:
 1472220:                 r5 = r3.length;
 1472221:                 if(!(r5 > r0)) { _fun21805_ip = 163; continue _fun21805 }
 1472222: case 161:
 1472223:                 return r3;
 1472224: case 163:
 1472225:                 r3 = a0;
 1472226:                 r1 = null;
 1472227:                 if(!(r3 == r1)) { _fun21805_ip = 176; continue _fun21805 }
 1472228: case 172:
 1472229:                 r3 = _closure0_slot1;
 1472230: case 176:
 1472231:                 return r3;
 1472232:             }
 1472233:         };
 1472234:         r5['resolveNotificationIcon'] = r2;
 1472235:         r2 = a6;
 1472236:         r5 = r2[r0];
 1472237:         r2 = a1;
 1472238:         r2 = r2.bind(r1)(r5);
 1472239:         var _closure0_slot0 = r2;
 1472240:         r2 = '🔔';
 1472241:         var _closure0_slot1 = r2;
 1472242:         r0 = 200;
 1472243:         var _closure0_slot2 = r0;
 1472244:         r0 = 500;
 1472245:         var _closure0_slot3 = r0;
 1472246:         var _closure0_slot4 = r0;
 1472247:         r2 = '${message.icon}';
 1472248:         var _closure0_slot5 = r2;
 1472249:         r2 = /\$\{(message|topic)((?:\.[^.}]+)*)\}/g;
 1472250:         var _closure0_slot6 = r2;
 1472251:         r5 = r4.RegExp;
 1472252:         r11 = r2.source;
 1472253:         r4 = Object.create(r5.prototype);
 1472254:         r12 = r4;
 1472255:         r2 = new r13[r5](r12, r11);
 1472256:         r2 = r2 instanceof Object ? r2 : r4;
 1472257:         var _closure0_slot7 = r2;
 1472258:         return r1;
 1472259:     };
 1472260:     r3 = r8.bind(r2)(r3, r7, r6);
 1472261:     r8 = r0.__d;
 1472262:     r7 = 3039;
 1472263:     r6 = [53, 295, 2511, 2025, 2015, 2028, 230];
 1472264:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1472265:         _fun3046: for(var _fun3046_ip = 0; ; ) switch(_fun3046_ip) {
 1472266: case 0:
 1472267:             r4 = a1;
 1472268:             r8 = a5;
 1472269:             r3 = a6;
 1472270:             r1 = global;
 1472271:             r9 = r1.Object;
 1472272:             r7 = r9.defineProperty;
 1472273:             r6 = '__esModule';
 1472274:             r5 = {'value': true};
 1472275:             r5 = r7.bind(r9)(r8, r6, r5);
 1472276:             r7 = r1.Object;
 1472277:             r6 = r7.defineProperty;
 1472278:             r5 = {'enumerable': true, 'get': null};
 1472279:             r1 = function() { // Original name: get, environment: r2
 1472280:                 r0 = _closure0_slot11;
 1472281:                 return r0;
 1472282:             };
 1472283:             r5[1] = r1;
 1472284:             r1 = 'default';
 1472285:             r1 = r6.bind(r7)(r8, r1, r5);
 1472286:             r1 = r3[r0];
 1472287:             r0 = undefined;
 1472288:             r1 = r4.bind(r0)(r1);
 1472289:             var _closure0_slot0 = r1;
 1472290:             if(!r1) { _fun3046_ip = 108; continue _fun3046 }
 1472291: case 97:
 1472292:             r6 = r1.__esModule;
 1472293:             r5 = r1;
 1472294:             if(r6) { _fun3046_ip = 121; continue _fun3046 }
 1472295: case 108:
 1472296:             r6 = {'default': null};
 1472297:             r6[0] = r1;
 1472298:             r5 = r6;
 1472299: case 121:
 1472300:             var _closure0_slot1 = r5;
 1472301:             r5 = r3[r1];
 1472302:             r5 = r4.bind(r0)(r5);
 1472303:             var _closure0_slot2 = r5;
 1472304:             r5 = r3[r2];
 1472305:             r5 = r4.bind(r0)(r5);
 1472306:             var _closure0_slot3 = r5;
 1472307:             r5 = r3[r3];
 1472308:             r7 = r4.bind(r0)(r5);
 1472309:             var _closure0_slot4 = r7;
 1472310:             if(!r7) { _fun3046_ip = 178; continue _fun3046 }
 1472311: case 167:
 1472312:             r6 = r7.__esModule;
 1472313:             r5 = r7;
 1472314:             if(r6) { _fun3046_ip = 191; continue _fun3046 }
 1472315: case 178:
 1472316:             r6 = {'default': null};
 1472317:             r6[0] = r7;
 1472318:             r5 = r6;
 1472319: case 191:
 1472320:             var _closure0_slot5 = r5;
 1472321:             r5 = r3[r4];
 1472322:             r5 = r4.bind(r0)(r5);
 1472323:             var _closure0_slot6 = r5;
 1472324:             r5 = r3[r5];
 1472325:             r5 = r4.bind(r0)(r5);
 1472326:             var _closure0_slot7 = r5;
 1472327:             r3 = r3[r6];
 1472328:             r3 = r4.bind(r0)(r3);
 1472329:             var _closure0_slot8 = r3;
 1472330:             r3 = {'code': '(function FocusCameraJs1({x:x,y:y}){const[scheduleOnRN,focus]=this.__closure;scheduleOnRN(focus,{x:x,y:y});})'};
 1472331:             var _closure0_slot9 = r3;
 1472332:             r3 = {'code': '(function FocusCameraJs2(){const[focusX,focusY,focusOpacity,focusScale]=this.__closure;return{position:"absolute",left:focusX.value-35,top:focusY.value-35,width:70,height:70,borderWidth:2,borderColor:"#ffff00",borderRadius:4,opacity:focusOpacity.value,transform:[{scale:focusScale.value}],pointerEvents:"none"};})'};
 1472333:             var _closure0_slot10 = r3;
 1472334:             r3 = r1.forwardRef;
 1472335:             r1 = function(a0, a1) { // Environment: r2
 1472336:                 _fun21811: for(var _fun21811_ip = 0; ; ) switch(_fun21811_ip) {
 1472337: case 0:
 1472338:                     r7 = a0;
 1472339:                     r18 = r7.device;
 1472340:                     var _closure1_slot0 = r18;
 1472341:                     r10 = r7.style;
 1472342:                     r26 = {};
 1472343:                     r1 = null;
 1472344:                     r24 = Object.assign(Object.create(r1), {'device': 0, 'style': 0});
 1472345:                     r25 = r7;
 1472346:                     r16 = copyDataProperties(r27, r26, r25);
 1472347:                     r2 = undefined;
 1472348:                     var _closure1_slot1 = r2;
 1472349:                     var _closure1_slot2 = r2;
 1472350:                     var _closure1_slot3 = r2;
 1472351:                     var _closure1_slot4 = r2;
 1472352:                     var _closure1_slot5 = r2;
 1472353:                     r4 = _closure0_slot0;
 1472354:                     r5 = r4.useRef;
 1472355:                     r19 = r5.bind(r2)(r1);
 1472356:                     _closure1_slot1 = r19;
 1472357:                     r7 = r4.useImperativeHandle;
 1472358:                     r5 = function() { // Environment: r6
 1472359:                         r0 = _closure1_slot1;
 1472360:                         r0 = r0.current;
 1472361:                         return r0;
 1472362:                     };
 1472363:                     r4 = a1;
 1472364:                     r4 = r7.bind(r2)(r4, r5);
 1472365:                     r5 = _closure0_slot4;
 1472366:                     r4 = r5.useSharedValue;
 1472367:                     r0 = 0;
 1472368:                     r12 = r4.bind(r2)(r0);
 1472369:                     _closure1_slot2 = r12;
 1472370:                     r4 = r5.useSharedValue;
 1472371:                     r11 = r4.bind(r2)(r0);
 1472372:                     _closure1_slot3 = r11;
 1472373:                     r4 = r5.useSharedValue;
 1472374:                     r9 = r4.bind(r2)(r0);
 1472375:                     _closure1_slot4 = r9;
 1472376:                     r4 = r5.useSharedValue;
 1472377:                     r0 = 1;
 1472378:                     r4 = r4.bind(r2)(r0);
 1472379:                     _closure1_slot5 = r4;
 1472380:                     r7 = _closure0_slot1;
 1472381:                     r14 = r7.default;
 1472382:                     r13 = r14.useCallback;
 1472383:                     r7 = new Array(5);
 1472384:                     r7[0] = r18;
 1472385:                     r7[1] = r12;
 1472386:                     r7[2] = r11;
 1472387:                     r7[3] = r9;
 1472388:                     r7[4] = r4;
 1472389:                     r6 = function(a0) { // Environment: r6
 1472390:                         _fun30509: for(var _fun30509_ip = 0; ; ) switch(_fun30509_ip) {
 1472391: case 0:
 1472392:                             r4 = _closure1_slot1;
 1472393:                             r6 = r4.current;
 1472394:                             r2 = null;
 1472395:                             if(!(r6 != r2)) { _fun30509_ip = 284; continue _fun30509 }
 1472396: case 21:
 1472397:                             r4 = _closure1_slot0;
 1472398:                             if(!(r4 != r2)) { _fun30509_ip = 284; continue _fun30509 }
 1472399: case 32:
 1472400:                             r4 = r4.supportsFocus;
 1472401:                             if(!r4) { _fun30509_ip = 284; continue _fun30509 }
 1472402: case 44:
 1472403:                             r4 = a0;
 1472404:                             r5 = r6.focus;
 1472405:                             r5 = r5.bind(r6)(r4);
 1472406:                             r6 = _closure1_slot2;
 1472407:                             r5 = r4.x;
 1472408:                             r6['value'] = r5;
 1472409:                             r5 = _closure1_slot3;
 1472410:                             r4 = r4.y;
 1472411:                             r5['value'] = r4;
 1472412:                             r4 = _closure1_slot5;
 1472413:                             r0 = 1.5;
 1472414:                             r4['value'] = r0;
 1472415:                             r6 = _closure1_slot4;
 1472416:                             r3 = _closure0_slot4;
 1472417:                             r8 = r3.withSequence;
 1472418:                             r7 = r3.withTiming;
 1472419:                             r0 = 1;
 1472420:                             r2 = undefined;
 1472421:                             r5 = {'duration': 100};
 1472422:                             r7 = r7.bind(r2)(r0, r5);
 1472423:                             r9 = r3.withDelay;
 1472424:                             r10 = r3.withTiming;
 1472425:                             r1 = 0;
 1472426:                             r5 = {'duration': 200};
 1472427:                             r5 = r10.bind(r2)(r1, r5);
 1472428:                             r1 = 1000;
 1472429:                             r5 = r9.bind(r2)(r1, r5);
 1472430:                             r5 = r8.bind(r2)(r7, r5);
 1472431:                             r6['value'] = r5;
 1472432:                             r6 = r3.withSequence;
 1472433:                             r7 = r3.withTiming;
 1472434:                             r5 = {'duration': 200};
 1472435:                             r5 = r7.bind(r2)(r0, r5);
 1472436:                             r7 = r3.withDelay;
 1472437:                             r8 = r3.withTiming;
 1472438:                             r3 = {'duration': 0};
 1472439:                             r3 = r8.bind(r2)(r0, r3);
 1472440:                             r0 = 800;
 1472441:                             r3 = r7.bind(r2)(r0, r3);
 1472442:                             r3 = r6.bind(r2)(r5, r3);
 1472443:                             r4['value'] = r3;
 1472444:                             return r2;
 1472445: case 284:
 1472446:                             r2 = undefined;
 1472447:                             return r2;
 1472448:                         }
 1472449:                     };
 1472450:                     r6 = r13.bind(r14)(r6, r7);
 1472451:                     r7 = _closure0_slot3;
 1472452:                     r14 = r7.Gesture;
 1472453:                     r13 = r14.Tap;
 1472454:                     r14 = r13.bind(r14)();
 1472455:                     r13 = r14.onEnd;
 1472456:                     r17 = _closure0_slot9;
 1472457:                     r15 = new Array(3);
 1472458:                     r15[0] = r17;
 1472459:                     r17 = _closure0_slot7;
 1472460:                     r17 = r17.scheduleOnRN;
 1472461:                     r15[1] = r17;
 1472462:                     r15[2] = r6;
 1472463:                     var _closure1_slot0 = r2;
 1472464:                     var _closure1_slot1 = r2;
 1472465:                     r22 = r15;
 1472466:                     r17 = r22[Symbol.iterator];
 1472467:                     r22 = r17().next;
 1472468:                     r15 = r22;
 1472469:                     r20 = r15().value;
 1472470:                     r15 = r17;
 1472471:                     r1 = r15 === r2;
 1472472:                     r15 = undefined;
 1472473:                     if(r1) { _fun21811_ip = 322; continue _fun21811 }
 1472474: case 319:
 1472475:                     r15 = r20;
 1472476: case 322:
 1472477:                     r21 = undefined;
 1472478:                     if(r1) { _fun21811_ip = 355; continue _fun21811 }
 1472479: case 327:
 1472480:                     r20 = r22;
 1472481:                     r20 = r20().value;
 1472482:                     r23 = r17;
 1472483:                     r3 = r23 === r2;
 1472484:                     r21 = undefined;
 1472485:                     r1 = r3;
 1472486:                     if(r3) { _fun21811_ip = 355; continue _fun21811 }
 1472487: case 349:
 1472488:                     r21 = r20;
 1472489:                     r1 = r3;
 1472490: case 355:
 1472491:                     _closure1_slot0 = r21;
 1472492:                     r20 = undefined;
 1472493:                     if(r1) { _fun21811_ip = 389; continue _fun21811 }
 1472494: case 364:
 1472495:                     r22 = r22().value;
 1472496:                     r23 = r17;
 1472497:                     r3 = r23 === r2;
 1472498:                     r20 = undefined;
 1472499:                     r1 = r3;
 1472500:                     if(r3) { _fun21811_ip = 389; continue _fun21811 }
 1472501: case 383:
 1472502:                     r20 = r22;
 1472503:                     r1 = r3;
 1472504: case 389:
 1472505:                     _closure1_slot1 = r20;
 1472506:                     if(r1) { _fun21811_ip = 399; continue _fun21811 }
 1472507: case 396:
 1472508:                     r17.return();
 1472509: case 399:
 1472510:                     r6 = function(a0) { // Original name: FocusCameraJs1, environment: r6
 1472511:                         r2 = a0;
 1472512:                         r5 = r2.x;
 1472513:                         r4 = r2.y;
 1472514:                         r3 = _closure1_slot0;
 1472515:                         r2 = _closure1_slot1;
 1472516:                         r1 = {'x': null, 'y': null};
 1472517:                         r1[0] = r5;
 1472518:                         r1[1] = r4;
 1472519:                         r0 = undefined;
 1472520:                         r1 = r3.bind(r0)(r2, r1);
 1472521:                         return r0;
 1472522:                     };
 1472523:                     r17 = new Array(2);
 1472524:                     r17[0] = r21;
 1472525:                     r17[1] = r20;
 1472526:                     r6['__closure'] = r17;
 1472527:                     r0 = 3235013756088.0;
 1472528:                     r6['__workletHash'] = r0;
 1472529:                     r6['__initData'] = r15;
 1472530:                     r13 = r13.bind(r14)(r6);
 1472531:                     r5 = r5.useAnimatedStyle;
 1472532:                     r14 = _closure0_slot10;
 1472533:                     r6 = new Array(5);
 1472534:                     r6[0] = r14;
 1472535:                     r6[1] = r12;
 1472536:                     r6[2] = r11;
 1472537:                     r6[3] = r9;
 1472538:                     r6[4] = r4;
 1472539:                     var _closure1_slot0 = r2;
 1472540:                     var _closure1_slot1 = r2;
 1472541:                     var _closure1_slot2 = r2;
 1472542:                     var _closure1_slot3 = r2;
 1472543:                     r17 = r6;
 1472544:                     r9 = r17[Symbol.iterator];
 1472545:                     r17 = r9().next;
 1472546:                     r6 = r17;
 1472547:                     r11 = r6().value;
 1472548:                     r6 = r9;
 1472549:                     r1 = r6 === r2;
 1472550:                     r6 = undefined;
 1472551:                     if(r1) { _fun21811_ip = 533; continue _fun21811 }
 1472552: case 530:
 1472553:                     r6 = r11;
 1472554: case 533:
 1472555:                     r15 = undefined;
 1472556:                     if(r1) { _fun21811_ip = 566; continue _fun21811 }
 1472557: case 538:
 1472558:                     r11 = r17;
 1472559:                     r11 = r11().value;
 1472560:                     r12 = r9;
 1472561:                     r3 = r12 === r2;
 1472562:                     r15 = undefined;
 1472563:                     r1 = r3;
 1472564:                     if(r3) { _fun21811_ip = 566; continue _fun21811 }
 1472565: case 560:
 1472566:                     r15 = r11;
 1472567:                     r1 = r3;
 1472568: case 566:
 1472569:                     _closure1_slot0 = r15;
 1472570:                     r14 = undefined;
 1472571:                     if(r1) { _fun21811_ip = 603; continue _fun21811 }
 1472572: case 575:
 1472573:                     r11 = r17;
 1472574:                     r11 = r11().value;
 1472575:                     r12 = r9;
 1472576:                     r3 = r12 === r2;
 1472577:                     r14 = undefined;
 1472578:                     r1 = r3;
 1472579:                     if(r3) { _fun21811_ip = 603; continue _fun21811 }
 1472580: case 597:
 1472581:                     r14 = r11;
 1472582:                     r1 = r3;
 1472583: case 603:
 1472584:                     _closure1_slot1 = r14;
 1472585:                     r12 = undefined;
 1472586:                     if(r1) { _fun21811_ip = 640; continue _fun21811 }
 1472587: case 612:
 1472588:                     r11 = r17;
 1472589:                     r11 = r11().value;
 1472590:                     r20 = r9;
 1472591:                     r3 = r20 === r2;
 1472592:                     r12 = undefined;
 1472593:                     r1 = r3;
 1472594:                     if(r3) { _fun21811_ip = 640; continue _fun21811 }
 1472595: case 634:
 1472596:                     r12 = r11;
 1472597:                     r1 = r3;
 1472598: case 640:
 1472599:                     _closure1_slot2 = r12;
 1472600:                     r11 = undefined;
 1472601:                     if(r1) { _fun21811_ip = 674; continue _fun21811 }
 1472602: case 649:
 1472603:                     r17 = r17().value;
 1472604:                     r20 = r9;
 1472605:                     r3 = r20 === r2;
 1472606:                     r11 = undefined;
 1472607:                     r1 = r3;
 1472608:                     if(r3) { _fun21811_ip = 674; continue _fun21811 }
 1472609: case 668:
 1472610:                     r11 = r17;
 1472611:                     r1 = r3;
 1472612: case 674:
 1472613:                     _closure1_slot3 = r11;
 1472614:                     if(r1) { _fun21811_ip = 684; continue _fun21811 }
 1472615: case 681:
 1472616:                     r9.return();
 1472617: case 684:
 1472618:                     r4 = function() { // Original name: FocusCameraJs2, environment: r4
 1472619:                         r2 = {'position': 'absolute', 'left': null, 'top': null, 'width': 70, 'height': 70, 'borderWidth': 2, 'borderColor': '#ffff00', 'borderRadius': 4, 'opacity': null, 'transform': null, 'pointerEvents': 'none'};
 1472620:                         r4 = _closure1_slot0;
 1472621:                         r4 = r4.value;
 1472622:                         r0 = 35;
 1472623:                         r1 = r4 - r0;
 1472624:                         r2[1] = r1;
 1472625:                         r4 = _closure1_slot1;
 1472626:                         r4 = r4.value;
 1472627:                         r0 = r4 - r0;
 1472628:                         r2[2] = r0;
 1472629:                         r4 = _closure1_slot2;
 1472630:                         r4 = r4.value;
 1472631:                         r2[8] = r4;
 1472632:                         r4 = {'scale': null};
 1472633:                         r3 = _closure1_slot3;
 1472634:                         r3 = r3.value;
 1472635:                         r4[0] = r3;
 1472636:                         r3 = new Array(1);
 1472637:                         r3[0] = r4;
 1472638:                         r2[9] = r3;
 1472639:                         return r2;
 1472640:                     };
 1472641:                     r9 = new Array(4);
 1472642:                     r9[0] = r15;
 1472643:                     r9[1] = r14;
 1472644:                     r9[2] = r12;
 1472645:                     r9[3] = r11;
 1472646:                     r4['__closure'] = r9;
 1472647:                     r0 = 4954799782228.0;
 1472648:                     r4['__workletHash'] = r0;
 1472649:                     r4['__initData'] = r6;
 1472650:                     r11 = r5.bind(r2)(r4);
 1472651:                     r9 = _closure0_slot8;
 1472652:                     r6 = r9.jsxs;
 1472653:                     r17 = _closure0_slot2;
 1472654:                     r5 = r17.View;
 1472655:                     r4 = {'style': null, 'children': null};
 1472656:                     r4[0] = r10;
 1472657:                     r12 = r9.jsx;
 1472658:                     r10 = r7.GestureDetector;
 1472659:                     r7 = {'gesture': null, 'children': null};
 1472660:                     r7[0] = r13;
 1472661:                     r15 = r9.jsx;
 1472662:                     r13 = _closure0_slot6;
 1472663:                     r14 = r13.Camera;
 1472664:                     r13 = {'ref': null, 'device': null, 'style': null};
 1472665:                     r13[0] = r19;
 1472666:                     r13[1] = r18;
 1472667:                     r17 = r17.StyleSheet;
 1472668:                     r17 = r17.absoluteFill;
 1472669:                     r13[2] = r17;
 1472670:                     r26 = r13;
 1472671:                     r25 = r16;
 1472672:                     r16 = copyDataProperties(r27, r26);
 1472673:                     r13 = r15.bind(r2)(r14, r13);
 1472674:                     r7[1] = r13;
 1472675:                     r10 = r12.bind(r2)(r10, r7);
 1472676:                     r7 = new Array(2);
 1472677:                     r7[0] = r10;
 1472678:                     r10 = r9.jsx;
 1472679:                     r8 = _closure0_slot5;
 1472680:                     r8 = r8.default;
 1472681:                     r9 = r8.View;
 1472682:                     r8 = {'style': null};
 1472683:                     r8[0] = r11;
 1472684:                     r8 = r10.bind(r2)(r9, r8);
 1472685:                     r7[1] = r8;
 1472686:                     r4[1] = r7;
 1472687:                     r4 = r6.bind(r2)(r5, r4);
 1472688:                     return r4;
 1472689:                 }
 1472690:             };
 1472691:             r1 = r3.bind(r0)(r1);
 1472692:             var _closure0_slot11 = r1;
 1472693:             return r0;
 1472694:         }
 1472695:     };
 1472696:     r3 = r8.bind(r2)(r3, r7, r6);
 1472697:     r8 = r0.__d;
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
 1526076:                                 r1 = undefined;
 1526077:                                 return r1;
 1526078: case 124:
 1526079:                                 r1 = undefined;
 1526080:                                 return r1;
 1526081:                             }
 1526082:                         };
 1526083:                         r1 = r4.bind(r0)(r3, r2, r1);
 1526084:                         return r0;
 1526085:                     };
 1526086:                     r21[1] = r26;
 1526087:                     r28 = r11.jsx;
 1526088:                     r26 = _closure0_slot1;
 1526089:                     r27 = r26.default;
 1526090:                     r26 = {'name': 'ellipsis-h', 'size': 18, 'color': 'white', 'style': null};
 1526091:                     r29 = {'paddingHorizontal': 6};
 1526092:                     r26[3] = r29;
 1526093:                     r26 = r28.bind(r1)(r27, r26);
 1526094:                     r21[2] = r26;
 1526095:                     r23 = r24.bind(r1)(r23, r21);
 1526096:                     r21 = new Array(2);
 1526097:                     r21[0] = r23;
 1526098:                     r26 = r11.jsx;
 1526099:                     r24 = r22.TouchableOpacity;
 1526100:                     r23 = {'onPress': null, 'style': null, 'children': null};
 1526101:                     r27 = function() { // Original name: onPress, environment: r15
 1526102:                         r4 = _closure1_slot5;
 1526103:                         r3 = r4.navigate;
 1526104:                         r2 = {'triggerOnChange': null, 'onChange': null};
 1526105:                         r5 = _closure1_slot0;
 1526106:                         r5 = r5.triggerOnChange;
 1526107:                         r0 = !r5;
 1526108:                         r0 = !r0;
 1526109:                         r2[0] = r0;
 1526110:                         r1 = function(a0) { // Original name: onChange, environment: r1
 1526111:                             r2 = a0;
 1526112:                             var _closure2_slot0 = r2;
 1526113:                             r2 = _closure1_slot4;
 1526114:                             r0 = undefined;
 1526115:                             r1 = function(a0) { // Environment: r1
 1526116:                                 _fun38212: for(var _fun38212_ip = 0; ; ) switch(_fun38212_ip) {
 1526117: case 0:
 1526118:                                     r1 = global;
 1526119:                                     r3 = r1.JSON;
 1526120:                                     r2 = r3.parse;
 1526121:                                     r5 = r1.JSON;
 1526122:                                     r4 = r5.stringify;
 1526123:                                     r1 = a0;
 1526124:                                     r1 = r4.bind(r5)(r1);
 1526125:                                     r1 = r2.bind(r3)(r1);
 1526126:                                     r3 = _closure2_slot0;
 1526127:                                     r2 = _closure1_slot3;
 1526128:                                     r2 = r1[r2];
 1526129:                                     if(r3) { _fun38212_ip = 70; continue _fun38212 }
 1526130: case 59:
 1526131:                                     r3 = 'triggerOnChange';
 1526132:                                     r0 = delete r2[r3];
 1526133:                                     _fun38212_ip = 78; continue _fun38212;
 1526134: case 70:
 1526135:                                     r0 = true;
 1526136:                                     r2['triggerOnChange'] = r0;
 1526137: case 78:
 1526138:                                     return r1;
 1526139:                                 }
 1526140:                             };
 1526141:                             r1 = r2.bind(r0)(r1);
 1526142:                             return r0;
 1526143:                         };
 1526144:                         r2[1] = r1;
 1526145:                         r1 = 'Rule Trigger';
 1526146:                         r1 = r3.bind(r4)(r1, r2);
 1526147:                         return r1;
 1526148:                     };
 1526149:                     r23[0] = r27;
 1526150:                     r27 = {'paddingHorizontal': 6, 'paddingVertical': 4};
 1526151:                     r23[1] = r27;
 1526152:                     r29 = r11.jsx;
 1526153:                     r28 = r22.View;
 1526154:                     r27 = {'style': null, 'children': null};
 1526155:                     r30 = {'paddingHorizontal': 6, 'height': 22, 'borderRadius': 6, 'borderWidth': 1.5, 'borderColor': 'white', 'alignItems': 'center', 'justifyContent': 'center'};
 1526156:                     r27[0] = r30;
 1526157:                     r32 = r11.jsx;
 1526158:                     r31 = r22.Text;
 1526159:                     r30 = {'style': null, 'children': null};
 1526160:                     r33 = {'color': 'white', 'fontSize': 12, 'fontWeight': 'bold', 'lineHeight': 13, 'includeFontPadding': false, 'textAlignVertical': 'center'};
 1526161:                     r30[0] = r33;
 1526162:                     r34 = r25.triggerOnChange;
 1526163:                     r33 = '∞';
 1526164:                     if(!r34) { _fun22613_ip = 704; continue _fun22613 }
 1526165: case 700:
 1526166:                     r33 = '𝚫';
 1526167: case 704:
 1526168:                     r30[1] = r33;
 1526169:                     r30 = r32.bind(r1)(r31, r30);
 1526170:                     r27[1] = r30;
 1526171:                     r27 = r29.bind(r1)(r28, r27);
 1526172:                     r23[2] = r27;
 1526173:                     r23 = r26.bind(r1)(r24, r23);
 1526174:                     r21[1] = r23;
 1526175:                     r10[1] = r21;
 1526176:                     r10 = r20.bind(r1)(r19, r10);
 1526177:                     r10 = r14.bind(r1)(r2, r10);
 1526178:                     r9[1] = r10;
 1526179:                     r6[1] = r9;
 1526180:                     r7 = r8.bind(r1)(r7, r6);
 1526181:                     r6 = new Array(2);
 1526182:                     r6[0] = r7;
 1526183:                     r9 = r11.jsxs;
 1526184:                     r8 = r22.View;
 1526185:                     r7 = {'style': null, 'children': null};
 1526186:                     r10 = {'marginVertical': 5};
 1526187:                     r7[0] = r10;
 1526188:                     r14 = r11.jsx;
 1526189:                     r21 = _closure0_slot22;
 1526190:                     r10 = {'label': 'IF', 'accentColor': null};
 1526191:                     r10[1] = r18;
 1526192:                     r14 = r14.bind(r1)(r21, r10);
 1526193:                     r10 = new Array(6);
 1526194:                     r10[0] = r14;
 1526195:                     r20 = r11.jsx;
 1526196:                     r19 = r22.ScrollView;
 1526197:                     r14 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'children': null};
 1526198:                     r26 = r11.jsx;
 1526199:                     r24 = r22.View;
 1526200:                     r23 = {'onStartShouldSetResponder': null, 'children': null};
 1526201:                     r27 = function() { // Original name: onStartShouldSetResponder
 1526202:                         r0 = true;
 1526203:                         return r0;
 1526204:                     };
 1526205:                     r23[0] = r27;
 1526206:                     r29 = r25.if;
 1526207:                     r28 = r29.map;
 1526208:                     r27 = function(a0, a1) { // Environment: r15
 1526209:                         r6 = a1;
 1526210:                         var _closure2_slot0 = r6;
 1526211:                         r3 = _closure0_slot18;
 1526212:                         r4 = r3.jsx;
 1526213:                         r3 = _closure0_slot26;
 1526214:                         r2 = {'viewOnly': null, 'item': null, 'accentColor': null, 'showActionSheetWithOptions': null, 'navigation': null, 'onChange': null};
 1526215:                         r7 = _closure1_slot6;
 1526216:                         r2[0] = r7;
 1526217:                         r7 = a0;
 1526218:                         r2[1] = r7;
 1526219:                         r7 = _closure1_slot1;
 1526220:                         r2[2] = r7;
 1526221:                         r7 = _closure1_slot2;
 1526222:                         r2[3] = r7;
 1526223:                         r5 = _closure1_slot5;
 1526224:                         r2[4] = r5;
 1526225:                         r1 = function(a0) { // Original name: onChange, environment: r1
 1526226:                             r2 = a0;
 1526227:                             var _closure3_slot0 = r2;
 1526228:                             r2 = _closure1_slot4;
 1526229:                             r0 = undefined;
 1526230:                             r1 = function(a0) { // Environment: r1
 1526231:                                 _fun38213: for(var _fun38213_ip = 0; ; ) switch(_fun38213_ip) {
 1526232: case 0:
 1526233:                                     r2 = global;
 1526234:                                     r4 = r2.JSON;
 1526235:                                     r3 = r4.parse;
 1526236:                                     r6 = r2.JSON;
 1526237:                                     r5 = r6.stringify;
 1526238:                                     r2 = a0;
 1526239:                                     r2 = r5.bind(r6)(r2);
 1526240:                                     r2 = r3.bind(r4)(r2);
 1526241:                                     r5 = _closure3_slot0;
 1526242:                                     r1 = null;
 1526243:                                     if(!(r5 != r1)) { _fun38213_ip = 81; continue _fun38213 }
 1526244: case 51:
 1526245:                                     r3 = _closure1_slot3;
 1526246:                                     r3 = r2[r3];
 1526247:                                     r4 = r3.if;
 1526248:                                     r3 = _closure2_slot0;
 1526249:                                     r4[r3] = r5;
 1526250:                                     _fun38213_ip = 120; continue _fun38213;
 1526251: case 81:
 1526252:                                     r3 = _closure1_slot3;
 1526253:                                     r3 = r2[r3];
 1526254:                                     r5 = r3.if;
 1526255:                                     r4 = r5.splice;
 1526256:                                     r3 = _closure2_slot0;
 1526257:                                     r0 = 1;
 1526258:                                     r3 = r4.bind(r5)(r3, r0);
 1526259: case 120:
 1526260:                                     return r2;
 1526261:                                 }
 1526262:                             };
 1526263:                             r1 = r2.bind(r0)(r1);
 1526264:                             return r0;
 1526265:                         };
 1526266:                         r2[5] = r1;
 1526267:                         r1 = global;
 1526268:                         r1 = r1.HermesInternal;
 1526269:                         r5 = r1.concat;
 1526270:                         r1 = 'if-';
 1526271:                         r1 = r5.bind(r1)(r6);
 1526272:                         r0 = undefined;
 1526273:                         r1 = r4.bind(r0)(r3, r2, r1);
 1526274:                         return r1;
 1526275:                     };
 1526276:                     r27 = r28.bind(r29)(r27);
 1526277:                     r23[1] = r27;
 1526278:                     r23 = r26.bind(r1)(r24, r23);
 1526279:                     r14[2] = r23;
 1526280:                     r14 = r20.bind(r1)(r19, r14);
 1526281:                     r10[1] = r14;
 1526282:                     r20 = r12.renderIf;
 1526283:                     r2 = !r13;
 1526284:                     r23 = r11.jsx;
 1526285:                     r14 = _closure0_slot35;
 1526286:                     r19 = {'label': 'Add Condition', 'accentColor': null, 'showActionSheetWithOptions': null, 'title': 'Add New If Condition', 'message': 'Add a new condition to be evaluated based on sensor, time or location. Note that all conditions within the same rule block need all be simultaneously true for the rule to be triggered.', 'options': null, 'onChange': null};
 1526287:                     r19[1] = r18;
 1526288:                     r19[2] = r16;
 1526289:                     r17 = _closure0_slot13;
 1526290:                     r24 = r17.ifTypes;
 1526291:                     r19[5] = r24;
 1526292:                     r24 = function(a0) { // Original name: onChange, environment: r15
 1526293:                         r2 = a0;
 1526294:                         var _closure2_slot0 = r2;
 1526295:                         r2 = _closure1_slot4;
 1526296:                         r0 = undefined;
 1526297:                         r1 = function(a0) { // Environment: r1
 1526298:                             _fun36188: for(var _fun36188_ip = 0; ; ) switch(_fun36188_ip) {
 1526299: case 0:
 1526300:                                 r1 = a0;
 1526301:                                 r5 = _closure1_slot3;
 1526302:                                 r2 = r1[r5];
 1526303:                                 r2 = r2.if;
 1526304:                                 r3 = r2.length;
 1526305:                                 r0 = _closure0_slot20;
 1526306:                                 if(!(!(r3 >= r0))) { _fun36188_ip = 100; continue _fun36188 }
 1526307: case 36:
 1526308:                                 r3 = global;
 1526309:                                 r7 = r3.JSON;
 1526310:                                 r6 = r7.parse;
 1526311:                                 r8 = r3.JSON;
 1526312:                                 r3 = r8.stringify;
 1526313:                                 r3 = r3.bind(r8)(r1);
 1526314:                                 r3 = r6.bind(r7)(r3);
 1526315:                                 r5 = r3[r5];
 1526316:                                 r6 = r5.if;
 1526317:                                 r5 = r6.push;
 1526318:                                 r4 = _closure2_slot0;
 1526319:                                 r4 = r5.bind(r6)(r4);
 1526320:                                 return r3;
 1526321: case 100:
 1526322:                                 r2 = _closure0_slot4;
 1526323:                                 r5 = r2.Alert;
 1526324:                                 r4 = r5.alert;
 1526325:                                 r2 = global;
 1526326:                                 r2 = r2.HermesInternal;
 1526327:                                 r6 = r2.concat;
 1526328:                                 r3 = '.';
 1526329:                                 r2 = 'Maximum number of conditions per rule is ';
 1526330:                                 r3 = r6.bind(r2)(r0, r3);
 1526331:                                 r2 = 'Maximum Conditions Reached';
 1526332:                                 r2 = r4.bind(r5)(r2, r3);
 1526333:                                 return r1;
 1526334:                             }
 1526335:                         };
 1526336:                         r1 = r2.bind(r0)(r1);
 1526337:                         return r0;
 1526338:                     };
 1526339:                     r19[6] = r24;
 1526340:                     r19 = r23.bind(r1)(r14, r19);
 1526341:                     r19 = r20.bind(r1)(r2, r19);
 1526342:                     r10[2] = r19;
 1526343:                     r20 = r11.jsx;
 1526344:                     r19 = {'label': 'THEN', 'accentColor': null};
 1526345:                     r19[1] = r18;
 1526346:                     r19 = r20.bind(r1)(r21, r19);
 1526347:                     r10[3] = r19;
 1526348:                     r21 = r11.jsx;
 1526349:                     r20 = r22.ScrollView;
 1526350:                     r19 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'children': null};
 1526351:                     r24 = r11.jsx;
 1526352:                     r23 = r22.View;
 1526353:                     r22 = {'onStartShouldSetResponder': null, 'children': null};
 1526354:                     r26 = function() { // Original name: onStartShouldSetResponder
 1526355:                         r0 = true;
 1526356:                         return r0;
 1526357:                     };
 1526358:                     r22[0] = r26;
 1526359:                     r27 = r25.then;
 1526360:                     r26 = r27.map;
 1526361:                     r25 = function(a0, a1) { // Environment: r15
 1526362:                         r6 = a1;
 1526363:                         var _closure2_slot0 = r6;
 1526364:                         r3 = _closure0_slot18;
 1526365:                         r4 = r3.jsx;
 1526366:                         r3 = _closure0_slot27;
 1526367:                         r2 = {'item': null, 'viewOnly': null, 'accentColor': null, 'showActionSheetWithOptions': null, 'navigation': null, 'onChange': null};
 1526368:                         r7 = a0;
 1526369:                         r2[0] = r7;
 1526370:                         r7 = _closure1_slot6;
 1526371:                         r2[1] = r7;
 1526372:                         r7 = _closure1_slot1;
 1526373:                         r2[2] = r7;
 1526374:                         r7 = _closure1_slot2;
 1526375:                         r2[3] = r7;
 1526376:                         r5 = _closure1_slot5;
 1526377:                         r2[4] = r5;
 1526378:                         r1 = function(a0) { // Original name: onChange, environment: r1
 1526379:                             r2 = a0;
 1526380:                             var _closure3_slot0 = r2;
 1526381:                             r2 = _closure1_slot4;
 1526382:                             r0 = undefined;
 1526383:                             r1 = function(a0) { // Environment: r1
 1526384:                                 _fun38214: for(var _fun38214_ip = 0; ; ) switch(_fun38214_ip) {
 1526385: case 0:
 1526386:                                     r2 = global;
 1526387:                                     r4 = r2.JSON;
 1526388:                                     r3 = r4.parse;
 1526389:                                     r6 = r2.JSON;
 1526390:                                     r5 = r6.stringify;
 1526391:                                     r2 = a0;
 1526392:                                     r2 = r5.bind(r6)(r2);
 1526393:                                     r2 = r3.bind(r4)(r2);
 1526394:                                     r5 = _closure3_slot0;
 1526395:                                     r1 = null;
 1526396:                                     if(!(r5 != r1)) { _fun38214_ip = 80; continue _fun38214 }
 1526397: case 51:
 1526398:                                     r3 = _closure1_slot3;
 1526399:                                     r3 = r2[r3];
 1526400:                                     r4 = r3.then;
 1526401:                                     r3 = _closure2_slot0;
 1526402:                                     r4[r3] = r5;
 1526403:                                     _fun38214_ip = 118; continue _fun38214;
 1526404: case 80:
 1526405:                                     r3 = _closure1_slot3;
 1526406:                                     r3 = r2[r3];
 1526407:                                     r5 = r3.then;
 1526408:                                     r4 = r5.splice;
 1526409:                                     r3 = _closure2_slot0;
 1526410:                                     r0 = 1;
 1526411:                                     r3 = r4.bind(r5)(r3, r0);
 1526412: case 118:
 1526413:                                     return r2;
 1526414:                                 }
 1526415:                             };
 1526416:                             r1 = r2.bind(r0)(r1);
 1526417:                             return r0;
 1526418:                         };
 1526419:                         r2[5] = r1;
 1526420:                         r1 = global;
 1526421:                         r1 = r1.HermesInternal;
 1526422:                         r5 = r1.concat;
 1526423:                         r1 = 'then-';
 1526424:                         r1 = r5.bind(r1)(r6);
 1526425:                         r0 = undefined;
 1526426:                         r1 = r4.bind(r0)(r3, r2, r1);
 1526427:                         return r1;
 1526428:                     };
 1526429:                     r25 = r26.bind(r27)(r25);
 1526430:                     r22[1] = r25;
 1526431:                     r22 = r24.bind(r1)(r23, r22);
 1526432:                     r19[2] = r22;
 1526433:                     r19 = r21.bind(r1)(r20, r19);
 1526434:                     r10[4] = r19;
 1526435:                     r12 = r12.renderIf;
 1526436:                     r2 = !r13;
 1526437:                     r13 = r11.jsx;
 1526438:                     r11 = {'label': 'Add Action', 'accentColor': null, 'title': 'Add New Action', 'message': 'Add an action to be triggered when all conditions within the same rule block are simultaneously true.', 'options': null, 'showActionSheetWithOptions': null, 'onChange': null};
 1526439:                     r11[1] = r18;
 1526440:                     r17 = r17.thenTypes;
 1526441:                     r11[4] = r17;
 1526442:                     r11[5] = r16;
 1526443:                     r15 = function(a0) { // Original name: onChange, environment: r15
 1526444:                         r2 = a0;
 1526445:                         var _closure2_slot0 = r2;
 1526446:                         r2 = _closure1_slot4;
 1526447:                         r0 = undefined;
 1526448:                         r1 = function(a0) { // Environment: r1
 1526449:                             _fun36190: for(var _fun36190_ip = 0; ; ) switch(_fun36190_ip) {
 1526450: case 0:
 1526451:                                 r1 = a0;
 1526452:                                 r5 = _closure1_slot3;
 1526453:                                 r2 = r1[r5];
 1526454:                                 r2 = r2.then;
 1526455:                                 r3 = r2.length;
 1526456:                                 r0 = _closure0_slot21;
 1526457:                                 if(!(!(r3 >= r0))) { _fun36190_ip = 98; continue _fun36190 }
 1526458: case 35:
 1526459:                                 r3 = global;
 1526460:                                 r7 = r3.JSON;
 1526461:                                 r6 = r7.parse;
 1526462:                                 r8 = r3.JSON;
 1526463:                                 r3 = r8.stringify;
 1526464:                                 r3 = r3.bind(r8)(r1);
 1526465:                                 r3 = r6.bind(r7)(r3);
 1526466:                                 r5 = r3[r5];
 1526467:                                 r6 = r5.then;
 1526468:                                 r5 = r6.push;
 1526469:                                 r4 = _closure2_slot0;
 1526470:                                 r4 = r5.bind(r6)(r4);
 1526471:                                 return r3;
 1526472: case 98:
 1526473:                                 r2 = _closure0_slot4;
 1526474:                                 r5 = r2.Alert;
 1526475:                                 r4 = r5.alert;
 1526476:                                 r2 = global;
 1526477:                                 r2 = r2.HermesInternal;
 1526478:                                 r6 = r2.concat;
 1526479:                                 r3 = '.';
 1526480:                                 r2 = 'Maximum number of actions per rule is ';
 1526481:                                 r3 = r6.bind(r2)(r0, r3);
 1526482:                                 r2 = 'Maximum Actions Reached';
 1526483:                                 r2 = r4.bind(r5)(r2, r3);
 1526484:                                 return r1;
 1526485:                             }
 1526486:                         };
 1526487:                         r1 = r2.bind(r0)(r1);
 1526488:                         return r0;
 1526489:                     };
 1526490:                     r11[6] = r15;
 1526491:                     r11 = r13.bind(r1)(r14, r11);
 1526492:                     r11 = r12.bind(r1)(r2, r11);
 1526493:                     r10[5] = r11;
 1526494:                     r7[1] = r10;
 1526495:                     r7 = r9.bind(r1)(r8, r7);
 1526496:                     r6[1] = r7;
 1526497:                     r3[1] = r6;
 1526498:                     r3 = r5.bind(r1)(r4, r3);
 1526499:                     return r3;
 1526500:                 }
 1526501:             };
 1526502:             var _closure0_slot28 = r6;
 1526503:             r1 = undefined;
 1526504:             r3 = function(a0) { // Original name: hasEmptyRule
 1526505:                 _fun22614: for(var _fun22614_ip = 0; ; ) switch(_fun22614_ip) {
 1526506: case 0:
 1526507:                     r3 = a0;
 1526508:                     r4 = r3.then;
 1526509:                     r4 = r4.length;
 1526510:                     r0 = 0;
 1526511:                     r1 = r4 === r0;
 1526512:                     if(r1) { _fun22614_ip = 37; continue _fun22614 }
 1526513: case 22:
 1526514:                     r3 = r3.if;
 1526515:                     r3 = r3.length;
 1526516:                     r1 = r3 === r0;
 1526517: case 37:
 1526518:                     return r1;
 1526519:                 }
 1526520:             };
 1526521:             var _closure0_slot29 = r3;
 1526522:             r3 = function(a0) { // Original name: isValidState, environment: r2
 1526523:                 _fun22615: for(var _fun22615_ip = 0; ; ) switch(_fun22615_ip) {
 1526524: case 0:
 1526525:                     r3 = a0;
 1526526:                     r0 = null;
 1526527:                     if(!(r3 != r0)) { _fun22615_ip = 95; continue _fun22615 }
 1526528: case 9:
 1526529:                     r2 = global;
 1526530:                     r5 = r2.Array;
 1526531:                     r4 = r5.isArray;
 1526532:                     r4 = r4.bind(r5)(r3);
 1526533:                     if(r4) { _fun22615_ip = 78; continue _fun22615 }
 1526534: case 33:
 1526535:                     if(!((typeof r3 !== 'function' && r3 !== null))) { _fun22615_ip = 45; continue _fun22615 }
 1526536: case 41:
 1526537:                     r0 = true;
 1526538:                     return r0;
 1526539: case 45:
 1526540:                     r4 = r2.Object;
 1526541:                     r2 = r4.values;
 1526542:                     r5 = r2.bind(r4)(r3);
 1526543:                     r4 = r5.every;
 1526544:                     r2 = _closure0_slot30;
 1526545:                     r2 = r4.bind(r5)(r2);
 1526546:                     return r2;
 1526547: case 78:
 1526548:                     r2 = r3.every;
 1526549:                     r1 = _closure0_slot30;
 1526550:                     r1 = r2.bind(r3)(r1);
 1526551:                     return r1;
 1526552: case 95:
 1526553:                     r0 = false;
 1526554:                     return r0;
 1526555:                 }
 1526556:             };
 1526557:             var _closure0_slot30 = r3;
 1526558:             r3 = function(a0, a1) { // Original name: getRuleKey, environment: r2
 1526559:                 _fun22616: for(var _fun22616_ip = 0; ; ) switch(_fun22616_ip) {
 1526560: case 0:
 1526561:                     r5 = a0;
 1526562:                     r0 = null;
 1526563:                     if(!(r5 != r0)) { _fun22616_ip = 90; continue _fun22616 }
 1526564: case 9:
 1526565:                     if(!((typeof r5 === 'function' || r5 === null))) { _fun22616_ip = 90; continue _fun22616 }
 1526566: case 17:
 1526567:                     r4 = _closure0_slot31;
 1526568:                     r1 = r4.get;
 1526569:                     r1 = r1.bind(r4)(r5);
 1526570:                     if(!(r1 == r0)) { _fun22616_ip = 88; continue _fun22616 }
 1526571: case 38:
 1526572:                     r2 = _closure0_slot32;
 1526573:                     r6 = parseFloat(r2);
 1526574:                     r2 = r6 + 1;
 1526575:                     _closure0_slot32 = r2;
 1526576:                     r2 = global;
 1526577:                     r2 = r2.HermesInternal;
 1526578:                     r3 = r2.concat;
 1526579:                     r2 = 'rule-';
 1526580:                     r2 = r3.bind(r2)(r6);
 1526581:                     r3 = r4.set;
 1526582:                     r3 = r3.bind(r4)(r5, r2);
 1526583:                     r1 = r2;
 1526584: case 88:
 1526585:                     return r1;
 1526586: case 90:
 1526587:                     r2 = a1;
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
 1528586:                 r10[0] = r13;
 1528587:                 r1 = undefined;
 1528588:                 r10 = r12.bind(r1)(r11, r10);
 1528589:                 r5[1] = r10;
 1528590:                 r8 = r9.bind(r1)(r8, r5);
 1528591:                 r5 = new Array(2);
 1528592:                 r5[0] = r8;
 1528593:                 r8 = r7.jsx;
 1528594:                 r7 = r6.View;
 1528595:                 r6 = {'style': null};
 1528596:                 r9 = {'height': 50};
 1528597:                 r6[0] = r9;
 1528598:                 r6 = r8.bind(r1)(r7, r6);
 1528599:                 r5[1] = r6;
 1528600:                 r2[0] = r5;
 1528601:                 r2 = r4.bind(r1)(r3, r2);
 1528602:                 return r2;
 1528603:             };
 1528604:             var _closure0_slot14 = r6;
 1528605:             r6 = function() { // Original name: WhatAreRulesFor, environment: r2
 1528606:                 r10 = _closure0_slot9;
 1528607:                 r4 = r10.jsx;
 1528608:                 r9 = _closure0_slot0;
 1528609:                 r3 = r9.View;
 1528610:                 r2 = {'children': null};
 1528611:                 r7 = r10.jsxs;
 1528612:                 r6 = r9.View;
 1528613:                 r5 = {'style': null, 'children': null};
 1528614:                 r8 = {'paddingHorizontal': 15, 'paddingVertical': 10, 'borderRadius': 10, 'marginHorizontal': 20, 'marginBottom': 10, 'borderColor': null, 'borderWidth': 1.5};
 1528615:                 r13 = _closure0_slot1;
 1528616:                 r11 = r13.default;
 1528617:                 r11 = r11.grey3;
 1528618:                 r8[5] = r11;
 1528619:                 r5[0] = r8;
 1528620:                 r12 = r10.jsxs;
 1528621:                 r11 = r9.View;
 1528622:                 r8 = {'style': null, 'children': null};
 1528623:                 r15 = {'flexDirection': 'row', 'alignItems': 'center'};
 1528624:                 r8[0] = r15;
 1528625:                 r17 = r10.jsx;
 1528626:                 r15 = _closure0_slot5;
 1528627:                 r16 = r15.default;
 1528628:                 r15 = {'name': 'info-circle', 'size': 16, 'color': null, 'style': null};
 1528629:                 r18 = r13.default;
 1528630:                 r18 = r18.grey3;
 1528631:                 r15[2] = r18;
 1528632:                 r18 = {'marginRight': 6};
 1528633:                 r15[3] = r18;
 1528634:                 r1 = undefined;
 1528635:                 r16 = r17.bind(r1)(r16, r15);
 1528636:                 r15 = new Array(2);
 1528637:                 r15[0] = r16;
 1528638:                 r18 = r10.jsx;
 1528639:                 r17 = r9.Text;
 1528640:                 r16 = {'style': null, 'children': 'Example Uses for Rules'};
 1528641:                 r19 = {};
 1528642:                 r14 = _closure0_slot16;
 1528643:                 r21 = r14.title;
 1528644:                 r22 = r19;
 1528645:                 r20 = copyDataProperties(r23, r22);
 1528646:                 r20 = r13.default;
 1528647:                 r20 = r20.grey3;
 1528648:                 r19['color'] = r20;
 1528649:                 r0 = 16;
 1528650:                 r19['fontSize'] = r0;
 1528651:                 r16[0] = r19;
 1528652:                 r16 = r18.bind(r1)(r17, r16);
 1528653:                 r15[1] = r16;
 1528654:                 r8[1] = r15;
 1528655:                 r11 = r12.bind(r1)(r11, r8);
 1528656:                 r8 = new Array(2);
 1528657:                 r8[0] = r11;
 1528658:                 r11 = r10.jsx;
 1528659:                 r10 = r9.Text;
 1528660:                 r9 = {'style': null, 'children': '- Start recording when entering a region.\n- Increase sampling at certain hours.\n- Start recording when acceleration is high.\n- Start recording when heart rate is low.\n- Stop a recording when joining a wifi network.\n- Reduce sampling when battery is low.\n- Ignore readings if GPS accuracy is low.\n- Start recording when reaching an altitude.'};
 1528661:                 r12 = {};
 1528662:                 r21 = r14.subtitle;
 1528663:                 r22 = r12;
 1528664:                 r14 = copyDataProperties(r23, r22);
 1528665:                 r13 = r13.default;
 1528666:                 r13 = r13.grey3;
 1528667:                 r12['color'] = r13;
 1528668:                 r0 = 14;
 1528669:                 r12['fontSize'] = r0;
 1528670:                 r0 = 20;
 1528671:                 r12['lineHeight'] = r0;
 1528672:                 r9[0] = r12;
 1528673:                 r9 = r11.bind(r1)(r10, r9);
 1528674:                 r8[1] = r9;
 1528675:                 r5[1] = r8;
 1528676:                 r5 = r7.bind(r1)(r6, r5);
 1528677:                 r2[0] = r5;
 1528678:                 r2 = r4.bind(r1)(r3, r2);
 1528679:                 return r2;
 1528680:             };
 1528681:             var _closure0_slot15 = r6;
 1528682:             r10 = global;
 1528683:             r9 = r10.Object;
 1528684:             r8 = r9.defineProperty;
 1528685:             r7 = '__esModule';
 1528686:             r6 = {'value': true};
 1528687:             r6 = r8.bind(r9)(r5, r7, r6);
 1528688:             r9 = r10.Object;
 1528689:             r8 = r9.defineProperty;
 1528690:             r7 = {'enumerable': true, 'get': null};
 1528691:             r6 = function() { // Original name: get, environment: r2
 1528692:                 r0 = _closure0_slot12;
 1528693:                 return r0;
 1528694:             };
 1528695:             r7[1] = r6;
 1528696:             r6 = 'default';
 1528697:             r6 = r8.bind(r9)(r5, r6, r7);
 1528698:             r5['GoodToKnow'] = r1;
 1528699:             r1 = r3[r0];
 1528700:             r0 = undefined;
 1528701:             r1 = r4.bind(r0)(r1);
 1528702:             r1 = r3[r1];
 1528703:             r1 = r4.bind(r0)(r1);
 1528704:             var _closure0_slot0 = r1;
 1528705:             r5 = r3[r2];
 1528706:             r7 = r4.bind(r0)(r5);
 1528707:             if(!r7) { _fun3128_ip = 168; continue _fun3128 }
 1528708: case 157:
 1528709:             r5 = r7.__esModule;
 1528710:             r6 = r7;
 1528711:             if(r5) { _fun3128_ip = 181; continue _fun3128 }
 1528712: case 168:
 1528713:             r5 = {'default': null};
 1528714:             r5[0] = r7;
 1528715:             r6 = r5;
 1528716: case 181:
 1528717:             var _closure0_slot1 = r6;
 1528718:             r5 = r3[r3];
 1528719:             r5 = r4.bind(r0)(r5);
 1528720:             var _closure0_slot2 = r5;
 1528721:             r5 = r3[r4];
 1528722:             r5 = r4.bind(r0)(r5);
 1528723:             var _closure0_slot3 = r5;
 1528724:             r5 = r3[r5];
 1528725:             r5 = r4.bind(r0)(r5);
 1528726:             var _closure0_slot4 = r5;
 1528727:             r5 = r3[r6];
 1528728:             r8 = r4.bind(r0)(r5);
 1528729:             if(!r8) { _fun3128_ip = 247; continue _fun3128 }
 1528730: case 236:
 1528731:             r7 = r8.__esModule;
 1528732:             r5 = r8;
 1528733:             if(r7) { _fun3128_ip = 260; continue _fun3128 }
 1528734: case 247:
 1528735:             r7 = {'default': null};
 1528736:             r7[0] = r8;
 1528737:             r5 = r7;
 1528738: case 260:
 1528739:             var _closure0_slot5 = r5;
 1528740:             r5 = r3[r7];
 1528741:             r8 = r4.bind(r0)(r5);
 1528742:             if(!r8) { _fun3128_ip = 287; continue _fun3128 }
 1528743: case 276:
 1528744:             r7 = r8.__esModule;
 1528745:             r5 = r8;
 1528746:             if(r7) { _fun3128_ip = 300; continue _fun3128 }
 1528747: case 287:
 1528748:             r7 = {'default': null};
 1528749:             r7[0] = r8;
 1528750:             r5 = r7;
 1528751: case 300:
 1528752:             var _closure0_slot6 = r5;
 1528753:             r5 = r3[r8];
 1528754:             r8 = r4.bind(r0)(r5);
 1528755:             var _closure0_slot0 = r8;
 1528756:             var _closure0_slot1 = r0;
 1528757:             if(!r8) { _fun3128_ip = 338; continue _fun3128 }
 1528758: case 327:
 1528759:             r7 = r8.__esModule;
 1528760:             r5 = r8;
 1528761:             if(r7) { _fun3128_ip = 387; continue _fun3128 }
 1528762: case 338:
 1528763:             r7 = {};
 1528764:             _closure0_slot1 = r7;
 1528765:             if(!r8) { _fun3128_ip = 378; continue _fun3128 }
 1528766: case 347:
 1528767:             r11 = r10.Object;
 1528768:             r10 = r11.keys;
 1528769:             r11 = r10.bind(r11)(r8);
 1528770:             r10 = r11.forEach;
 1528771:             r9 = function(a0) { // Environment: r9
 1528772:                 _fun30950: for(var _fun30950_ip = 0; ; ) switch(_fun30950_ip) {
 1528773: case 0:
 1528774:                     r5 = a0;
 1528775:                     var _closure1_slot0 = r5;
 1528776:                     r1 = 'default';
 1528777:                     if(!(r5 !== r1)) { _fun30950_ip = 96; continue _fun30950 }
 1528778: case 18:
 1528779:                     r3 = global;
 1528780:                     r6 = r3.Object;
 1528781:                     r4 = r6.getOwnPropertyDescriptor;
 1528782:                     r1 = _closure0_slot0;
 1528783:                     r1 = r4.bind(r6)(r1, r5);
 1528784:                     r4 = r3.Object;
 1528785:                     r3 = r4.defineProperty;
 1528786:                     r2 = _closure0_slot1;
 1528787:                     r6 = r1.get;
 1528788:                     if(r6) { _fun30950_ip = 85; continue _fun30950 }
 1528789: case 67:
 1528790:                     r6 = {'enumerable': true, 'get': null};
 1528791:                     r7 = function() { // Original name: get, environment: r7
 1528792:                         r1 = _closure0_slot0;
 1528793:                         r0 = _closure1_slot0;
 1528794:                         r0 = r1[r0];
 1528795:                         return r0;
 1528796:                     };
 1528797:                     r6[1] = r7;
 1528798:                     r1 = r6;
 1528799: case 85:
 1528800:                     r1 = r3.bind(r4)(r2, r5, r1);
 1528801:                     r0 = undefined;
 1528802:                     return r0;
 1528803: case 96:
 1528804:                     r0 = undefined;
 1528805:                     return r0;
 1528806:                 }
 1528807:             };
 1528808:             r9 = r10.bind(r11)(r9);
 1528809: case 378:
 1528810:             r7['default'] = r8;
 1528811:             r5 = r7;
 1528812: case 387:
 1528813:             var _closure0_slot7 = r5;
 1528814:             r5 = r3[r9];
 1528815:             r5 = r4.bind(r0)(r5);
 1528816:             var _closure0_slot8 = r5;
 1528817:             r3 = r3[r10];
 1528818:             r3 = r4.bind(r0)(r3);
 1528819:             var _closure0_slot9 = r3;
 1528820:             r3 = {'paddingHorizontal': 20, 'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20};
 1528821:             r4 = r6.default;
 1528822:             r4 = r4.grey3;
 1528823:             r3[2] = r4;
 1528824:             r4 = r6.default;
 1528825:             r4 = r4.regularFont;
 1528826:             r3[3] = r4;
 1528827:             var _closure0_slot10 = r3;
 1528828:             r3 = new Array(11);
 1528829:             r4 = {'icon': 'play-circle', 'text': 'Rules are only active during a recording session.'};
 1528830:             r3[0] = r4;
 1528831:             r4 = {'icon': 'warning', 'text': 'Ensure all background permissions are granted for reliable operation.'};
 1528832:             r3[1] = r4;
 1528833:             r4 = {'icon': 'checkmark-circle', 'text': 'All conditions in a rule must be met for the actions to be taken.'};
 1528834:             r3[2] = r4;
 1528835:             r4 = {'icon': 'arrow-down-circle', 'text': 'Rules are evaluated from top to bottom sequentially.'};
 1528836:             r3[3] = r4;
 1528837:             r4 = {'icon': 'trash-bin', 'text': 'Remove unused rules to improve performance.'};
 1528838:             r3[4] = r4;
 1528839:             r4 = {'icon': 'time', 'text': 'Rules are evaluated on every new data point, and at least once every minute.'};
 1528840:             r3[5] = r4;
 1528841:             r4 = {'icon': 'alert-circle', 'text': 'If you have a rule that requires multiple sensors to be active, make sure all relevant sensors report data at approximately the same time. The rule engine will cache latest values for up to 30 seconds.'};
 1528842:             r3[6] = r4;
 1528843:             r4 = {'icon': 'settings', 'text': 'Make sure you enable all sensors that you require on the Logger screen.'};
 1528844:             r3[7] = r4;
 1528845:             r4 = {'icon': 'color-filter', 'text': 'If you require OR conditions, create multiple rules.'};
 1528846:             r3[8] = r4;
 1528847:             r4 = {'icon': 'code-slash', 'text': 'Notifications, tags and annotations can include text from an incoming MQTT message: ${message} for the whole message, ${message.field} for a field of a JSON message, or ${topic} for its topic.'};
 1528848:             r3[9] = r4;
 1528849:             r4 = {'icon': 'bug', 'text': 'Every time a rule is triggered, a log is created in the recording. View these live in the console or in the recording details page afterwards.'};
 1528850:             r3[10] = r4;
 1528851:             var _closure0_slot11 = r3;
 1528852:             r4 = r1.StyleSheet;
 1528853:             r3 = r4.create;
 1528854:             r1 = {'container': null, 'title': null, 'input': null, 'tagText': null, 'infoTextStyle': null, 'nullTags': null, 'subtitle': null};
 1528855:             r5 = {'backgroundColor': 'white'};
 1528856:             r1[0] = r5;
 1528857:             r5 = {'fontSize': 30, 'fontFamily': null};
 1528858:             r7 = r6.default;
 1528859:             r7 = r7.boldFont;
 1528860:             r5[1] = r7;
 1528861:             r1[1] = r5;
 1528862:             r5 = {'height': 40, 'borderColor': null, 'borderWidth': 1, 'borderRadius': 5, 'padding': 10, 'marginBottom': 20};
 1528863:             r7 = r6.default;
 1528864:             r7 = r7.grey5;
 1528865:             r5[1] = r7;
 1528866:             r1[2] = r5;
 1528867:             r5 = {'color': null, 'fontFamily': null, 'fontSize': 18, 'textAlign': 'center'};
 1528868:             r7 = r6.default;
 1528869:             r7 = r7.lightgrey5;
 1528870:             r5[0] = r7;
 1528871:             r7 = r6.default;
 1528872:             r7 = r7.boldFont;
 1528873:             r5[1] = r7;
 1528874:             r1[3] = r5;
 1528875:             r5 = {'marginTop': 15, 'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20};
 1528876:             r7 = r6.default;
 1528877:             r7 = r7.grey3;
 1528878:             r5[2] = r7;
 1528879:             r7 = r6.default;
 1528880:             r7 = r7.regularFont;
 1528881:             r5[3] = r7;
 1528882:             r1[4] = r5;
 1528883:             r5 = {'marginTop': 50, 'justifyContent': 'center', 'alignItems': 'center'};
 1528884:             r1[5] = r5;
 1528885:             r5 = {'fontSize': 14, 'color': null, 'marginRight': 7, 'marginTop': 5, 'fontFamily': null};
 1528886:             r7 = r6.default;
 1528887:             r7 = r7.grey3;
 1528888:             r5[1] = r7;
 1528889:             r6 = r6.default;
 1528890:             r6 = r6.regularFont;
 1528891:             r5[4] = r6;
 1528892:             r1[6] = r5;
 1528893:             r1 = r3.bind(r4)(r1);
 1528894:             var _closure0_slot16 = r1;
 1528895:             return r0;
 1528896:         }
 1528897:     };
 1528898:     r3 = r8.bind(r2)(r3, r7, r6);
 1528899:     r8 = r0.__d;
 1528900:     r7 = 3122;
 1528901:     r6 = [53, 295, 615, 1563, 2509, 3037, 2403, 230];
 1528902:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1528903:         _fun3129: for(var _fun3129_ip = 0; ; ) switch(_fun3129_ip) {
 1528904: case 0:
 1528905:             r3 = a1;
 1528906:             r8 = a5;
 1528907:             r1 = a6;
 1528908:             r4 = function(a0) { // Original name: RulesSettingsScreen, environment: r2
 1528909:                 _fun22632: for(var _fun22632_ip = 0; ; ) switch(_fun22632_ip) {
 1528910: case 0:
 1528911:                     r3 = a0;
 1528912:                     r11 = r3.navigation;
 1528913:                     r3 = r3.route;
 1528914:                     r0 = undefined;
 1528915:                     var _closure1_slot0 = r0;
 1528916:                     r17 = _closure0_slot2;
 1528917:                     r4 = r17.useStore;
 1528918:                     r5 = r4.bind(r0)();
 1528919:                     r6 = r5;
 1528920:                     r4 = r6[Symbol.iterator];
 1528921:                     r6 = r4().next;
 1528922:                     r5 = r6;
 1528923:                     r5 = r5().value;
 1528924:                     r8 = r4;
 1528925:                     r1 = r8 === r0;
 1528926:                     r18 = undefined;
 1528927:                     if(r1) { _fun22632_ip = 68; continue _fun22632 }
 1528928: case 65:
 1528929:                     r18 = r5;
 1528930: case 68:
 1528931:                     r5 = undefined;
 1528932:                     if(r1) { _fun22632_ip = 98; continue _fun22632 }
 1528933: case 73:
 1528934:                     r6 = r6().value;
 1528935:                     r8 = r4;
 1528936:                     r2 = r8 === r0;
 1528937:                     r5 = undefined;
 1528938:                     r1 = r2;
 1528939:                     if(r2) { _fun22632_ip = 98; continue _fun22632 }
 1528940: case 92:
 1528941:                     r5 = r6;
 1528942:                     r1 = r2;
 1528943: case 98:
 1528944:                     _closure1_slot0 = r5;
 1528945:                     if(r1) { _fun22632_ip = 108; continue _fun22632 }
 1528946: case 105:
 1528947:                     r4.return();
 1528948: case 108:
 1528949:                     r3 = r3.params;
 1528950:                     r10 = r3.isInStudy;
 1528951:                     r3 = r17.getAccentColor;
 1528952:                     r12 = r3.bind(r0)(r18);
 1528953:                     r3 = r17.getRulesRateLimit;
 1528954:                     r14 = r3.bind(r0)(r18);
 1528955:                     r3 = _closure0_slot5;
 1528956:                     r3 = r3.useHorizontalSafePadding;
 1528957:                     r6 = r3.bind(r0)();
 1528958:                     r9 = _closure0_slot6;
 1528959:                     r5 = r9.jsxs;
 1528960:                     r3 = _closure0_slot0;
 1528961:                     r4 = r3.ScrollView;
 1528962:                     r3 = {'style': null, 'contentContainerStyle': null, 'children': null};
 1528963:                     r8 = {'backgroundColor': null};
 1528964:                     r15 = _closure0_slot1;
 1528965:                     r15 = r15.default;
 1528966:                     r15 = r15.white;
 1528967:                     r8[0] = r15;
 1528968:                     r3[0] = r8;
 1528969:                     r3[1] = r6;
 1528970:                     r16 = r9.jsx;
 1528971:                     r8 = _closure0_slot3;
 1528972:                     r15 = r8.ToggleSetting;
 1528973:                     r6 = {'title': 'Rules Logging', 'subtitle': 'For debugging, the history of rule evaluations is logged as part of the recording, which can be viewed and exported alongside sensor data. For long recordings, the log file can become large. Regardless of this setting, you can always see the live logs in the console next to the Start Recording button.', 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null, 'paddingTop': 20};
 1528974:                     r17 = r17.getRulesLogging;
 1528975:                     r17 = r17.bind(r0)(r18);
 1528976:                     r6[2] = r17;
 1528977:                     r17 = function(a0) { // Original name: setValue, environment: r13
 1528978:                         r2 = a0;
 1528979:                         var _closure1_slot0 = r2;
 1528980:                         r2 = _closure1_slot0;
 1528981:                         r0 = undefined;
 1528982:                         r1 = function(a0) { // Environment: r1
 1528983:                             r1 = _closure0_slot2;
 1528984:                             r3 = r1.setRulesLogging;
 1528985:                             r2 = _closure1_slot0;
 1528986:                             r0 = undefined;
 1528987:                             r1 = a0;
 1528988:                             r1 = r3.bind(r0)(r1, r2);
 1528989:                             return r1;
 1528990:                         };
 1528991:                         r1 = r2.bind(r0)(r1);
 1528992:                         return r0;
 1528993:                     };
 1528994:                     r6[3] = r17;
 1528995:                     r6[4] = r12;
 1528996:                     r6[5] = r10;
 1528997:                     r15 = r16.bind(r0)(r15, r6);
 1528998:                     r6 = new Array(2);
 1528999:                     r6[0] = r15;
 1529000:                     r9 = r9.jsx;
 1529001:                     r8 = r8.SegmentedControlSetting;
 1529002:                     r15 = _closure0_slot4;
 1529003:                     r7 = r15.RATE_LIMIT_UNRESTRICTED;
 1529004:                     r16 = 'Each notification is sent at most once every 5 seconds for On Change rules, or once per minute for Every Time rules. Sounds play at most once every 3 seconds.';
 1529005:                     if(!(r14 === r7)) { _fun22632_ip = 316; continue _fun22632 }
 1529006: case 312:
 1529007:                     r16 = 'Every time a rule fires, its notifications are sent and its sounds play, with no limit. Use with care: an Every Time rule fires on every data point while its conditions are met, which can flood you with notifications and sounds.';
 1529008: case 316:
 1529009:                     r7 = {'title': 'Rate Limit', 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'isInStudy': null};
 1529010:                     r7[1] = r16;
 1529011:                     r15 = r15.rateLimits;
 1529012:                     r7[2] = r15;
 1529013:                     r7[3] = r14;
 1529014:                     r13 = function(a0) { // Original name: setValue, environment: r13
 1529015:                         r2 = a0;
 1529016:                         var _closure1_slot0 = r2;
 1529017:                         r2 = _closure1_slot0;
 1529018:                         r0 = undefined;
 1529019:                         r1 = function(a0) { // Environment: r1
 1529020:                             r1 = _closure0_slot2;
 1529021:                             r3 = r1.setRulesRateLimit;
 1529022:                             r2 = _closure1_slot0;
 1529023:                             r0 = undefined;
 1529024:                             r1 = a0;
 1529025:                             r1 = r3.bind(r0)(r1, r2);
 1529026:                             return r1;
 1529027:                         };
 1529028:                         r1 = r2.bind(r0)(r1);
 1529029:                         return r0;
 1529030:                     };
 1529031:                     r7[4] = r13;
 1529032:                     r7[5] = r12;
 1529033:                     r7[6] = r11;
 1529034:                     r7[7] = r10;
 1529035:                     r7 = r9.bind(r0)(r8, r7);
 1529036:                     r6[1] = r7;
 1529037:                     r3[2] = r6;
 1529038:                     r3 = r5.bind(r0)(r4, r3);
 1529039:                     return r3;
 1529040:                 }
 1529041:             };
 1529042:             var _closure0_slot7 = r4;
 1529043:             r4 = global;
 1529044:             r9 = r4.Object;
 1529045:             r7 = r9.defineProperty;
 1529046:             r6 = '__esModule';
 1529047:             r5 = {'value': true};
 1529048:             r5 = r7.bind(r9)(r8, r6, r5);
 1529049:             r7 = r4.Object;
 1529050:             r6 = r7.defineProperty;
 1529051:             r5 = {'enumerable': true, 'get': null};
 1529052:             r4 = function() { // Original name: get, environment: r2
 1529053:                 r0 = _closure0_slot7;
 1529054:                 return r0;
 1529055:             };
 1529056:             r5[1] = r4;
 1529057:             r4 = 'default';
 1529058:             r4 = r6.bind(r7)(r8, r4, r5);
 1529059:             r4 = r1[r0];
 1529060:             r0 = undefined;
 1529061:             r4 = r3.bind(r0)(r4);
 1529062:             r4 = r1[r1];
 1529063:             r4 = r3.bind(r0)(r4);
 1529064:             var _closure0_slot0 = r4;
 1529065:             r4 = r1[r2];
 1529066:             r6 = r3.bind(r0)(r4);
 1529067:             if(!r6) { _fun3129_ip = 135; continue _fun3129 }
 1529068: case 124:
 1529069:             r5 = r6.__esModule;
 1529070:             r4 = r6;
 1529071:             if(r5) { _fun3129_ip = 148; continue _fun3129 }
 1529072: case 135:
 1529073:             r5 = {'default': null};
 1529074:             r5[0] = r6;
 1529075:             r4 = r5;
 1529076: case 148:
 1529077:             var _closure0_slot1 = r4;
 1529078:             r4 = r1[r3];
 1529079:             r4 = r3.bind(r0)(r4);
 1529080:             var _closure0_slot2 = r4;
 1529081:             r4 = r1[r4];
 1529082:             r4 = r3.bind(r0)(r4);
 1529083:             var _closure0_slot3 = r4;
 1529084:             r4 = r1[r5];
 1529085:             r4 = r3.bind(r0)(r4);
 1529086:             var _closure0_slot4 = r4;
 1529087:             r4 = r1[r6];
 1529088:             r4 = r3.bind(r0)(r4);
 1529089:             var _closure0_slot5 = r4;
 1529090:             r1 = r1[r7];
 1529091:             r1 = r3.bind(r0)(r1);
 1529092:             var _closure0_slot6 = r1;
 1529093:             return r0;
 1529094:         }
 1529095:     };
 1529096:     r3 = r8.bind(r2)(r3, r7, r6);
 1529097:     r8 = r0.__d;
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
 1539155: case 15:
 1539156:                                     r3 = _closure0_slot4;
 1539157:                                     r6 = r3.i18n;
 1539158:                                     r5 = r6.t;
 1539159:                                     r4 = 'storyWizard.uploading';
 1539160:                                     r3 = {'progress': '0'};
 1539161:                                     r1 = r5.bind(r6)(r4, r3);
 1539162: case 52:
 1539163:                                     r0 = undefined;
 1539164:                                     r1 = r2.bind(r0)(r1);
 1539165:                                     return r1;
 1539166:                                 }
 1539167:                             };
 1539168:                             r20 = undefined;
 1539169:                             r17 = r12;
 1539170:                             r6 = r21[r11](r20, r19, r18, r17, r16, r15, r14, r13);
 1539171:                             _fun31026_ip = 134; continue _fun31026;
 1539172: case 121:
 1539173:                             r4 = r4.secretCode;
 1539174:                             r0 = 0;
 1539175:                             r1 = r5.bind(r0)(r4);
 1539176: case 134:
 1539177:                             return r2;
 1539178:                         }
 1539179:                     };
 1539180:                     r6[1] = r9;
 1539181:                     r11 = r14.jsxs;
 1539182:                     r10 = r13.View;
 1539183:                     r9 = {'style': null, 'children': null};
 1539184:                     r12 = {'backgroundColor': null, 'borderRadius': 50, 'width': '90%', 'paddingVertical': 15, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center', 'flexDirection': 'row'};
 1539185:                     r12[0] = r15;
 1539186:                     r9[0] = r12;
 1539187:                     r15 = null;
 1539188:                     if(!r16) { _fun22669_ip = 316; continue _fun22669 }
 1539189: case 275:
 1539190:                     r20 = r14.jsx;
 1539191:                     r18 = r13.ActivityIndicator;
 1539192:                     r12 = {'size': 20, 'color': null, 'marginRight': 5};
 1539193:                     r21 = r19.default;
 1539194:                     r21 = r21.white;
 1539195:                     r12[1] = r21;
 1539196:                     r15 = r20.bind(r0)(r18, r12);
 1539197: case 316:
 1539198:                     r12 = new Array(2);
 1539199:                     r12[0] = r15;
 1539200:                     r15 = r14.jsx;
 1539201:                     r14 = r13.Text;
 1539202:                     r13 = {'style': null, 'children': null};
 1539203:                     r18 = {'marginLeft': 5, 'fontSize': 20, 'color': null, 'fontFamily': null};
 1539204:                     r20 = r19.default;
 1539205:                     r20 = r20.white;
 1539206:                     r18[2] = r20;
 1539207:                     r19 = r19.default;
 1539208:                     r19 = r19.boldFont;
 1539209:                     r18[3] = r19;
 1539210:                     r13[0] = r18;
 1539211:                     if(!(r16 == r1)) { _fun22669_ip = 409; continue _fun22669 }
 1539212: case 386:
 1539213:                     r17 = _closure0_slot4;
 1539214:                     r19 = r17.i18n;
 1539215:                     r18 = r19.t;
 1539216:                     r17 = 'storyWizard.uploadAndContinue';
 1539217:                     r16 = r18.bind(r19)(r17);
 1539218: case 409:
 1539219:                     r13[1] = r16;
 1539220:                     r13 = r15.bind(r0)(r14, r13);
 1539221:                     r12[1] = r13;
 1539222:                     r9[1] = r12;
 1539223:                     r9 = r11.bind(r0)(r10, r9);
 1539224:                     r6[2] = r9;
 1539225:                     r6 = r8.bind(r0)(r7, r6);
 1539226:                     r3[1] = r6;
 1539227:                     r3 = r5.bind(r0)(r4, r3);
 1539228:                     return r3;
 1539229:                 }
 1539230:             };
 1539231:             var _closure0_slot17 = r4;
 1539232:             r4 = function(a0) { // Original name: CompleteActionButton, environment: r2
 1539233:                 r1 = a0;
 1539234:                 r2 = r1.navigation;
 1539235:                 var _closure1_slot0 = r2;
 1539236:                 r2 = r1.link;
 1539237:                 var _closure1_slot1 = r2;
 1539238:                 r14 = r1.accentColor;
 1539239:                 r1 = _closure0_slot13;
 1539240:                 r1 = r1.useHorizontalSafePadding;
 1539241:                 r0 = undefined;
 1539242:                 r17 = r1.bind(r0)();
 1539243:                 r11 = _closure0_slot14;
 1539244:                 r3 = r11.jsx;
 1539245:                 r10 = _closure0_slot1;
 1539246:                 r2 = r10.View;
 1539247:                 r1 = {'style': null, 'children': null};
 1539248:                 r4 = {'position': 'absolute', 'bottom': 0, 'width': '100%', 'backgroundColor': null, 'paddingBottom': 30, 'paddingTop': 15};
 1539249:                 r15 = _closure0_slot3;
 1539250:                 r6 = r15.default;
 1539251:                 r6 = r6.white;
 1539252:                 r4[3] = r6;
 1539253:                 r18 = r4;
 1539254:                 r5 = copyDataProperties(r19, r18);
 1539255:                 r1[0] = r4;
 1539256:                 r6 = r11.jsx;
 1539257:                 r5 = r10.TouchableOpacity;
 1539258:                 r4 = {'onPress': null, 'children': null};
 1539259:                 r7 = function() { // Original name: onPress, environment: r7
 1539260:                     r2 = _closure0_slot1;
 1539261:                     r4 = r2.Linking;
 1539262:                     r3 = r4.openURL;
 1539263:                     r2 = _closure1_slot1;
 1539264:                     r2 = r3.bind(r4)(r2);
 1539265:                     r2 = _closure1_slot0;
 1539266:                     r1 = r2.goBack;
 1539267:                     r1 = r1.bind(r2)();
 1539268:                     r0 = undefined;
 1539269:                     return r0;
 1539270:                 };
 1539271:                 r4[0] = r7;
 1539272:                 r9 = r11.jsx;
 1539273:                 r8 = r10.View;
 1539274:                 r7 = {'style': null, 'children': null};
 1539275:                 r12 = {'backgroundColor': null, 'borderRadius': 50, 'width': '90%', 'paddingVertical': 15, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center', 'flexDirection': 'row'};
 1539276:                 r12[0] = r14;
 1539277:                 r7[0] = r12;
 1539278:                 r12 = r11.jsx;
 1539279:                 r11 = r10.Text;
 1539280:                 r10 = {'style': null, 'children': null};
 1539281:                 r14 = {'marginLeft': 5, 'fontSize': 20, 'color': null, 'fontFamily': null};
 1539282:                 r16 = r15.default;
 1539283:                 r16 = r16.white;
 1539284:                 r14[2] = r16;
 1539285:                 r15 = r15.default;
 1539286:                 r15 = r15.boldFont;
 1539287:                 r14[3] = r15;
 1539288:                 r10[0] = r14;
 1539289:                 r13 = _closure0_slot4;
 1539290:                 r15 = r13.i18n;
 1539291:                 r14 = r15.t;
 1539292:                 r13 = 'storyWizard.openAndDone';
 1539293:                 r13 = r14.bind(r15)(r13);
 1539294:                 r10[1] = r13;
 1539295:                 r10 = r12.bind(r0)(r11, r10);
 1539296:                 r7[1] = r10;
 1539297:                 r7 = r9.bind(r0)(r8, r7);
 1539298:                 r4[1] = r7;
 1539299:                 r4 = r6.bind(r0)(r5, r4);
 1539300:                 r1[1] = r4;
 1539301:                 r1 = r3.bind(r0)(r2, r1);
 1539302:                 return r1;
 1539303:             };
 1539304:             var _closure0_slot18 = r4;
 1539305:             r4 = function(a0) { // Original name: UploadStageExplanations, environment: r2
 1539306:                 r1 = a0;
 1539307:                 r2 = r1.navigation;
 1539308:                 var _closure1_slot0 = r2;
 1539309:                 r12 = r1.accentColor;
 1539310:                 r6 = _closure0_slot14;
 1539311:                 r3 = r6.jsxs;
 1539312:                 r2 = r6.Fragment;
 1539313:                 r1 = {'children': null};
 1539314:                 r10 = r6.jsx;
 1539315:                 r7 = _closure0_slot11;
 1539316:                 r9 = r7.MetaData;
 1539317:                 r4 = {'metaDataKey': null, 'data': null, 'accentColor': null};
 1539318:                 r8 = _closure0_slot4;
 1539319:                 r15 = r8.i18n;
 1539320:                 r14 = r15.t;
 1539321:                 r13 = 'storyWizard.whatIsStory';
 1539322:                 r13 = r14.bind(r15)(r13);
 1539323:                 r4[0] = r13;
 1539324:                 r15 = r8.i18n;
 1539325:                 r14 = r15.t;
 1539326:                 r13 = 'storyWizard.whatIsStoryDescription';
 1539327:                 r13 = r14.bind(r15)(r13);
 1539328:                 r4[1] = r13;
 1539329:                 r4[2] = r12;
 1539330:                 r0 = undefined;
 1539331:                 r9 = r10.bind(r0)(r9, r4);
 1539332:                 r4 = new Array(4);
 1539333:                 r4[0] = r9;
 1539334:                 r13 = r6.jsx;
 1539335:                 r10 = r7.MetaData;
 1539336:                 r9 = {'metaDataKey': null, 'data': null, 'accentColor': null};
 1539337:                 r16 = r8.i18n;
 1539338:                 r15 = r16.t;
 1539339:                 r14 = 'storyWizard.howDoesItWork';
 1539340:                 r14 = r15.bind(r16)(r14);
 1539341:                 r9[0] = r14;
 1539342:                 r16 = r8.i18n;
 1539343:                 r15 = r16.t;
 1539344:                 r14 = 'storyWizard.howDoesItWorkDescription';
 1539345:                 r14 = r15.bind(r16)(r14);
 1539346:                 r9[1] = r14;
 1539347:                 r9[2] = r12;
 1539348:                 r9 = r13.bind(r0)(r10, r9);
 1539349:                 r4[1] = r9;
 1539350:                 r10 = r6.jsx;
 1539351:                 r9 = r7.MetaData;
 1539352:                 r7 = {'metaDataKey': null, 'data': null, 'accentColor': null, 'action': null};
 1539353:                 r15 = r8.i18n;
 1539354:                 r14 = r15.t;
 1539355:                 r13 = 'storyWizard.viewExamples';
 1539356:                 r13 = r14.bind(r15)(r13);
 1539357:                 r7[0] = r13;
 1539358:                 r15 = r8.i18n;
 1539359:                 r14 = r15.t;
 1539360:                 r13 = 'storyWizard.viewExamplesDescription';
 1539361:                 r13 = r14.bind(r15)(r13);
 1539362:                 r7[1] = r13;
 1539363:                 r7[2] = r12;
 1539364:                 r11 = function() { // Original name: action, environment: r11
 1539365:                     r3 = _closure1_slot0;
 1539366:                     r2 = r3.navigate;
 1539367:                     r1 = 'Story Template';
 1539368:                     r1 = r2.bind(r3)(r1);
 1539369:                     r0 = undefined;
 1539370:                     return r0;
 1539371:                 };
 1539372:                 r7[3] = r11;
 1539373:                 r7 = r10.bind(r0)(r9, r7);
 1539374:                 r4[2] = r7;
 1539375:                 r7 = r6.jsx;
 1539376:                 r5 = _closure0_slot12;
 1539377:                 r6 = r5.TipFootnote;
 1539378:                 r5 = {'marginBottom': 125, 'text': null};
 1539379:                 r10 = r8.i18n;
 1539380:                 r9 = r10.t;
 1539381:                 r8 = 'storyWizard.freeFootnote';
 1539382:                 r8 = r9.bind(r10)(r8);
 1539383:                 r5[1] = r8;
 1539384:                 r5 = r7.bind(r0)(r6, r5);
 1539385:                 r4[3] = r5;
 1539386:                 r1[0] = r4;
 1539387:                 r1 = r3.bind(r0)(r2, r1);
 1539388:                 return r1;
 1539389:             };
 1539390:             var _closure0_slot19 = r4;
 1539391:             r4 = function(a0) { // Original name: StoryCreationStageExplanations, environment: r2
 1539392:                 r1 = a0;
 1539393:                 r11 = r1.link;
 1539394:                 r10 = r1.accentColor;
 1539395:                 r6 = _closure0_slot14;
 1539396:                 r3 = r6.jsxs;
 1539397:                 r2 = r6.Fragment;
 1539398:                 r1 = {'children': null};
 1539399:                 r9 = r6.jsx;
 1539400:                 r4 = _closure0_slot11;
 1539401:                 r7 = r4.MetaData;
 1539402:                 r4 = {'metaDataKey': null, 'data': null, 'accentColor': null};
 1539403:                 r8 = _closure0_slot4;
 1539404:                 r14 = r8.i18n;
 1539405:                 r13 = r14.t;
 1539406:                 r12 = 'storyWizard.whatsNext';
 1539407:                 r12 = r13.bind(r14)(r12);
 1539408:                 r4[0] = r12;
 1539409:                 r14 = r8.i18n;
 1539410:                 r13 = r14.t;
 1539411:                 r12 = 'storyWizard.whatsNextDescription';
 1539412:                 r12 = r13.bind(r14)(r12);
 1539413:                 r4[1] = r12;
 1539414:                 r4[2] = r10;
 1539415:                 r0 = undefined;
 1539416:                 r7 = r9.bind(r0)(r7, r4);
 1539417:                 r4 = new Array(4);
 1539418:                 r4[0] = r7;
 1539419:                 r10 = r6.jsx;
 1539420:                 r7 = _closure0_slot1;
 1539421:                 r9 = r7.View;
 1539422:                 r7 = {'marginTop': 10};
 1539423:                 r7 = r10.bind(r0)(r9, r7);
 1539424:                 r4[1] = r7;
 1539425:                 r10 = r6.jsx;
 1539426:                 r7 = _closure0_slot10;
 1539427:                 r9 = r7.StoryLink;
 1539428:                 r7 = {'title': null, 'link': null};
 1539429:                 r14 = r8.i18n;
 1539430:                 r13 = r14.t;
 1539431:                 r12 = 'storyWizard.viewStory';
 1539432:                 r12 = r13.bind(r14)(r12);
 1539433:                 r7[0] = r12;
 1539434:                 r7[1] = r11;
 1539435:                 r7 = r10.bind(r0)(r9, r7);
 1539436:                 r4[2] = r7;
 1539437:                 r7 = r6.jsx;
 1539438:                 r5 = _closure0_slot12;
 1539439:                 r6 = r5.TipFootnote;
 1539440:                 r5 = {'marginBottom': 125, 'text': null};
 1539441:                 r10 = r8.i18n;
 1539442:                 r9 = r10.t;
 1539443:                 r8 = 'storyWizard.storiesTabFootnote';
 1539444:                 r8 = r9.bind(r10)(r8);
 1539445:                 r5[1] = r8;
 1539446:                 r5 = r7.bind(r0)(r6, r5);
 1539447:                 r4[3] = r5;
 1539448:                 r1[0] = r4;
 1539449:                 r1 = r3.bind(r0)(r2, r1);
 1539450:                 return r1;
 1539451:             };
 1539452:             var _closure0_slot20 = r4;
 1539453:             r8 = global;
 1539454:             r7 = r8.Object;
 1539455:             r6 = r7.defineProperty;
 1539456:             r5 = '__esModule';
 1539457:             r4 = {'value': true};
 1539458:             r4 = r6.bind(r7)(r9, r5, r4);
 1539459:             r7 = r8.Object;
 1539460:             r6 = r7.defineProperty;
 1539461:             r5 = {'enumerable': true, 'get': null};
 1539462:             r4 = function() { // Original name: get, environment: r2
 1539463:                 r0 = _closure0_slot16;
 1539464:                 return r0;
 1539465:             };
 1539466:             r5[1] = r4;
 1539467:             r4 = 'default';
 1539468:             r4 = r6.bind(r7)(r9, r4, r5);
 1539469:             r4 = r1[r0];
 1539470:             r0 = undefined;
 1539471:             r6 = r3.bind(r0)(r4);
 1539472:             var _closure0_slot0 = r6;
 1539473:             var _closure0_slot1 = r0;
 1539474:             if(!r6) { _fun3139_ip = 169; continue _fun3139 }
 1539475: case 158:
 1539476:             r5 = r6.__esModule;
 1539477:             r4 = r6;
 1539478:             if(r5) { _fun3139_ip = 218; continue _fun3139 }
 1539479: case 169:
 1539480:             r5 = {};
 1539481:             _closure0_slot1 = r5;
 1539482:             if(!r6) { _fun3139_ip = 209; continue _fun3139 }
 1539483: case 178:
 1539484:             r9 = r8.Object;
 1539485:             r8 = r9.keys;
 1539486:             r9 = r8.bind(r9)(r6);
 1539487:             r8 = r9.forEach;
 1539488:             r7 = function(a0) { // Environment: r7
 1539489:                 _fun31024: for(var _fun31024_ip = 0; ; ) switch(_fun31024_ip) {
 1539490: case 0:
 1539491:                     r5 = a0;
 1539492:                     var _closure1_slot0 = r5;
 1539493:                     r1 = 'default';
 1539494:                     if(!(r5 !== r1)) { _fun31024_ip = 96; continue _fun31024 }
 1539495: case 18:
 1539496:                     r3 = global;
 1539497:                     r6 = r3.Object;
 1539498:                     r4 = r6.getOwnPropertyDescriptor;
 1539499:                     r1 = _closure0_slot0;
 1539500:                     r1 = r4.bind(r6)(r1, r5);
 1539501:                     r4 = r3.Object;
 1539502:                     r3 = r4.defineProperty;
 1539503:                     r2 = _closure0_slot1;
 1539504:                     r6 = r1.get;
 1539505:                     if(r6) { _fun31024_ip = 85; continue _fun31024 }
 1539506: case 67:
 1539507:                     r6 = {'enumerable': true, 'get': null};
 1539508:                     r7 = function() { // Original name: get, environment: r7
 1539509:                         r1 = _closure0_slot0;
 1539510:                         r0 = _closure1_slot0;
 1539511:                         r0 = r1[r0];
 1539512:                         return r0;
 1539513:                     };
 1539514:                     r6[1] = r7;
 1539515:                     r1 = r6;
 1539516: case 85:
 1539517:                     r1 = r3.bind(r4)(r2, r5, r1);
 1539518:                     r0 = undefined;
 1539519:                     return r0;
 1539520: case 96:
 1539521:                     r0 = undefined;
 1539522:                     return r0;
 1539523:                 }
 1539524:             };
 1539525:             r7 = r8.bind(r9)(r7);
 1539526: case 209:
 1539527:             r5['default'] = r6;
 1539528:             r4 = r5;
 1539529: case 218:
 1539530:             var _closure0_slot0 = r4;
 1539531:             r4 = r1[r1];
 1539532:             r4 = r3.bind(r0)(r4);
 1539533:             var _closure0_slot1 = r4;
 1539534:             r4 = r1[r2];
 1539535:             r6 = r3.bind(r0)(r4);
 1539536:             if(!r6) { _fun3139_ip = 258; continue _fun3139 }
 1539537: case 247:
 1539538:             r5 = r6.__esModule;
 1539539:             r4 = r6;
 1539540:             if(r5) { _fun3139_ip = 271; continue _fun3139 }
 1539541: case 258:
 1539542:             r5 = {'default': null};
 1539543:             r5[0] = r6;
 1539544:             r4 = r5;
 1539545: case 271:
 1539546:             var _closure0_slot2 = r4;
 1539547:             r4 = r1[r3];
 1539548:             r6 = r3.bind(r0)(r4);
 1539549:             if(!r6) { _fun3139_ip = 298; continue _fun3139 }
 1539550: case 287:
 1539551:             r5 = r6.__esModule;
 1539552:             r4 = r6;
 1539553:             if(r5) { _fun3139_ip = 311; continue _fun3139 }
 1539554: case 298:
 1539555:             r5 = {'default': null};
 1539556:             r5[0] = r6;
 1539557:             r4 = r5;
 1539558: case 311:
 1539559:             var _closure0_slot3 = r4;
 1539560:             r4 = r1[r4];
 1539561:             r4 = r3.bind(r0)(r4);
 1539562:             var _closure0_slot4 = r4;
 1539563:             r4 = r1[r5];
 1539564:             r4 = r3.bind(r0)(r4);
 1539565:             var _closure0_slot5 = r4;
 1539566:             r4 = r1[r6];
 1539567:             r4 = r3.bind(r0)(r4);
 1539568:             var _closure0_slot6 = r4;
 1539569:             r4 = r1[r7];
 1539570:             r4 = r3.bind(r0)(r4);
 1539571:             var _closure0_slot7 = r4;
 1539572:             r4 = r1[r8];
 1539573:             r4 = r3.bind(r0)(r4);
 1539574:             var _closure0_slot8 = r4;
 1539575:             r4 = r1[r9];
 1539576:             r4 = r3.bind(r0)(r4);
 1539577:             var _closure0_slot9 = r4;
 1539578:             r4 = r1[r10];
 1539579:             r4 = r3.bind(r0)(r4);
 1539580:             var _closure0_slot10 = r4;
 1539581:             r4 = r1[r11];
 1539582:             r4 = r3.bind(r0)(r4);
 1539583:             var _closure0_slot11 = r4;
 1539584:             r4 = r1[r12];
 1539585:             r4 = r3.bind(r0)(r4);
 1539586:             var _closure0_slot12 = r4;
 1539587:             r4 = r1[r13];
 1539588:             r4 = r3.bind(r0)(r4);
 1539589:             var _closure0_slot13 = r4;
 1539590:             r1 = r1[r14];
 1539591:             r1 = r3.bind(r0)(r1);
 1539592:             var _closure0_slot14 = r1;
 1539593:             return r0;
 1539594:         }
 1539595:     };
 1539596:     r3 = r8.bind(r2)(r3, r7, r6);
 1539597:     r8 = r0.__d;
 1539598:     r7 = 3133;
 1539599:     r6 = [53, 1578, 230];
 1539600:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1539601:         _fun3140: for(var _fun3140_ip = 0; ; ) switch(_fun3140_ip) {
 1539602: case 0:
 1539603:             r3 = a1;
 1539604:             r8 = a5;
 1539605:             r1 = a6;
 1539606:             r4 = global;
 1539607:             r9 = r4.Object;
 1539608:             r7 = r9.defineProperty;
 1539609:             r6 = '__esModule';
 1539610:             r5 = {'value': true};
 1539611:             r5 = r7.bind(r9)(r8, r6, r5);
 1539612:             r7 = r4.Object;
 1539613:             r6 = r7.defineProperty;
 1539614:             r5 = {'enumerable': true, 'get': null};
 1539615:             r4 = function() { // Original name: get, environment: r2
 1539616:                 r0 = _closure0_slot3;
 1539617:                 return r0;
 1539618:             };
 1539619:             r5[1] = r4;
 1539620:             r4 = 'default';
 1539621:             r4 = r6.bind(r7)(r8, r4, r5);
 1539622:             r4 = r1[r0];
 1539623:             r0 = undefined;
 1539624:             r4 = r3.bind(r0)(r4);
 1539625:             r4 = r1[r1];
 1539626:             r6 = r3.bind(r0)(r4);
 1539627:             var _closure0_slot0 = r6;
 1539628:             if(!r6) { _fun3140_ip = 117; continue _fun3140 }
 1539629: case 106:
 1539630:             r5 = r6.__esModule;
 1539631:             r4 = r6;
 1539632:             if(r5) { _fun3140_ip = 130; continue _fun3140 }
 1539633: case 117:
 1539634:             r5 = {'default': null};
 1539635:             r5[0] = r6;
 1539636:             r4 = r5;
 1539637: case 130:
 1539638:             var _closure0_slot1 = r4;
 1539639:             r1 = r1[r2];
 1539640:             r1 = r3.bind(r0)(r1);
 1539641:             var _closure0_slot2 = r1;
 1539642:             r1 = function(a0) { // Original name: SvgDashboard, environment: r2
 1539643:                 r5 = _closure0_slot2;
 1539644:                 r3 = r5.jsx;
 1539645:                 r1 = _closure0_slot1;
 1539646:                 r2 = r1.default;
 1539647:                 r1 = {'xmlns': 'http://www.w3.org/2000/svg', 'viewBox': '0 0 1200 1200'};
 1539648:                 r7 = a0;
 1539649:                 r8 = r1;
 1539650:                 r6 = copyDataProperties(r9, r8);
 1539651:                 r6 = r5.jsx;
 1539652:                 r4 = _closure0_slot0;
 1539653:                 r5 = r4.Path;
 1539654:                 r0 = undefined;
 1539655:                 r4 = {'d': 'M978.52 1004.3a219.368 219.368 0 0 1-174 85.781c-68.203 0-132.52-31.688-174-85.781l174-107.86zm-158.39-135 175.74 108.98c37.406-65.625 38.391-145.82 2.719-212.39-35.72-66.562-103.12-110.06-178.45-115.22zm-31.266 0V650.67c-55.453 3.984-107.39 28.828-145.36 69.516-37.922 40.688-59.062 94.219-59.109 149.86-.047 37.969 9.89 75.281 28.734 108.23zm-583.5-245.39h260.26v155.02h-260.26zm27.375 120.61v.047c0 4.125 1.64 8.11 4.594 11.016 2.906 2.953 6.89 4.594 11.062 4.594h174.1c8.625 0 15.656-6.985 15.656-15.61s-7.031-15.655-15.656-15.655h-12.516l.047-63.234c0-8.625-7.032-15.61-15.656-15.61s-15.61 6.985-15.61 15.61v63.234h-27.608v-38.25c0-8.625-7.032-15.61-15.656-15.61s-15.61 6.985-15.61 15.61v38.25h-27.233v-13.22c0-8.624-7.032-15.655-15.656-15.655s-15.61 7.03-15.61 15.656v13.266h-12.515v-.047c-4.22-.14-8.297 1.453-11.344 4.406a15.635 15.635 0 0 0-4.782 11.25zM1102.129 282v521.29c-.047 33.516-17.953 64.5-47.016 81.234 0-5.016.75-9.89.75-14.859a251.37 251.37 0 0 0-78.188-183.24c-50.156-47.672-117.8-72.562-186.94-68.766-69.141 3.797-133.64 35.906-178.31 88.828-44.672 52.875-65.531 121.87-57.656 190.69h-362.53c-51.797-.094-93.797-42.094-93.844-93.891v-520.87zm-605.26 326.29c0-4.125-1.64-8.11-4.594-11.062a15.613 15.613 0 0 0-11.016-4.547H189.74c-8.625 0-15.609 6.984-15.609 15.61v186.24c0 4.171 1.64 8.155 4.547 11.061a15.65 15.65 0 0 0 11.062 4.594h291.52c4.125 0 8.11-1.64 11.016-4.594 2.953-2.906 4.594-6.89 4.594-11.062zm0-254.11c0-4.172-1.64-8.156-4.594-11.062a15.462 15.462 0 0 0-11.016-4.594H189.74c-8.625 0-15.609 7.031-15.609 15.656v186.24c0 4.125 1.64 8.11 4.547 11.062a15.805 15.805 0 0 0 11.062 4.547h291.52c4.125 0 8.11-1.64 11.016-4.547a15.65 15.65 0 0 0 4.594-11.062zm69.516 0c0 4.125 1.64 8.11 4.547 11.016a15.65 15.65 0 0 0 11.062 4.594h56.25c8.625 0 15.609-6.985 15.609-15.61s-6.984-15.655-15.61-15.655h-56.25c-8.624 0-15.608 7.031-15.608 15.656zm0 62.484c0 4.125 1.64 8.11 4.547 11.062a15.805 15.805 0 0 0 11.062 4.547h258.61c8.625 0 15.656-6.985 15.656-15.61s-7.031-15.608-15.656-15.608h-258.61c-4.172 0-8.156 1.64-11.11 4.594a15.698 15.698 0 0 0-4.5 11.156zm0 62.484c0 4.172 1.64 8.156 4.547 11.062a15.65 15.65 0 0 0 11.062 4.594h68.859c8.625 0 15.656-7.031 15.656-15.656s-7.031-15.61-15.656-15.61h-68.86a15.681 15.681 0 0 0-11.155 4.688 15.492 15.492 0 0 0-4.453 11.203zm296.26 62.484v.047a15.83 15.83 0 0 0-4.547-11.11 15.832 15.832 0 0 0-11.109-4.546H582.01c-8.625 0-15.609 7.031-15.609 15.656s6.984 15.609 15.61 15.609h264.98c8.483 0 15.374-6.797 15.515-15.234zm146.26 0v.047c0-4.172-1.64-8.156-4.594-11.062-2.906-2.953-6.89-4.594-11.062-4.594H925c-8.625 0-15.609 7.031-15.609 15.656s6.985 15.61 15.61 15.61h67.874a15.604 15.604 0 0 0 11.156-4.313c3-2.86 4.781-6.797 4.875-10.922zm0-62.484c0-4.125-1.64-8.11-4.594-11.016-2.906-2.953-6.89-4.594-11.062-4.594H713.51c-8.625 0-15.609 6.985-15.609 15.61s6.985 15.655 15.61 15.655h279.74c8.53 0 15.515-6.844 15.655-15.375zm0-62.484c0-4.125-1.64-8.11-4.594-11.062-2.906-2.906-6.89-4.547-11.062-4.547h-90c-8.625 0-15.609 6.984-15.609 15.61s6.985 15.608 15.61 15.608h90c8.577 0 15.561-6.89 15.655-15.469zm0-62.484c0-4.172-1.64-8.156-4.594-11.062-2.906-2.953-6.89-4.594-11.062-4.594H701.03c-8.625 0-15.656 7.031-15.656 15.656s7.031 15.61 15.656 15.61h292.22c4.172 0 8.156-1.641 11.062-4.595a15.462 15.462 0 0 0 4.594-11.016zm-803.53 15.609h260.26v155.26h-260.26zm57.141 126.37c2.953 2.953 6.937 4.64 11.109 4.64s8.156-1.64 11.016-4.64l36.891-36.891 13.5 13.5c2.906 2.953 6.89 4.594 11.062 4.594 4.125 0 8.11-1.64 11.062-4.594l26.391-26.391-.047.047c1.313 7.172 7.594 12.422 14.906 12.469 4.125 0 8.11-1.64 11.016-4.547a15.65 15.65 0 0 0 4.594-11.062v-33.891c0-4.125-1.64-8.11-4.594-11.016a15.462 15.462 0 0 0-11.016-4.594h-34.125c-8.625 0-15.656 6.985-15.656 15.61.094 7.312 5.344 13.593 12.516 14.905l-15.375 15.375-13.359-13.5a15.65 15.65 0 0 0-11.062-4.594c-4.172 0-8.156 1.641-11.062 4.594l-47.766 47.86c-2.953 2.952-4.594 6.89-4.594 11.061s1.64 8.11 4.594 11.062zm839.63-308.02v62.484l-1004.3.047v-62.531c0-43.125 34.969-78.094 78.141-78.094h847.97a78.123 78.123 0 0 1 55.266 22.875 78.13 78.13 0 0 1 22.875 55.219zm-781.5-7.64v.046c0-4.172-1.64-8.156-4.594-11.062a15.462 15.462 0 0 0-11.016-4.594H217.52c-8.625 0-15.609 7.032-15.609 15.656s6.985 15.61 15.61 15.61h87.515c4.125 0 8.11-1.641 11.016-4.594a15.462 15.462 0 0 0 4.594-11.016zm172.26 0v.046c0-4.172-1.64-8.156-4.594-11.062-2.906-2.953-6.89-4.594-11.062-4.594h-87.516.047c-8.625 0-15.656 7.032-15.656 15.656s7.031 15.61 15.656 15.61h87.516-.047c4.172 0 8.156-1.641 11.062-4.594a15.462 15.462 0 0 0 4.594-11.016z'};
 1539656:                 r4 = r6.bind(r0)(r5, r4);
 1539657:                 r1['children'] = r4;
 1539658:                 r1 = r3.bind(r0)(r2, r1);
 1539659:                 return r1;
 1539660:             };
 1539661:             var _closure0_slot3 = r1;
 1539662:             return r0;
 1539663:         }
 1539664:     };
 1539665:     r3 = r8.bind(r2)(r3, r7, r6);
 1539666:     r8 = r0.__d;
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

## StudyMetadataView and InfoEditorScreen caller/prop census

### StudyMetadataView

Occurrences: 3

#### Source line 1377429 — StudyMetadataView (source line 1377429)

~~~text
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
~~~

#### Source line 1384774 — get (source line 1384767)

~~~text
 1384764:             r15 = r10.Object;
 1384765:             r14 = r15.defineProperty;
 1384766:             r13 = {'enumerable': true, 'get': null};
 1384767:             r12 = function() { // Original name: get, environment: r4
 1384768:                 r0 = _closure0_slot58;
 1384769:                 return r0;
 1384770:             };
 1384771:             r13[1] = r12;
 1384772:             r12 = 'default';
 1384773:             r12 = r14.bind(r15)(r5, r12, r13);
 1384774:             r5['StudyMetadataView'] = r11;
 1384775:             r11 = function(a0, a1) { // Original name: persistMetadata, environment: r4
 1384776:                 _fun21008: for(var _fun21008_ip = 0; ; ) switch(_fun21008_ip) {
 1384777: case 0:
 1384778:                     r7 = a1;
 1384779:                     r1 = null;
 1384780:                     if(!(r7 != r1)) { _fun21008_ip = 109; continue _fun21008 }
 1384781: case 9:
 1384782:                     r2 = r7.length;
 1384783:                     r0 = 0;
 1384784:                     if(!(r2 !== r0)) { _fun21008_ip = 109; continue _fun21008 }
 1384785: case 20:
 1384786:                     r13 = a0;
 1384787:                     r3 = _closure0_slot12;
 1384788:                     r3 = r3.default;
 1384789:                     r6 = r3.fs;
 1384790:                     r5 = r6.writeFile;
 1384791:                     r15 = _closure0_slot40;
~~~

#### Source line 1523503 — QuestionnaireScreen (source line 1523392)

~~~text
 1523493:                     r15 = _closure0_slot4;
 1523494:                     r15 = r15.default;
 1523495:                     r15 = r15.white;
 1523496:                     r7[1] = r15;
 1523497:                     r17 = r7;
 1523498:                     r16 = r14;
 1523499:                     r14 = copyDataProperties(r18, r17);
 1523500:                     r2[0] = r7;
 1523501:                     r7 = r6.jsx;
 1523502:                     r5 = _closure0_slot1;
 1523503:                     r6 = r5.StudyMetadataView;
 1523504:                     r5 = {'text': null, 'navigation': null, 'askedType': null, 'isEditable': true, 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': null, 'action': null};
 1523505:                     r5[0] = r13;
 1523506:                     r5[1] = r12;
 1523507:                     r5[2] = r11;
 1523508:                     r5[4] = r10;
 1523509:                     r5[5] = r9;
 1523510:                     r5[6] = r8;
 1523511:                     r5 = r7.bind(r0)(r6, r5);
 1523512:                     r2[1] = r5;
 1523513:                     r2 = r4.bind(r0)(r3, r2);
 1523514:                     return r2;
 1523515:                 }
 1523516:             };
 1523517:             var _closure0_slot7 = r4;
 1523518:             r4 = global;
 1523519:             r9 = r4.Object;
 1523520:             r7 = r9.defineProperty;
~~~

### InfoEditorScreen

Occurrences: 1

#### Source line 1539675 — InfoEditorScreen (source line 1539675)

~~~text
 1539665:     r3 = r8.bind(r2)(r3, r7, r6);
 1539666:     r8 = r0.__d;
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
~~~

### Info Editor

Occurrences: 4

#### Source line 222073 — options (source line 222058)

~~~text
  222063:                         r1 = 'screenTitle.studyDetail';
  222064:                         r1 = r2.bind(r3)(r1);
  222065:                         r0[0] = r1;
  222066:                         return r0;
  222067:                     };
  222068:                     r17[2] = r21;
  222069:                     r17 = r20.bind(r0)(r19, r17);
  222070:                     r14[17] = r17;
  222071:                     r20 = r16.jsx;
  222072:                     r19 = r15.Screen;
  222073:                     r17 = {'name': 'Info Editor', 'component': null, 'options': null};
  222074:                     r21 = _closure0_slot60;
  222075:                     r21 = r21.default;
  222076:                     r17[1] = r21;
  222077:                     r21 = function() { // Original name: options, environment: r18
  222078:                         r0 = {'title': null};
  222079:                         r1 = _closure0_slot75;
  222080:                         r3 = r1.i18n;
  222081:                         r2 = r3.t;
  222082:                         r1 = 'screenTitle.infoEditor';
  222083:                         r1 = r2.bind(r3)(r1);
  222084:                         r0[0] = r1;
  222085:                         return r0;
  222086:                     };
  222087:                     r17[2] = r21;
  222088:                     r17 = r20.bind(r0)(r19, r17);
  222089:                     r14[18] = r17;
  222090:                     r20 = r16.jsx;
~~~

#### Source line 565292 — get (source line 565207)

~~~text
  565282:         var _closure0_slot1 = r2;
  565283:         r1 = undefined;
  565284:         return r1;
  565285:     };
  565286:     r3 = r8.bind(r2)(r3, r7, r6);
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
  565301:         r2[4] = r1;
  565302:         r1 = {'noInternet': 'You are not connected to the internet.', 'genericError': 'There was an error. Please try again later.', 'uploadError': 'There was an error during upload: %{error}'};
  565303:         r2[5] = r1;
  565304:         r1 = {'storiesTab': 'Stories', 'recordingsTab': 'Recordings', 'create': 'Create', 'upload': 'Upload', 'connectToInternet': 'Connect to the Internet', 'noConnectionSubtitle': 'Unable to load stories and recordings without a connection.', 'whatAreStories': 'What are Stories?', 'whatBullet1': 'Dashboard visualisations of recordings', 'whatBullet2': 'Hosted on the web for easy sharing', 'whatBullet3': 'Data processing with minimal coding', 'tellStoriesWithData': 'Tell Stories with Data', 'tellStoriesSubtitle': 'Create data-driven stories with your recordings and share them on the web.', 'foundStories': 'Found %{count} %{noun} you own. Create more from scratch, duplicate an existing Story or start from a template.', 'storyNounSingular': 'Story', 'storyNounPlural': 'Stories', 'learnTo': 'Learn to:', 'uploadRecordings': 'Upload Recordings', 'uploadRecordingsSubtitle': 'Upload recordings to Sensor Logger Cloud to be used in Stories.', 'uploaded': 'Uploaded %{date}', 'recorded': 'Recorded %{date}'};
  565305:         r2[6] = r1;
  565306:         r1 = {'templateTitle': 'Start from a Template', 'templateSubtitle': 'Start with a pre-made template and customize it to fit the story you want to tell with your data.', 'templateAction': 'View Gallery', 'scratchTitle': 'Start from Scratch', 'scratchSubtitle': "I know what I am doing and I'm familiar with the basics of SQLite.", 'scratchAction': 'Create', 'duplicateTitle': 'Duplicate an Existing Story', 'duplicateSubtitle': 'I want to build on top of an existing Story and make it my own.', 'duplicateAction': 'Make a Copy', 'footnote': 'Anyone with the link can view and make copies of your story. Do not put sensitive information.'};
  565307:         r2[7] = r1;
  565308:         r1 = {'instruction': 'Start from a template and create your own data story.', 'footnote': 'You can also create Stories based on Stories others have made.', 'previewWithRealData': 'Preview with Real Data', 'whatIsItAbout': 'What is It About?', 'whatSensors': 'What Sensors are Used?', 'whatWillILearn': 'What Will I Learn?', 'category': 'Category', 'previewFootnote': 'You can also preview this template using your own recordings. Just visit the link and swap out the data in the Sources.', 'useTemplate': 'Use Template', 'copiedToClipboard': 'Copied to Clipboard', 'visitLink': 'Visit %{link} in any web browser, preferably on a larger screen or computer.'};
  565309:         r2[8] = r1;
~~~

#### Source line 1151696 — onSave (source line 1151668)

~~~text
 1151686:                             r9 = function() {
 1151687:                                 r0 = undefined;
 1151688:                                 return r0;
 1151689:                             };
 1151690:                             r13 = undefined;
 1151691:                             r10 = r6;
 1151692:                             r1 = r14[r4](r13, r12, r11, r10, r9, r8);
 1151693:                             return r0;
 1151694:                         };
 1151695:                         r2[3] = r1;
 1151696:                         r1 = 'Info Editor';
 1151697:                         r1 = r3.bind(r4)(r1, r2);
 1151698:                         r0 = undefined;
 1151699:                         return r0;
 1151700:                     };
 1151701:                     r6[3] = r9;
 1151702:                     r9 = {'position': 'absolute', 'bottom': 20, 'alignSelf': 'center'};
 1151703:                     r6[4] = r9;
 1151704:                     r5 = r8.bind(r0)(r7, r6);
 1151705: case 330:
 1151706:                     r4[1] = r5;
 1151707:                     r1[1] = r4;
 1151708:                     r1 = r3.bind(r0)(r2, r1);
 1151709:                     return r1;
 1151710:                 }
 1151711:             };
 1151712:             var _closure0_slot41 = r9;
 1151713:             r9 = function(a0) { // Original name: ActivationButtons, environment: r3
~~~

#### Source line 1168820 — onSave (source line 1168797)

~~~text
 1168810:                                 r7 = r1;
 1168811:                                 r5 = copyDataProperties(r8, r7);
 1168812:                                 r3 = _closure1_slot0;
 1168813:                                 r1[3] = r4;
 1168814:                                 r0 = undefined;
 1168815:                                 r1 = r2.bind(r0)(r1);
 1168816:                                 return r1;
 1168817:                             }
 1168818:                         };
 1168819:                         r1[2] = r0;
 1168820:                         r0 = 'Info Editor';
 1168821:                         r0 = r2.bind(r3)(r0, r1);
 1168822:                         return r0;
 1168823:                     };
 1168824:                     r20[3] = r23;
 1168825:                     r20 = r22.bind(r2)(r21, r20);
 1168826:                     r17[1] = r20;
 1168827:                     r17 = r19.bind(r2)(r18, r17);
 1168828:                     r16[2] = r17;
 1168829:                     r12[1] = r16;
 1168830:                     r12 = r15.bind(r2)(r13, r12);
 1168831:                     r11[5] = r12;
 1168832:                     r8[1] = r11;
 1168833:                     r8 = r10.bind(r2)(r9, r8);
 1168834:                     return r8;
 1168835: case 5894:
 1168836:                     r12 = _closure0_slot19;
 1168837:                     r10 = r12.jsx;
~~~

### initialInfo

Occurrences: 3

#### Source line 1151663 — onPress (source line 1151660)

~~~text
 1151653:                     r11 = 'studyDetail.edit';
 1151654:                     r11 = r12.bind(r13)(r11);
 1151655:                     r6[1] = r11;
 1151656:                     r10 = _closure0_slot14;
 1151657:                     r10 = r10.default;
 1151658:                     r10 = r10.grey5;
 1151659:                     r6[2] = r10;
 1151660:                     r9 = function() { // Original name: onPress, environment: r9
 1151661:                         r4 = _closure1_slot2;
 1151662:                         r3 = r4.navigate;
 1151663:                         r2 = {'initialInfo': null, 'accentColor': null, 'isEditing': true, 'onSave': null};
 1151664:                         r5 = _closure1_slot0;
 1151665:                         r2[0] = r5;
 1151666:                         r5 = _closure1_slot1;
 1151667:                         r2[1] = r5;
 1151668:                         r1 = function(a0) { // Original name: onSave, environment: r1
 1151669:                             r6 = {};
 1151670:                             r2 = _closure1_slot4;
 1151671:                             r12 = r6;
 1151672:                             r11 = r2;
 1151673:                             r3 = copyDataProperties(r13, r12);
 1151674:                             r3 = a0;
 1151675:                             r6['info'] = r3;
 1151676:                             r12 = _closure1_slot3;
 1151677:                             r7 = _closure1_slot5;
 1151678:                             r4 = _closure1_slot2;
 1151679:                             var _closure1_slot0 = r7;
 1151680:                             var _closure1_slot1 = r4;
~~~

#### Source line 1168792 — onPress (source line 1168789)

~~~text
 1168782:                     r20[1] = r24;
 1168783:                     r24 = 'Add Info';
 1168784:                     if(!r25) { _fun18629_ip = 5835; continue _fun18629 }
 1168785: case 5831:
 1168786:                     r24 = 'Edit Info';
 1168787: case 5835:
 1168788:                     r20[2] = r24;
 1168789:                     r23 = function() { // Original name: onPress, environment: r23
 1168790:                         r3 = _closure1_slot0;
 1168791:                         r2 = r3.navigate;
 1168792:                         r1 = {'initialInfo': null, 'accentColor': null, 'onSave': null};
 1168793:                         r4 = _closure1_slot22;
 1168794:                         r1[0] = r4;
 1168795:                         r4 = _closure1_slot3;
 1168796:                         r1[1] = r4;
 1168797:                         r0 = function(a0) { // Original name: onSave, environment: r0
 1168798:                             _fun35255: for(var _fun35255_ip = 0; ; ) switch(_fun35255_ip) {
 1168799: case 0:
 1168800:                                 r1 = _closure1_slot20;
 1168801:                                 if(!(typeof r1 !== 'object')) { _fun35255_ip = 23; continue _fun35255 }
 1168802: case 15:
 1168803:                                 r7 = 'Trying to call a non-function';
 1168804:                                 r2 = throwTypeError(r8);
 1168805: case 23:
 1168806:                                 r4 = a0;
 1168807:                                 r2 = _closure0_slot2;
 1168808:                                 r1 = {};
 1168809:                                 r6 = _closure0_slot1;
~~~

#### Source line 1539694 — InfoEditorScreen (source line 1539675)

~~~text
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
~~~

### isEditing

Occurrences: 2

#### Source line 1151663 — onPress (source line 1151660)

~~~text
 1151653:                     r11 = 'studyDetail.edit';
 1151654:                     r11 = r12.bind(r13)(r11);
 1151655:                     r6[1] = r11;
 1151656:                     r10 = _closure0_slot14;
 1151657:                     r10 = r10.default;
 1151658:                     r10 = r10.grey5;
 1151659:                     r6[2] = r10;
 1151660:                     r9 = function() { // Original name: onPress, environment: r9
 1151661:                         r4 = _closure1_slot2;
 1151662:                         r3 = r4.navigate;
 1151663:                         r2 = {'initialInfo': null, 'accentColor': null, 'isEditing': true, 'onSave': null};
 1151664:                         r5 = _closure1_slot0;
 1151665:                         r2[0] = r5;
 1151666:                         r5 = _closure1_slot1;
 1151667:                         r2[1] = r5;
 1151668:                         r1 = function(a0) { // Original name: onSave, environment: r1
 1151669:                             r6 = {};
 1151670:                             r2 = _closure1_slot4;
 1151671:                             r12 = r6;
 1151672:                             r11 = r2;
 1151673:                             r3 = copyDataProperties(r13, r12);
 1151674:                             r3 = a0;
 1151675:                             r6['info'] = r3;
 1151676:                             r12 = _closure1_slot3;
 1151677:                             r7 = _closure1_slot5;
 1151678:                             r4 = _closure1_slot2;
 1151679:                             var _closure1_slot0 = r7;
 1151680:                             var _closure1_slot1 = r4;
~~~

#### Source line 1539699 — InfoEditorScreen (source line 1539675)

~~~text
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
~~~

## Study metadata persistence helper and Info Editor save callers

### Study metadata persistence helper occurrence 1 — source line 1384775

~~~text
 1384763:             r12 = r14.bind(r15)(r5, r13, r12);
 1384764:             r15 = r10.Object;
 1384765:             r14 = r15.defineProperty;
 1384766:             r13 = {'enumerable': true, 'get': null};
 1384767:             r12 = function() { // Original name: get, environment: r4
 1384768:                 r0 = _closure0_slot58;
 1384769:                 return r0;
 1384770:             };
 1384771:             r13[1] = r12;
 1384772:             r12 = 'default';
 1384773:             r12 = r14.bind(r15)(r5, r12, r13);
 1384774:             r5['StudyMetadataView'] = r11;
 1384775:             r11 = function(a0, a1) { // Original name: persistMetadata, environment: r4
 1384776:                 _fun21008: for(var _fun21008_ip = 0; ; ) switch(_fun21008_ip) {
 1384777: case 0:
 1384778:                     r7 = a1;
 1384779:                     r1 = null;
 1384780:                     if(!(r7 != r1)) { _fun21008_ip = 109; continue _fun21008 }
 1384781: case 9:
 1384782:                     r2 = r7.length;
 1384783:                     r0 = 0;
 1384784:                     if(!(r2 !== r0)) { _fun21008_ip = 109; continue _fun21008 }
 1384785: case 20:
 1384786:                     r13 = a0;
 1384787:                     r3 = _closure0_slot12;
 1384788:                     r3 = r3.default;
 1384789:                     r6 = r3.fs;
 1384790:                     r5 = r6.writeFile;
 1384791:                     r15 = _closure0_slot40;
 1384792:                     r2 = global;
 1384793:                     r3 = r2.HermesInternal;
 1384794:                     r9 = r3.concat;
 1384795:                     r12 = '/StudyMetadata.json';
 1384796:                     r14 = '/';
 1384797:                     r16 = '';
 1384798:                     r4 = r17[r9](r16, r15, r14, r13, r12);
 1384799:                     r3 = r2.JSON;
 1384800:                     r2 = r3.stringify;
 1384801:                     r3 = r2.bind(r3)(r7);
 1384802:                     r2 = 'utf8';
 1384803:                     r2 = r5.bind(r6)(r4, r3, r2);
 1384804:                     return r2;
 1384805: case 109:
 1384806:                     r1 = undefined;
 1384807:                     return r1;
 1384808:                 }
 1384809:             };
 1384810:             r5['persistMetadata'] = r11;
 1384811:             r11 = function(a0) { // Original name: camelCaseToTitleCase
 1384812:                 _fun21010: for(var _fun21010_ip = 0; ; ) switch(_fun21010_ip) {
 1384813: case 0:
 1384814:                     r1 = a0;
 1384815:                     r2 = 'dBFS';
 1384816:                     if(!(r1 !== r2)) { _fun21010_ip = 74; continue _fun21010 }
 1384817: case 11:
 1384818:                     r4 = r1.replace;
 1384819:                     r3 = ' $1';
 1384820:                     r2 = /([A-Z])/g;
 1384821:                     r5 = r4.bind(r1)(r2, r3);
 1384822:                     r4 = r5.replace;
 1384823:                     r0 = undefined;
 1384824:                     r3 = /* fn#30043 already emitted */;
 1384825:                     r2 = /^./;
 1384826:                     r2 = r4.bind(r5)(r2, r3);
 1384827:                     return r2;
 1384828: case 74:
 1384829:                     return r1;
 1384830:                 }
 1384831:             };
 1384832:             r5['camelCaseToTitleCase'] = r11;
 1384833:             r5['KeyValuePairsView'] = r8;
 1384834:             r5['MapViewWrapper'] = r7;
 1384835:             r5['Switcher'] = r3;
 1384836:             r3 = r6[r0];
 1384837:             r7 = r9.bind(r1)(r3);
 1384838:             if(!r7) { _fun2929_ip = 420; continue _fun2929 }
 1384839: case 409:
 1384840:             r5 = r7.__esModule;
 1384841:             r3 = r7;
 1384842:             if(r5) { _fun2929_ip = 433; continue _fun2929 }
 1384843: case 420:
 1384844:             r5 = {'default': null};
 1384845:             r5[0] = r7;
 1384846:             r3 = r5;
 1384847: case 433:
 1384848:             var _closure0_slot0 = r3;
 1384849:             r3 = r6[r1];
 1384850:             r3 = r9.bind(r1)(r3);
 1384851:             var _closure0_slot1 = r3;
 1384852:             r3 = r6[r2];
 1384853:             r7 = r9.bind(r1)(r3);
 1384854:             if(!r7) { _fun2929_ip = 473; continue _fun2929 }
 1384855: case 462:
 1384856:             r5 = r7.__esModule;
 1384857:             r3 = r7;
 1384858:             if(r5) { _fun2929_ip = 486; continue _fun2929 }
 1384859: case 473:
 1384860:             r5 = {'default': null};
 1384861:             r5[0] = r7;
 1384862:             r3 = r5;
 1384863: case 486:
 1384864:             var _closure0_slot2 = r3;
 1384865:             r3 = r6[r3];
 1384866:             r7 = r9.bind(r1)(r3);
 1384867:             if(!r7) { _fun2929_ip = 513; continue _fun2929 }
 1384868: case 502:
 1384869:             r5 = r7.__esModule;
 1384870:             r3 = r7;
 1384871:             if(r5) { _fun2929_ip = 526; continue _fun2929 }
 1384872: case 513:
 1384873:             r5 = {'default': null};
 1384874:             r5[0] = r7;
 1384875:             r3 = r5;
 1384876: case 526:
 1384877:             var _closure0_slot3 = r3;
 1384878:             r3 = r6[r4];
 1384879:             r7 = r9.bind(r1)(r3);
 1384880:             var _closure0_slot0 = r7;
 1384881:             var _closure0_slot1 = r1;
 1384882:             if(!r7) { _fun2929_ip = 564; continue _fun2929 }
 1384883: case 553:
 1384884:             r5 = r7.__esModule;
 1384885:             r3 = r7;
 1384886:             if(r5) { _fun2929_ip = 613; continue _fun2929 }
 1384887: case 564:
 1384888:             r5 = {};
 1384889:             _closure0_slot1 = r5;
 1384890:             if(!r7) { _fun2929_ip = 604; continue _fun2929 }
 1384891: case 573:
 1384892:             r12 = r10.Object;
 1384893:             r11 = r12.keys;
 1384894:             r12 = r11.bind(r12)(r7);
 1384895:             r11 = r12.forEach;
 1384896:             r8 = function(a0) { // Environment: r8
 1384897:                 _fun29993: for(var _fun29993_ip = 0; ; ) switch(_fun29993_ip) {
 1384898: case 0:
 1384899:                     r5 = a0;
 1384900:                     var _closure1_slot0 = r5;
 1384901:                     r1 = 'default';
 1384902:                     if(!(r5 !== r1)) { _fun29993_ip = 96; continue _fun29993 }
 1384903: case 18:
 1384904:                     r3 = global;
 1384905:                     r6 = r3.Object;
 1384906:                     r4 = r6.getOwnPropertyDescriptor;
 1384907:                     r1 = _closure0_slot0;
 1384908:                     r1 = r4.bind(r6)(r1, r5);
 1384909:                     r4 = r3.Object;
 1384910:                     r3 = r4.defineProperty;
 1384911:                     r2 = _closure0_slot1;
 1384912:                     r6 = r1.get;
 1384913:                     if(r6) { _fun29993_ip = 85; continue _fun29993 }
 1384914: case 67:
 1384915:                     r6 = {'enumerable': true, 'get': null};
 1384916:                     r7 = function() { // Original name: get, environment: r7
 1384917:                         r1 = _closure0_slot0;
 1384918:                         r0 = _closure1_slot0;
 1384919:                         r0 = r1[r0];
 1384920:                         return r0;
 1384921:                     };
 1384922:                     r6[1] = r7;
 1384923:                     r1 = r6;
 1384924: case 85:
 1384925:                     r1 = r3.bind(r4)(r2, r5, r1);
 1384926:                     r0 = undefined;
 1384927:                     return r0;
 1384928: case 96:
 1384929:                     r0 = undefined;
 1384930:                     return r0;
 1384931:                 }
 1384932:             };
 1384933:             r8 = r11.bind(r12)(r8);
 1384934: case 604:
 1384935:             r5['default'] = r7;
 1384936:             r3 = r5;
 1384937: case 613:
 1384938:             var _closure0_slot4 = r3;
 1384939:             r3 = r6[r5];
 1384940:             r3 = r9.bind(r1)(r3);
 1384941:             var _closure0_slot5 = r3;
 1384942:             r3 = r6[r6];
 1384943:             r3 = r9.bind(r1)(r3);
 1384944:             var _closure0_slot6 = r3;
 1384945:             r3 = r6[r7];
 1384946:             r3 = r9.bind(r1)(r3);
 1384947:             var _closure0_slot7 = r3;
 1384948:             r3 = r6[r8];
 1384949:             r7 = r9.bind(r1)(r3);
 1384950:             var _closure0_slot0 = r7;
 1384951:             var _closure0_slot1 = r1;
 1384952:             if(!r7) { _fun2929_ip = 690; continue _fun2929 }
 1384953: case 679:
 1384954:             r5 = r7.__esModule;
~~~

### QuestionnaireScreen consumer occurrence 1 — source line 1523392

~~~text
 1523384:     r7 = 3118;
 1523385:     r6 = [53, 2922, 295, 1563, 615, 2403, 230];
 1523386:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1523387:         _fun3125: for(var _fun3125_ip = 0; ; ) switch(_fun3125_ip) {
 1523388: case 0:
 1523389:             r3 = a1;
 1523390:             r8 = a5;
 1523391:             r1 = a6;
 1523392:             r4 = function(a0) { // Original name: QuestionnaireScreen, environment: r2
 1523393:                 _fun22606: for(var _fun22606_ip = 0; ; ) switch(_fun22606_ip) {
 1523394: case 0:
 1523395:                     r4 = a0;
 1523396:                     r3 = r4.route;
 1523397:                     r12 = r4.navigation;
 1523398:                     var _closure1_slot0 = r12;
 1523399:                     r0 = undefined;
 1523400:                     var _closure1_slot1 = r0;
 1523401:                     var _closure1_slot2 = r0;
 1523402:                     r3 = r3.params;
 1523403:                     r13 = r3.text;
 1523404:                     r10 = r3.initialMetadata;
 1523405:                     r8 = r3.action;
 1523406:                     r11 = r3.type;
 1523407:                     r9 = r3.showReadOnlyStudyQuestionnaire;
 1523408:                     r7 = r3.cancelAction;
 1523409:                     _closure1_slot1 = r7;
 1523410:                     r3 = _closure0_slot3;
 1523411:                     r4 = r3.useStore;
 1523412:                     r14 = r4.bind(r0)();
 1523413:                     r4 = r14;
 1523414:                     r6 = r4[Symbol.iterator];
 1523415:                     r4 = r6().next;
 1523416:                     r14 = r4().value;
 1523417:                     r4 = r6;
 1523418:                     r1 = r4 === r0;
 1523419:                     r4 = undefined;
 1523420:                     if(r1) { _fun22606_ip = 116; continue _fun22606 }
 1523421: case 113:
 1523422:                     r4 = r14;
 1523423: case 116:
 1523424:                     if(r1) { _fun22606_ip = 122; continue _fun22606 }
 1523425: case 119:
 1523426:                     r6.return();
 1523427: case 122:
 1523428:                     r3 = r3.getAccentColor;
 1523429:                     r15 = r3.bind(r0)(r4);
 1523430:                     _closure1_slot2 = r15;
 1523431:                     r3 = _closure0_slot5;
 1523432:                     r3 = r3.useHorizontalSafePadding;
 1523433:                     r14 = r3.bind(r0)();
 1523434:                     r3 = _closure0_slot0;
 1523435:                     r6 = r3.default;
 1523436:                     r4 = r6.useLayoutEffect;
 1523437:                     r3 = new Array(3);
 1523438:                     r3[0] = r15;
 1523439:                     r3[1] = r7;
 1523440:                     r3[2] = r12;
 1523441:                     r2 = function() { // Environment: r2
 1523442:                         _fun30885: for(var _fun30885_ip = 0; ; ) switch(_fun30885_ip) {
 1523443: case 0:
 1523444:                             r3 = _closure1_slot0;
 1523445:                             r2 = r3.setOptions;
 1523446:                             r5 = _closure1_slot1;
 1523447:                             r4 = null;
 1523448:                             r0 = r5 == r4;
 1523449:                             if(r0) { _fun30885_ip = 31; continue _fun30885 }
 1523450: case 26:
 1523451:                             r4 = function() { // Environment: r1
 1523452:                                 r5 = _closure0_slot6;
 1523453:                                 r3 = r5.jsx;
 1523454:                                 r4 = _closure0_slot2;
 1523455:                                 r2 = r4.TouchableOpacity;
 1523456:                                 r1 = {'style': null, 'onPress': null, 'children': null};
 1523457:                                 r6 = {'minHeight': 32, 'paddingHorizontal': 10, 'justifyContent': 'center', 'alignItems': 'center'};
 1523458:                                 r1[0] = r6;
 1523459:                                 r6 = _closure1_slot1;
 1523460:                                 r1[1] = r6;
 1523461:                                 r6 = r5.jsx;
 1523462:                                 r5 = r4.Text;
 1523463:                                 r4 = {'style': null, 'children': 'Cancel'};
 1523464:                                 r7 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1523465:                                 r9 = _closure1_slot2;
 1523466:                                 r7[1] = r9;
 1523467:                                 r8 = _closure0_slot4;
 1523468:                                 r8 = r8.default;
 1523469:                                 r8 = r8.regularFont;
 1523470:                                 r7[2] = r8;
 1523471:                                 r4[0] = r7;
 1523472:                                 r0 = undefined;
 1523473:                                 r4 = r6.bind(r0)(r5, r4);
 1523474:                                 r1[2] = r4;
 1523475:                                 r1 = r3.bind(r0)(r2, r1);
 1523476:                                 return r1;
 1523477:                             };
 1523478: case 31:
 1523479:                             r1 = {'headerLeft': null, 'headerRight': null, 'gestureEnabled': false};
 1523480:                             r1[1] = r4;
 1523481:                             r1 = r2.bind(r3)(r1);
 1523482:                             r0 = undefined;
 1523483:                             return r0;
 1523484:                         }
 1523485:                     };
 1523486:                     r2 = r4.bind(r6)(r2, r3);
 1523487:                     r6 = _closure0_slot6;
 1523488:                     r4 = r6.jsx;
 1523489:                     r2 = _closure0_slot2;
 1523490:                     r3 = r2.View;
 1523491:                     r2 = {'style': null, 'children': null};
 1523492:                     r7 = {'flex': 1, 'backgroundColor': null};
 1523493:                     r15 = _closure0_slot4;
 1523494:                     r15 = r15.default;
 1523495:                     r15 = r15.white;
 1523496:                     r7[1] = r15;
 1523497:                     r17 = r7;
 1523498:                     r16 = r14;
 1523499:                     r14 = copyDataProperties(r18, r17);
 1523500:                     r2[0] = r7;
 1523501:                     r7 = r6.jsx;
 1523502:                     r5 = _closure0_slot1;
 1523503:                     r6 = r5.StudyMetadataView;
 1523504:                     r5 = {'text': null, 'navigation': null, 'askedType': null, 'isEditable': true, 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': null, 'action': null};
 1523505:                     r5[0] = r13;
 1523506:                     r5[1] = r12;
 1523507:                     r5[2] = r11;
 1523508:                     r5[4] = r10;
 1523509:                     r5[5] = r9;
 1523510:                     r5[6] = r8;
 1523511:                     r5 = r7.bind(r0)(r6, r5);
 1523512:                     r2[1] = r5;
 1523513:                     r2 = r4.bind(r0)(r3, r2);
 1523514:                     return r2;
 1523515:                 }
 1523516:             };
 1523517:             var _closure0_slot7 = r4;
 1523518:             r4 = global;
 1523519:             r9 = r4.Object;
 1523520:             r7 = r9.defineProperty;
 1523521:             r6 = '__esModule';
 1523522:             r5 = {'value': true};
 1523523:             r5 = r7.bind(r9)(r8, r6, r5);
 1523524:             r7 = r4.Object;
 1523525:             r6 = r7.defineProperty;
 1523526:             r5 = {'enumerable': true, 'get': null};
 1523527:             r4 = function() { // Original name: get, environment: r2
 1523528:                 r0 = _closure0_slot7;
 1523529:                 return r0;
 1523530:             };
 1523531:             r5[1] = r4;
 1523532:             r4 = 'default';
 1523533:             r4 = r6.bind(r7)(r8, r4, r5);
 1523534:             r4 = r1[r0];
 1523535:             r0 = undefined;
 1523536:             r6 = r3.bind(r0)(r4);
 1523537:             if(!r6) { _fun3125_ip = 113; continue _fun3125 }
 1523538: case 102:
 1523539:             r5 = r6.__esModule;
 1523540:             r4 = r6;
 1523541:             if(r5) { _fun3125_ip = 126; continue _fun3125 }
 1523542: case 113:
 1523543:             r5 = {'default': null};
 1523544:             r5[0] = r6;
 1523545:             r4 = r5;
 1523546: case 126:
 1523547:             var _closure0_slot0 = r4;
 1523548:             r4 = r1[r1];
 1523549:             r4 = r3.bind(r0)(r4);
 1523550:             var _closure0_slot1 = r4;
 1523551:             r4 = r1[r2];
 1523552:             r4 = r3.bind(r0)(r4);
 1523553:             var _closure0_slot2 = r4;
 1523554:             r4 = r1[r3];
 1523555:             r4 = r3.bind(r0)(r4);
 1523556:             var _closure0_slot3 = r4;
 1523557:             r4 = r1[r4];
 1523558:             r6 = r3.bind(r0)(r4);
 1523559:             if(!r6) { _fun3125_ip = 192; continue _fun3125 }
 1523560: case 181:
 1523561:             r5 = r6.__esModule;
 1523562:             r4 = r6;
 1523563:             if(r5) { _fun3125_ip = 205; continue _fun3125 }
 1523564: case 192:
 1523565:             r5 = {'default': null};
 1523566:             r5[0] = r6;
 1523567:             r4 = r5;
 1523568: case 205:
 1523569:             var _closure0_slot4 = r4;
 1523570:             r4 = r1[r5];
 1523571:             r4 = r3.bind(r0)(r4);
~~~

### Study Detail Info Editor onSave caller occurrence 1 — source line 1151668

~~~text
 1151068:                                                 r6 = copyDataProperties(r14, r13);
 1151069:                                                 r6 = _env_r6_slot0;
 1151070:                                                 r10['questionnaire'] = r6;
 1151071:                                                 r6 = new Array(1);
 1151072:                                                 r6[0] = r10;
 1151073:                                                 r12 = r9.participatingStudies;
 1151074:                                                 r11 = 1;
 1151075:                                                 r13 = r6;
 1151076:                                                 r0 = arraySpread(r14, r13, r12);
 1151077:                                                 r7 = r7.bind(r1)(r8, r6);
 1151078:                                                 r6 = r5.setNotificationsEnabledForStudy;
 1151079:                                                 r5 = _env_r5_slot19;
 1151080:                                                 r3 = _env_r3_slot1;
 1151081:                                                 r3 = r6.bind(r1)(r7, r5, r3);
 1151082:                                                 r2 = _env_r2_slot20;
 1151083:                                                 r2 = r2.activateStudy;
 1151084:                                                 r2 = r2.bind(r1)(r3, r4);
 1151085:                                                 return r2;
 1151086:                                             };
 1151087:                                             r9 = r11.bind(r10)(r9);
 1151088:                                             r9 = _closure2_slot4;
 1151089:                                             r8 = true;
 1151090:                                             r8 = r9.bind(r10)(r8);
 1151091:                                             r2 = r6;
 1151092:                                             _closure3_slot4 = r6;
 1151093: case 216: // try_end1
 1151094:                                             r8 = {'value': undefined, 'done': true};
 1151095:                                             return r8;
 1151096: case 224: // try_start_2
 1151097:                                             r5 = r5.promptNotificationsForStudy;
 1151098:                                             r7 = r5.bind(r7)();
 1151099:                                             r5 = 1;
 1151100:                                             _closure3_slot3 = r5;
 1151101:                                             r2 = r5;
 1151102:                                             _closure3_slot4 = r5;
 1151103: case 248: // try_end2
 1151104:                                             r5 = {'value': null, 'done': false};
 1151105:                                             r5[0] = r7;
 1151106:                                             return r5;
 1151107: case 260: // catch_target0 // catch_target1 // catch_target2
 1151108:                                             CatchBlockStart(arg_register=5);
 1151109:                                             r2 = r6;
 1151110:                                             _closure3_slot4 = r6;
 1151111:                                             throw r5;
 1151112: case 271:
 1151113:                                             r5 = 1;
 1151114:                                             if(!(r3 !== r5)) { _fun39591_ip = 302; continue _fun39591 }
 1151115: case 278:
 1151116:                                             if(!(r3 !== r4)) { _fun39591_ip = 290; continue _fun39591 }
 1151117: case 282:
 1151118:                                             r3 = {'value': undefined, 'done': true};
 1151119:                                             return r3;
 1151120: case 290:
 1151121:                                             r3 = {'value': null, 'done': true};
 1151122:                                             r3[0] = r0;
 1151123:                                             return r3;
 1151124: case 302:
 1151125:                                             throw r0;
 1151126: case 304:
 1151127:                                             r0 = 3;
 1151128:                                             r2 = r0;
 1151129:                                             _closure3_slot4 = r0;
 1151130:                                             r13 = 'Generator functions may not be called on executing generators';
 1151131:                                             r0 = throwTypeError(r14);
 1151132:                                         }
 1151133:                                     };
 1151134:                                     return r1;
 1151135:                                 };
 1151136:                                 r1 = this;
 1151137:                                 r1 = r3.bind(r0)(r2, r1, r4);
 1151138:                                 return r1;
 1151139:                             };
 1151140:                             r16 = undefined;
 1151141:                             r13 = r10;
 1151142:                             r12 = r9;
 1151143:                             r4 = r17[r7](r16, r15, r14, r13, r12, r11);
 1151144:                             _fun28631_ip = 173; continue _fun28631;
 1151145: case 115:
 1151146:                             r7 = function(a0) { // Original name: joinTheStudy, environment: r3
 1151147:                                 r7 = a0;
 1151148:                                 var _closure2_slot0 = r7;
 1151149:                                 r6 = _closure1_slot6;
 1151150:                                 r1 = true;
 1151151:                                 r0 = undefined;
 1151152:                                 r4 = r6.bind(r0)(r1);
 1151153:                                 r4 = _closure0_slot18;
 1151154:                                 r5 = r4.joinStudy;
 1151155:                                 r12 = _closure1_slot34;
 1151156:                                 r11 = _closure1_slot19;
 1151157:                                 r8 = /* fn#37829 already emitted */;
 1151158:                                 r13 = undefined;
 1151159:                                 r10 = r7;
 1151160:                                 r9 = r6;
 1151161:                                 r2 = r14[r5](r13, r12, r11, r10, r9, r8);
 1151162:                                 return r0;
 1151163:                             };
 1151164:                             r6 = _closure1_slot0;
 1151165:                             r5 = r6.navigate;
 1151166:                             r4 = {'fromScreen': 'Logger', 'type': 'Join Study', 'text': 'The study investigator has requested additional information when joining this study.', 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': false, 'action': null, 'cancelAction': null};
 1151167:                             r8 = r8.questionnaire;
 1151168:                             r4[3] = r8;
 1151169:                             r4[5] = r7;
 1151170:                             r3 = function() { // Original name: cancelAction, environment: r3
 1151171:                                 r3 = _closure0_slot20;
 1151172:                                 r4 = r3.navigateToStudyResetNav;
 1151173:                                 r8 = _closure1_slot0;
 1151174:                                 r7 = _closure1_slot1;
 1151175:                                 r1 = undefined;
 1151176:                                 r9 = undefined;
 1151177:                                 r6 = false;
 1151178:                                 r5 = false;
 1151179:                                 r2 = r10[r4](r9, r8, r7, r6, r5);
 1151180:                                 return r1;
 1151181:                             };
 1151182:                             r4[6] = r3;
 1151183:                             r3 = 'Questionnaire';
 1151184:                             r3 = r5.bind(r6)(r3, r4);
 1151185: case 173:
 1151186:                             return r1;
 1151187:                         }
 1151188:                     };
 1151189:                     r53[5] = r57;
 1151190:                     r53 = r56.bind(r3)(r55, r53);
 1151191:                     r7 = !r7;
 1151192:                     r53 = r54.bind(r3)(r7, r53);
 1151193:                     r52[1] = r53;
 1151194:                     r48[0] = r52;
 1151195:                     r48 = r51.bind(r3)(r50, r48);
 1151196:                     r48 = r49.bind(r3)(r6, r48);
 1151197:                     r44[1] = r48;
 1151198:                     r44 = r47.bind(r3)(r46, r44);
 1151199:                     r44 = r45.bind(r3)(r4, r44);
 1151200:                     r31[3] = r44;
 1151201:                     r46 = r21.renderIf;
 1151202:                     r45 = r39;
 1151203:                     if(!r45) { _fun18514_ip = 3261; continue _fun18514 }
 1151204: case 3258:
 1151205:                     r45 = r36;
 1151206: case 3261:
 1151207:                     r48 = r15.jsx;
 1151208:                     r47 = _closure0_slot43;
 1151209:                     r44 = {'userId': null, 'study': null, 'accentColor': null, 'state': null, 'setState': null, 'navigation': null};
 1151210:                     r44[0] = r27;
 1151211:                     r44[1] = r38;
 1151212:                     r44[2] = r29;
 1151213:                     r44[3] = r41;
 1151214:                     r44[4] = r37;
 1151215:                     r44[5] = r33;
 1151216:                     r44 = r48.bind(r3)(r47, r44);
 1151217:                     r44 = r46.bind(r3)(r45, r44);
 1151218:                     r31[4] = r44;
 1151219:                     r46 = r15.jsx;
 1151220:                     r44 = _closure0_slot21;
 1151221:                     r45 = r44.Divider;
 1151222:                     r44 = {'style': null};
 1151223:                     r47 = {'marginVertical': 0, 'marginTop': 12};
 1151224:                     r44[0] = r47;
 1151225:                     r44 = r46.bind(r3)(r45, r44);
 1151226:                     r31[5] = r44;
 1151227:                     r17[1] = r31;
 1151228:                     r17 = r24.bind(r3)(r18, r17);
 1151229:                     r13[1] = r17;
 1151230:                     r18 = r15.jsxs;
 1151231:                     r17 = r14.ScrollView;
 1151232:                     r14 = {'style': null, 'contentContainerStyle': null, 'keyboardShouldPersistTaps': 'always', 'children': null};
 1151233:                     r24 = {'backgroundColor': null};
 1151234:                     r25 = r25.default;
 1151235:                     r25 = r25.white;
 1151236:                     r24[0] = r25;
 1151237:                     r14[0] = r24;
 1151238:                     r14[1] = r19;
 1151239:                     r25 = r15.jsx;
 1151240:                     r19 = _closure0_slot3;
 1151241:                     r24 = r19.ScrollableSegmentedControl;
 1151242:                     r19 = {'accentColor': null, 'style': null, 'values': null, 'selectedIndex': null, 'onChange': null};
 1151243:                     r19[0] = r29;
 1151244:                     r31 = {'marginTop': 12, 'marginHorizontal': 10};
 1151245:                     r19[1] = r31;
 1151246:                     r19[2] = r30;
 1151247:                     r31 = r34.findIndex;
 1151248:                     r30 = function(a0) { // Environment: r22
 1151249:                         r1 = a0;
 1151250:                         r2 = r1.key;
 1151251:                         r1 = _closure1_slot8;
 1151252:                         r0 = r2 === r1;
 1151253:                         return r0;
 1151254:                     };
 1151255:                     r30 = r31.bind(r34)(r30);
 1151256:                     r19[3] = r30;
 1151257:                     r30 = function(a0) { // Original name: onChange, environment: r22
 1151258:                         r2 = _closure1_slot9;
 1151259:                         r3 = _closure1_slot39;
 1151260:                         r1 = a0;
 1151261:                         r1 = r3[r1];
 1151262:                         r1 = r1.key;
 1151263:                         r0 = undefined;
 1151264:                         r1 = r2.bind(r0)(r1);
 1151265:                         return r0;
 1151266:                     };
 1151267:                     r19[4] = r30;
 1151268:                     r24 = r25.bind(r3)(r24, r19);
 1151269:                     r19 = new Array(7);
 1151270:                     r19[0] = r24;
 1151271:                     r25 = r21.renderIf;
 1151272:                     r30 = r20.DETAILS;
 1151273:                     r34 = r15.jsx;
 1151274:                     r31 = _closure0_slot32;
 1151275:                     r24 = {'userId': null, 'study': null, 'decodedConfig': null, 'viewingAsInvestigator': null, 'accentColor': null, 'showActionSheetWithOptions': null, 'navigation': null, 'expired': null, 'state': null, 'setState': null};
 1151276:                     r24[0] = r27;
 1151277:                     r24[1] = r38;
 1151278:                     r24[2] = r43;
 1151279:                     r24[3] = r39;
 1151280:                     r24[4] = r29;
 1151281:                     r24[5] = r42;
 1151282:                     r24[6] = r33;
 1151283:                     r24[7] = r36;
 1151284:                     r24[8] = r41;
 1151285:                     r24[9] = r37;
 1151286:                     r24 = r34.bind(r3)(r31, r24);
 1151287:                     r4 = r23 === r30;
 1151288:                     r24 = r25.bind(r3)(r4, r24);
 1151289:                     r19[1] = r24;
 1151290:                     r25 = r21.renderIf;
 1151291:                     r30 = r20.INVITE;
 1151292:                     r34 = r15.jsx;
 1151293:                     r31 = _closure0_slot37;
 1151294:                     r24 = {'study': null, 'accentColor': null, 'viewingAsInvestigator': null, 'expired': null};
 1151295:                     r24[0] = r38;
 1151296:                     r24[1] = r29;
 1151297:                     r24[2] = r39;
 1151298:                     r24[3] = r36;
 1151299:                     r24 = r34.bind(r3)(r31, r24);
 1151300:                     r4 = r23 === r30;
 1151301:                     r24 = r25.bind(r3)(r4, r24);
 1151302:                     r19[2] = r24;
 1151303:                     r25 = r21.renderIf;
 1151304:                     r30 = r20.INFO;
 1151305:                     r34 = r15.jsx;
 1151306:                     r31 = _closure0_slot41;
 1151307:                     r24 = {'info': null, 'viewingAsInvestigator': null, 'accentColor': null, 'navigation': null, 'userId': null, 'study': null, 'setState': null, 'expired': null, 'connected': null};
 1151308:                     r24[0] = r40;
 1151309:                     r24[1] = r39;
 1151310:                     r24[2] = r29;
 1151311:                     r24[3] = r33;
 1151312:                     r24[4] = r27;
 1151313:                     r24[5] = r38;
 1151314:                     r24[6] = r37;
 1151315:                     r24[7] = r36;
 1151316:                     r24[8] = r35;
 1151317:                     r24 = r34.bind(r3)(r31, r24);
 1151318:                     r4 = r23 === r30;
 1151319:                     r24 = r25.bind(r3)(r4, r24);
 1151320:                     r19[3] = r24;
 1151321:                     r24 = r21.renderIfFn;
 1151322:                     r25 = r20.STATS;
 1151323:                     r22 = function() { // Environment: r22
 1151324:                         r2 = _closure0_slot26;
 1151325:                         r3 = r2.jsx;
 1151326:                         r2 = _closure0_slot40;
 1151327:                         r1 = {'stats': null, 'viewingAsInvestigator': null, 'state': null, 'daysRemaining': null, 'duration': null, 'deliveryMechanism': null};
 1151328:                         r5 = _closure1_slot40;
 1151329:                         r1[0] = r5;
 1151330:                         r5 = _closure1_slot2;
 1151331:                         r1[1] = r5;
 1151332:                         r5 = _closure1_slot10;
 1151333:                         r1[2] = r5;
 1151334:                         r5 = _closure1_slot42;
 1151335:                         r1[3] = r5;
 1151336:                         r5 = _closure1_slot25;
 1151337:                         r1[4] = r5;
 1151338:                         r4 = _closure1_slot14;
 1151339:                         r1[5] = r4;
 1151340:                         r0 = undefined;
 1151341:                         r1 = r3.bind(r0)(r2, r1);
 1151342:                         return r1;
 1151343:                     };
 1151344:                     r4 = r23 === r25;
 1151345:                     r22 = r24.bind(r3)(r4, r22);
 1151346:                     r19[4] = r22;
 1151347:                     r24 = r21.renderIf;
 1151348:                     r25 = r20.RECORDINGS;
 1151349:                     r31 = r15.jsx;
 1151350:                     r30 = _closure0_slot47;
 1151351:                     r22 = {'accentColor': null, 'navigation': null, 'studyId': null, 'deliveryMechanism': null, 'deleteAfterUpload': null};
 1151352:                     r22[0] = r29;
 1151353:                     r22[1] = r33;
 1151354:                     r22[2] = r28;
 1151355:                     r22[3] = r26;
 1151356:                     r22[4] = r32;
 1151357:                     r22 = r31.bind(r3)(r30, r22);
 1151358:                     r4 = r23 === r25;
 1151359:                     r22 = r24.bind(r3)(r4, r22);
 1151360:                     r19[5] = r22;
 1151361:                     r21 = r21.renderIf;
 1151362:                     r22 = r20.DATA;
 1151363:                     r25 = r15.jsx;
 1151364:                     r24 = _closure0_slot46;
 1151365:                     r20 = {'accentColor': null, 'studyId': null, 'userId': null, 'deliveryMechanism': null};
 1151366:                     r20[0] = r29;
 1151367:                     r20[1] = r28;
 1151368:                     r20[2] = r27;
 1151369:                     r20[3] = r26;
 1151370:                     r20 = r25.bind(r3)(r24, r20);
 1151371:                     r4 = r23 === r22;
 1151372:                     r20 = r21.bind(r3)(r4, r20);
 1151373:                     r19[6] = r20;
 1151374:                     r14[3] = r19;
 1151375:                     r14 = r18.bind(r3)(r17, r14);
 1151376:                     r13[2] = r14;
 1151377:                     r14 = null;
 1151378:                     if(!r16) { _fun18514_ip = 3949; continue _fun18514 }
 1151379: case 3919:
 1151380:                     r16 = r15.jsx;
 1151381:                     r10 = _closure0_slot10;
 1151382:                     r15 = r10.default;
 1151383:                     r10 = {'count': 50, 'explosionSpeed': 350, 'fallSpeed': 2000, 'fadeOut': true};
 1151384:                     r14 = r16.bind(r3)(r15, r10);
 1151385: case 3949:
 1151386:                     r10 = {'children': null};
 1151387:                     r13[3] = r14;
 1151388:                     r10[0] = r13;
 1151389:                     r10 = r12.bind(r3)(r11, r10);
 1151390:                     return r10;
 1151391:                 }
 1151392:             };
 1151393:             var _closure0_slot39 = r9;
 1151394:             r9 = function(a0) { // Original name: StudyStatistics, environment: r3
 1151395:                 _fun18515: for(var _fun18515_ip = 0; ; ) switch(_fun18515_ip) {
 1151396: case 0:
 1151397:                     r4 = a0;
 1151398:                     r12 = r4.stats;
 1151399:                     r3 = r4.viewingAsInvestigator;
 1151400:                     r5 = r4.state;
 1151401:                     r17 = r4.daysRemaining;
 1151402:                     r8 = r4.duration;
 1151403:                     r11 = r4.deliveryMechanism;
 1151404:                     r1 = undefined;
 1151405:                     var _closure1_slot0 = r1;
 1151406:                     r4 = _closure0_slot17;
 1151407:                     r4 = r4.getAccentColor;
 1151408:                     r9 = r4.bind(r1)(r5);
 1151409:                     _closure1_slot0 = r9;
 1151410:                     r2 = null;
 1151411:                     if(!(r12 != r2)) { _fun18515_ip = 639; continue _fun18515 }
 1151412: case 77:
 1151413:                     if(!r3) { _fun18515_ip = 84; continue _fun18515 }
 1151414: case 80:
 1151415:                     if(!(r12 == r2)) { _fun18515_ip = 86; continue _fun18515 }
 1151416: case 84:
 1151417:                     return r1;
 1151418: case 86:
 1151419:                     r3 = _closure0_slot26;
 1151420:                     r5 = r3.jsx;
 1151421:                     r3 = _closure0_slot9;
 1151422:                     r4 = r3.View;
 1151423:                     r3 = {'style': null, 'children': null};
 1151424:                     r7 = {'marginBottom': 45, 'marginHorizontal': 20};
 1151425:                     r3[0] = r7;
 1151426:                     r16 = r12.numParticipants;
 1151427:                     r7 = r12.numRecordings;
 1151428:                     r20 = r12.totalStorage;
 1151429:                     r19 = r12.studyStorage;
 1151430:                     r14 = r12.maxParticipants;
 1151431:                     r15 = r12.maxStorage;
 1151432:                     r13 = {'name': null, 'value': null, 'maximum': null, 'unit': null, 'explanations': null};
 1151433:                     r12 = _closure0_slot8;
 1151434:                     r22 = r12.i18n;
 1151435:                     r21 = r22.t;
 1151436:                     r18 = 'studyDetail.stats.daysRemaining';
 1151437:                     r18 = r21.bind(r22)(r18);
 1151438:                     r13[0] = r18;
 1151439:                     r13[1] = r17;
 1151440:                     r13[2] = r8;
 1151441:                     r18 = r12.i18n;
 1151442:                     r17 = r18.t;
 1151443:                     r8 = 'studyDetail.stats.days';
 1151444:                     r8 = r17.bind(r18)(r8);
 1151445:                     r13[3] = r8;
 1151446:                     r18 = r12.i18n;
 1151447:                     r17 = r18.t;
 1151448:                     r8 = 'studyDetail.stats.daysRemainingExplanation';
 1151449:                     r8 = r17.bind(r18)(r8);
 1151450:                     r13[4] = r8;
 1151451:                     r8 = new Array(2);
 1151452:                     r8[0] = r13;
 1151453:                     r13 = {'name': null, 'value': null, 'maximum': null, 'explanations': null};
 1151454:                     r21 = r12.i18n;
 1151455:                     r18 = r21.t;
 1151456:                     r17 = 'studyDetail.stats.participants';
 1151457:                     r17 = r18.bind(r21)(r17);
 1151458:                     r13[0] = r17;
 1151459:                     r13[1] = r16;
 1151460:                     r13[2] = r14;
 1151461:                     r18 = r12.i18n;
 1151462:                     r17 = r18.t;
 1151463:                     r16 = {'count': null};
 1151464:                     r16[0] = r14;
 1151465:                     r14 = 'studyDetail.stats.participantsExplanation';
 1151466:                     r14 = r17.bind(r18)(r14, r16);
 1151467:                     r13[3] = r14;
 1151468:                     r8[1] = r13;
 1151469:                     r13 = 'Sensor Logger Cloud';
 1151470:                     if(!(r11 === r13)) { _fun18515_ip = 542; continue _fun18515 }
 1151471: case 341:
 1151472:                     r14 = r8.push;
 1151473:                     r13 = {'name': null, 'value': null, 'explanations': null};
 1151474:                     r18 = r12.i18n;
 1151475:                     r17 = r18.t;
 1151476:                     r16 = 'studyDetail.stats.recordings';
 1151477:                     r16 = r17.bind(r18)(r16);
 1151478:                     r13[0] = r16;
 1151479:                     r13[1] = r7;
 1151480:                     r17 = r12.i18n;
 1151481:                     r16 = r17.t;
 1151482:                     r7 = 'studyDetail.stats.recordingsExplanation';
 1151483:                     r7 = r16.bind(r17)(r7);
 1151484:                     r13[2] = r7;
 1151485:                     r7 = {'name': null, 'value': null, 'subvalue': null, 'maximum': null, 'unit': 'GB', 'explanations': null};
 1151486:                     r18 = r12.i18n;
 1151487:                     r17 = r18.t;
 1151488:                     r16 = 'studyDetail.stats.storage';
 1151489:                     r16 = r17.bind(r18)(r16);
 1151490:                     r7[0] = r16;
 1151491:                     r16 = r20.toFixed;
 1151492:                     r0 = 1;
 1151493:                     r16 = r16.bind(r20)(r0);
 1151494:                     r7[1] = r16;
 1151495:                     r16 = r19.toFixed;
 1151496:                     r16 = r16.bind(r19)(r0);
 1151497:                     r7[2] = r16;
 1151498:                     r7[3] = r15;
 1151499:                     r18 = r12.i18n;
 1151500:                     r17 = r18.t;
 1151501:                     r16 = {'maxStorage': null, 'totalStorage': null, 'studyStorage': null};
 1151502:                     r16[0] = r15;
 1151503:                     r15 = r20.toFixed;
 1151504:                     r15 = r15.bind(r20)(r0);
 1151505:                     r16[1] = r15;
 1151506:                     r15 = r19.toFixed;
 1151507:                     r15 = r15.bind(r19)(r0);
 1151508:                     r16[2] = r15;
 1151509:                     r15 = 'studyDetail.stats.storageExplanation';
 1151510:                     r15 = r17.bind(r18)(r15, r16);
 1151511:                     r7[5] = r15;
 1151512:                     r7 = r14.bind(r8)(r13, r7);
 1151513: case 542:
 1151514:                     r7 = 'Bring Your Own Bucket';
 1151515:                     if(!(r11 === r7)) { _fun18515_ip = 612; continue _fun18515 }
 1151516: case 550:
 1151517:                     r11 = r8.push;
 1151518:                     r7 = {'name': null, 'explanations': null};
 1151519:                     r15 = r12.i18n;
 1151520:                     r14 = r15.t;
 1151521:                     r13 = 'studyDetail.stats.recordings';
 1151522:                     r13 = r14.bind(r15)(r13);
 1151523:                     r7[0] = r13;
 1151524:                     r14 = r12.i18n;
 1151525:                     r13 = r14.t;
 1151526:                     r12 = 'studyDetail.stats.byobRecordingsExplanation';
 1151527:                     r12 = r13.bind(r14)(r12);
 1151528:                     r7[1] = r12;
 1151529:                     r7 = r11.bind(r8)(r7);
 1151530: case 612:
 1151531:                     r7 = r8.map;
 1151532:                     r6 = function(a0) { // Environment: r6
 1151533:                         _fun28635: for(var _fun28635_ip = 0; ; ) switch(_fun28635_ip) {
 1151534: case 0:
 1151535:                             r2 = a0;
 1151536:                             r4 = _closure0_slot26;
 1151537:                             r5 = r4.jsx;
 1151538:                             r3 = _closure0_slot20;
 1151539:                             r4 = r3.StatsHeadUpDisplay;
 1151540:                             r3 = {};
 1151541:                             r10 = r3;
 1151542:                             r9 = r2;
 1151543:                             r6 = copyDataProperties(r11, r10);
 1151544:                             r6 = _closure1_slot0;
 1151545:                             r3['accentColor'] = r6;
 1151546:                             r7 = r2.name;
 1151547:                             r6 = 'Days Remaining';
 1151548:                             r0 = r7 === r6;
 1151549:                             if(r0) { _fun28635_ip = 79; continue _fun28635 }
 1151550: case 66:
 1151551:                             r7 = r2.name;
 1151552:                             r6 = 'Participants';
 1151553:                             r0 = r7 === r6;
 1151554: case 79:
 1151555:                             r3['discrete'] = r0;
 1151556:                             r2 = r2.name;
 1151557:                             r0 = undefined;
 1151558:                             r2 = r5.bind(r0)(r4, r3, r2);
 1151559:                             return r2;
 1151560:                         }
 1151561:                     };
 1151562:                     r6 = r7.bind(r8)(r6);
 1151563:                     r3[1] = r6;
 1151564:                     r3 = r5.bind(r1)(r4, r3);
 1151565:                     return r3;
 1151566: case 639:
 1151567:                     r6 = _closure0_slot26;
 1151568:                     r5 = r6.jsx;
 1151569:                     r3 = _closure0_slot9;
 1151570:                     r4 = r3.View;
 1151571:                     r3 = {'style': null, 'children': null};
 1151572:                     r7 = {'marginTop': 50};
 1151573:                     r3[0] = r7;
 1151574:                     r8 = r6.jsx;
 1151575:                     r6 = _closure0_slot20;
 1151576:                     r7 = r6.ZeroState;
 1151577:                     r6 = {'iconName': 'hourglass', 'title': null, 'accentColor': null, 'small': true};
 1151578:                     r10 = _closure0_slot8;
 1151579:                     r12 = r10.i18n;
 1151580:                     r11 = r12.t;
 1151581:                     r10 = 'studyDetail.stats.loadingStats';
 1151582:                     r10 = r11.bind(r12)(r10);
 1151583:                     r6[1] = r10;
 1151584:                     r6[2] = r9;
 1151585:                     r6 = r8.bind(r1)(r7, r6);
 1151586:                     r3[1] = r6;
 1151587:                     r3 = r5.bind(r1)(r4, r3);
 1151588:                     return r3;
 1151589:                 }
 1151590:             };
 1151591:             var _closure0_slot40 = r9;
 1151592:             r9 = function(a0) { // Original name: InfoSection, environment: r3
 1151593:                 _fun18516: for(var _fun18516_ip = 0; ; ) switch(_fun18516_ip) {
 1151594: case 0:
 1151595:                     r1 = a0;
 1151596:                     r14 = r1.info;
 1151597:                     var _closure1_slot0 = r14;
 1151598:                     r5 = r1.viewingAsInvestigator;
 1151599:                     r2 = r1.accentColor;
 1151600:                     var _closure1_slot1 = r2;
 1151601:                     r2 = r1.navigation;
 1151602:                     var _closure1_slot2 = r2;
 1151603:                     r2 = r1.userId;
 1151604:                     var _closure1_slot3 = r2;
 1151605:                     r2 = r1.study;
 1151606:                     var _closure1_slot4 = r2;
 1151607:                     r2 = r1.setState;
 1151608:                     var _closure1_slot5 = r2;
 1151609:                     r2 = r1.expired;
 1151610:                     r1 = r1.connected;
 1151611:                     if(!r5) { _fun18516_ip = 88; continue _fun18516 }
 1151612: case 85:
 1151613:                     r5 = !r2;
 1151614: case 88:
 1151615:                     if(!r5) { _fun18516_ip = 94; continue _fun18516 }
 1151616: case 91:
 1151617:                     r5 = r1;
 1151618: case 94:
 1151619:                     r6 = _closure0_slot26;
 1151620:                     r3 = r6.jsxs;
 1151621:                     r4 = _closure0_slot9;
 1151622:                     r2 = r4.View;
 1151623:                     r1 = {'style': null, 'children': null};
 1151624:                     r7 = {'flex': 1};
 1151625:                     r1[0] = r7;
 1151626:                     r8 = r6.jsx;
 1151627:                     r7 = r4.ScrollView;
 1151628:                     r4 = {'style': null, 'contentContainerStyle': null, 'children': null};
 1151629:                     r11 = {'paddingHorizontal': 15};
 1151630:                     r4[0] = r11;
 1151631:                     r11 = {'paddingTop': 15, 'paddingBottom': 80};
 1151632:                     r4[1] = r11;
 1151633:                     r13 = r6.jsx;
 1151634:                     r11 = _closure0_slot4;
 1151635:                     r12 = r11.MarkdownView;
 1151636:                     r11 = {'markdown': null};
 1151637:                     r11[0] = r14;
 1151638:                     r0 = undefined;
 1151639:                     r11 = r13.bind(r0)(r12, r11);
 1151640:                     r4[2] = r11;
 1151641:                     r7 = r8.bind(r0)(r7, r4);
 1151642:                     r4 = new Array(2);
 1151643:                     r4[0] = r7;
 1151644:                     if(!r5) { _fun18516_ip = 330; continue _fun18516 }
 1151645: case 230:
 1151646:                     r8 = r6.jsx;
 1151647:                     r6 = _closure0_slot20;
 1151648:                     r7 = r6.PillButton;
 1151649:                     r6 = {'icon': 'pencil-alt', 'text': null, 'backgroundColor': null, 'onPress': null, 'style': null};
 1151650:                     r11 = _closure0_slot8;
 1151651:                     r13 = r11.i18n;
 1151652:                     r12 = r13.t;
 1151653:                     r11 = 'studyDetail.edit';
 1151654:                     r11 = r12.bind(r13)(r11);
 1151655:                     r6[1] = r11;
 1151656:                     r10 = _closure0_slot14;
 1151657:                     r10 = r10.default;
 1151658:                     r10 = r10.grey5;
 1151659:                     r6[2] = r10;
 1151660:                     r9 = function() { // Original name: onPress, environment: r9
 1151661:                         r4 = _closure1_slot2;
 1151662:                         r3 = r4.navigate;
 1151663:                         r2 = {'initialInfo': null, 'accentColor': null, 'isEditing': true, 'onSave': null};
 1151664:                         r5 = _closure1_slot0;
 1151665:                         r2[0] = r5;
 1151666:                         r5 = _closure1_slot1;
 1151667:                         r2[1] = r5;
 1151668:                         r1 = function(a0) { // Original name: onSave, environment: r1
 1151669:                             r6 = {};
 1151670:                             r2 = _closure1_slot4;
 1151671:                             r12 = r6;
 1151672:                             r11 = r2;
 1151673:                             r3 = copyDataProperties(r13, r12);
 1151674:                             r3 = a0;
 1151675:                             r6['info'] = r3;
 1151676:                             r12 = _closure1_slot3;
 1151677:                             r7 = _closure1_slot5;
 1151678:                             r4 = _closure1_slot2;
 1151679:                             var _closure1_slot0 = r7;
 1151680:                             var _closure1_slot1 = r4;
 1151681:                             r3 = _closure0_slot18;
 1151682:                             r4 = r3.updateStudy;
 1151683:                             r11 = r2.studyId;
 1151684:                             r0 = undefined;
 1151685:                             r8 = /* fn#28616 already emitted */;
 1151686:                             r9 = function() {
 1151687:                                 r0 = undefined;
 1151688:                                 return r0;
 1151689:                             };
 1151690:                             r13 = undefined;
 1151691:                             r10 = r6;
 1151692:                             r1 = r14[r4](r13, r12, r11, r10, r9, r8);
 1151693:                             return r0;
 1151694:                         };
 1151695:                         r2[3] = r1;
 1151696:                         r1 = 'Info Editor';
 1151697:                         r1 = r3.bind(r4)(r1, r2);
 1151698:                         r0 = undefined;
 1151699:                         return r0;
 1151700:                     };
 1151701:                     r6[3] = r9;
 1151702:                     r9 = {'position': 'absolute', 'bottom': 20, 'alignSelf': 'center'};
 1151703:                     r6[4] = r9;
 1151704:                     r5 = r8.bind(r0)(r7, r6);
 1151705: case 330:
 1151706:                     r4[1] = r5;
 1151707:                     r1[1] = r4;
 1151708:                     r1 = r3.bind(r0)(r2, r1);
 1151709:                     return r1;
 1151710:                 }
 1151711:             };
 1151712:             var _closure0_slot41 = r9;
 1151713:             r9 = function(a0) { // Original name: ActivationButtons, environment: r3
 1151714:                 _fun18517: for(var _fun18517_ip = 0; ; ) switch(_fun18517_ip) {
 1151715: case 0:
 1151716:                     r2 = a0;
 1151717:                     r1 = r2.isActive;
 1151718:                     r7 = r2.expired;
 1151719:                     r5 = r2.accentColor;
 1151720:                     r3 = r2.setState;
 1151721:                     var _closure1_slot0 = r3;
 1151722:                     r2 = r2.study;
 1151723:                     var _closure1_slot1 = r2;
 1151724:                     r2 = _closure0_slot26;
 1151725:                     r3 = r2.jsx;
 1151726:                     r2 = _closure0_slot31;
 1151727:                     if(r1) { _fun18517_ip = 148; continue _fun18517 }
 1151728: case 62:
 1151729:                     r1 = {'icon': 'play', 'title': null, 'color': null, 'accentColor': null, 'enabled': null, 'onPress': null};
 1151730:                     r8 = _closure0_slot8;
 1151731:                     r10 = r8.i18n;
 1151732:                     r9 = r10.t;
 1151733:                     r8 = 'studyDetail.activate';
 1151734:                     r8 = r9.bind(r10)(r8);
 1151735:                     r1[1] = r8;
 1151736:                     r8 = _closure0_slot14;
 1151737:                     r8 = r8.default;
 1151738:                     r8 = r8.green3;
 1151739:                     r1[2] = r8;
 1151740:                     r1[3] = r5;
 1151741:                     r0 = !r7;
 1151742:                     r1[4] = r0;
 1151743:                     r7 = function() { // Original name: onPress, environment: r4
 1151744:                         r2 = _closure1_slot0;
 1151745:                         r0 = undefined;
 1151746:                         r1 = function(a0) { // Environment: r1
 1151747:                             r1 = _closure0_slot20;
 1151748:                             r3 = r1.activateStudy;
 1151749:                             r2 = _closure1_slot1;
 1151750:                             r0 = undefined;
 1151751:                             r1 = a0;
 1151752:                             r1 = r3.bind(r0)(r1, r2);
 1151753:                             return r1;
 1151754:                         };
 1151755:                         r1 = r2.bind(r0)(r1);
 1151756:                         return r0;
 1151757:                     };
 1151758:                     r1[5] = r7;
 1151759:                     r0 = undefined;
 1151760:                     r1 = r3.bind(r0)(r2, r1);
 1151761:                     return r1;
 1151762: case 148:
 1151763:                     r1 = {'icon': 'pause', 'title': null, 'color': null, 'accentColor': null, 'onPress': null};
 1151764:                     r7 = _closure0_slot8;
 1151765:                     r9 = r7.i18n;
 1151766:                     r8 = r9.t;
 1151767:                     r7 = 'studyDetail.pause';
 1151768:                     r7 = r8.bind(r9)(r7);
 1151769:                     r1[1] = r7;
 1151770:                     r6 = _closure0_slot14;
 1151771:                     r6 = r6.default;
 1151772:                     r6 = r6.red2;
 1151773:                     r1[2] = r6;
 1151774:                     r1[3] = r5;
 1151775:                     r4 = function() { // Original name: onPress, environment: r4
 1151776:                         r2 = _closure1_slot0;
 1151777:                         r0 = undefined;
 1151778:                         r1 = function(a0) { // Environment: r1
 1151779:                             r1 = _closure0_slot20;
 1151780:                             r2 = r1.pauseStudy;
 1151781:                             r0 = undefined;
 1151782:                             r1 = a0;
 1151783:                             r1 = r2.bind(r0)(r1);
 1151784:                             return r1;
 1151785:                         };
 1151786:                         r1 = r2.bind(r0)(r1);
 1151787:                         return r1;
 1151788:                     };
 1151789:                     r1[4] = r4;
 1151790:                     r0 = undefined;
 1151791:                     r1 = r3.bind(r0)(r2, r1);
 1151792:                     return r1;
 1151793:                 }
 1151794:             };
 1151795:             var _closure0_slot42 = r9;
 1151796:             r9 = function(a0) { // Original name: ReactivateStudyButton, environment: r3
 1151797:                 _fun18518: for(var _fun18518_ip = 0; ; ) switch(_fun18518_ip) {
 1151798: case 0:
 1151799:                     r3 = a0;
 1151800:                     r4 = r3.userId;
 1151801:                     var _closure1_slot0 = r4;
 1151802:                     r8 = r3.accentColor;
 1151803:                     r4 = r3.state;
 1151804:                     r5 = r3.setState;
 1151805:                     var _closure1_slot1 = r5;
 1151806:                     r5 = r3.study;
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
~~~

### Details screen Info Editor launch/save context — source line 1168792

~~~text
 1167692:                     r11[2] = r12;
 1167693:                     r8[1] = r11;
 1167694:                     r8 = r10.bind(r2)(r9, r8);
 1167695:                     return r8;
 1167696: case 3172:
 1167697:                     r34 = _closure0_slot6;
 1167698:                     r8 = r34.getStudyStorage;
 1167699:                     r50 = r8.bind(r2)(r33);
 1167700:                     r12 = _closure0_slot19;
 1167701:                     r10 = r12.jsxs;
 1167702:                     r39 = _closure0_slot4;
 1167703:                     r9 = r39.View;
 1167704:                     r8 = {'style': null, 'children': null};
 1167705:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
 1167706:                     r3 = _closure0_slot21;
 1167707:                     r11[1] = r3;
 1167708:                     r8[0] = r11;
 1167709:                     r32 = r12.jsx;
 1167710:                     r15 = r39.Text;
 1167711:                     r11 = {'style': null, 'children': null};
 1167712:                     r51 = _closure0_slot54;
 1167713:                     r38 = r51.bodyText;
 1167714:                     r11[0] = r38;
 1167715:                     r38 = 'How should the participants share their data with you?';
 1167716:                     if(!r18) { _fun18629_ip = 3274; continue _fun18629 }
 1167717: case 3270:
 1167718:                     r38 = 'The data delivery method cannot be changed after the Study has been created.';
 1167719: case 3274:
 1167720:                     r42 = /* fn#35254 already emitted */;
 1167721:                     r11[1] = r38;
 1167722:                     r15 = r32.bind(r2)(r15, r11);
 1167723:                     r11 = new Array(7);
 1167724:                     r11[0] = r15;
 1167725:                     r41 = r12.jsx;
 1167726:                     r15 = _closure0_slot10;
 1167727:                     r38 = r15.MultiOptionSelector;
 1167728:                     r32 = {'options': null, 'selected': null, 'setSelected': null, 'accentColor': null, 'disabled': null};
 1167729:                     r52 = _closure0_slot29;
 1167730:                     r32[0] = r52;
 1167731:                     r32[1] = r40;
 1167732:                     r32[2] = r42;
 1167733:                     r32[3] = r24;
 1167734:                     r32[4] = r18;
 1167735:                     r32 = r41.bind(r2)(r38, r32);
 1167736:                     r11[1] = r32;
 1167737:                     r38 = r15.renderIf;
 1167738:                     r42 = r12.jsx;
 1167739:                     r41 = r39.View;
 1167740:                     r32 = {'style': null, 'children': null};
 1167741:                     r52 = {'marginBottom': 4294967281, 'marginHorizontal': 4294967276};
 1167742:                     r32[0] = r52;
 1167743:                     r54 = r12.jsx;
 1167744:                     r53 = r15.LinkItem;
 1167745:                     r55 = 'European Union';
 1167746:                     r52 = 'eu';
 1167747:                     if(!(r56 !== r52)) { _fun18629_ip = 3427; continue _fun18629 }
 1167748: case 3411:
 1167749:                     r55 = 'Automatic';
 1167750:                     r52 = 'us';
 1167751:                     if(!(r56 === r52)) { _fun18629_ip = 3427; continue _fun18629 }
 1167752: case 3423:
 1167753:                     r55 = 'United States';
 1167754: case 3427:
 1167755:                     r52 = 'Sensor Logger Cloud';
 1167756:                     r3 = r40 === r52;
 1167757:                     r52 = {'title': 'Storage Location', 'icon': 'globe', 'value': null, 'onPress': null};
 1167758:                     r52[2] = r55;
 1167759:                     r55 = function() { // Original name: onPress, environment: r23
 1167760:                         r4 = _closure1_slot0;
 1167761:                         r3 = r4.navigate;
 1167762:                         r2 = {'initialStorageRegion': null, 'isEditMode': null, 'onChange': null};
 1167763:                         r5 = _closure1_slot23;
 1167764:                         r2[0] = r5;
 1167765:                         r5 = _closure1_slot6;
 1167766:                         r2[1] = r5;
 1167767:                         r1 = function(a0) { // Original name: onChange, environment: r1
 1167768:                             r2 = a0;
 1167769:                             var _closure2_slot0 = r2;
 1167770:                             r2 = _closure1_slot2;
 1167771:                             r0 = undefined;
 1167772:                             r1 = function(a0) { // Environment: r1
 1167773:                                 r0 = {};
 1167774:                                 r2 = a0;
 1167775:                                 r3 = r0;
 1167776:                                 r1 = copyDataProperties(r4, r3);
 1167777:                                 r1 = _closure2_slot0;
 1167778:                                 r0['storageRegion'] = r1;
 1167779:                                 return r0;
 1167780:                             };
 1167781:                             r1 = r2.bind(r0)(r1);
 1167782:                             return r1;
 1167783:                         };
 1167784:                         r2[2] = r1;
 1167785:                         r1 = 'Storage Location';
 1167786:                         r1 = r3.bind(r4)(r1, r2);
 1167787:                         r0 = undefined;
 1167788:                         return r0;
 1167789:                     };
 1167790:                     r52[3] = r55;
 1167791:                     r52 = r54.bind(r2)(r53, r52);
 1167792:                     r32[1] = r52;
 1167793:                     r32 = r42.bind(r2)(r41, r32);
 1167794:                     r32 = r38.bind(r2)(r3, r32);
 1167795:                     r11[2] = r32;
 1167796:                     r38 = r15.renderIf;
 1167797:                     r42 = r12.jsx;
 1167798:                     r41 = r15.StatsHeadUpDisplay;
 1167799:                     r32 = {'accentColor': null, 'name': 'Cloud Storage', 'value': null, 'maximum': null, 'unit': 'GB', 'explanations': 'Storage used across all your Studies. Upgrade subscription to increase.'};
 1167800:                     r32[0] = r24;
 1167801:                     r53 = r50.used;
 1167802:                     r52 = r53.toFixed;
 1167803:                     r0 = 1;
 1167804:                     r52 = r52.bind(r53)(r0);
 1167805:                     r32[2] = r52;
 1167806:                     r50 = r50.limit;
 1167807:                     r32[3] = r50;
 1167808:                     r32 = r42.bind(r2)(r41, r32);
 1167809:                     r32 = r38.bind(r2)(r3, r32);
 1167810:                     r11[3] = r32;
 1167811:                     r38 = r15.renderIf;
 1167812:                     r41 = r12.jsx;
 1167813:                     r42 = _closure0_slot34;
 1167814:                     r32 = {'title': 'Upload Instructions', 'placeholder': 'Please upload your data to...', 'description': 'Let your participants what they need to do after each recording.', 'value': null, 'onChangeText': null, 'multiline': true, 'generatingFunc': null, 'accentColor': null};
 1167815:                     r32[3] = r44;
 1167816:                     r32[4] = r43;
 1167817:                     r43 = undefined;
 1167818:                     if(r18) { _fun18629_ip = 3604; continue _fun18629 }
 1167819: case 3599:
 1167820:                     r43 = function() { // Environment: r23
 1167821:                         _fun28763: for(var _fun28763_ip = 0; ; ) switch(_fun28763_ip) {
 1167822: case 0:
 1167823:                             r1 = _closure1_slot11;
 1167824:                             r2 = _closure0_slot8;
 1167825:                             r3 = r2.UploadInstructions;
 1167826:                             r6 = global;
 1167827:                             r5 = r6.Math;
 1167828:                             r4 = r5.floor;
 1167829:                             r7 = r6.Math;
 1167830:                             r6 = r7.random;
 1167831:                             r6 = r6.bind(r7)();
 1167832:                             r2 = r2.UploadInstructions;
 1167833:                             r2 = r2.length;
 1167834:                             r2 = r6 * r2;
 1167835:                             r2 = r4.bind(r5)(r2);
 1167836:                             r4 = r3[r2];
 1167837:                             if(!(typeof r1 !== 'object')) { _fun28763_ip = 89; continue _fun28763 }
 1167838: case 81:
 1167839:                             r9 = 'Trying to call a non-function';
 1167840:                             r2 = throwTypeError(r10);
 1167841: case 89:
 1167842:                             r2 = _closure0_slot2;
 1167843:                             r1 = {};
 1167844:                             r8 = _closure0_slot1;
 1167845:                             r9 = r1;
 1167846:                             r5 = copyDataProperties(r10, r9);
 1167847:                             r3 = _closure1_slot0;
 1167848:                             r1[3] = r4;
 1167849:                             r0 = undefined;
 1167850:                             r1 = r2.bind(r0)(r1);
 1167851:                             return r0;
 1167852:                         }
 1167853:                     };
 1167854: case 3604:
 1167855:                     r44 = 'Manual';
 1167856:                     r5 = r40 === r44;
 1167857:                     r32[6] = r43;
 1167858:                     r32[7] = r24;
 1167859:                     r32 = r41.bind(r2)(r42, r32);
 1167860:                     r32 = r38.bind(r2)(r5, r32);
 1167861:                     r11[4] = r32;
 1167862:                     r32 = r15.renderIf;
 1167863:                     r38 = 'Bring Your Own Bucket';
 1167864:                     r5 = r40 === r38;
 1167865:                     r6 = r5;
 1167866:                     if(!r5) { _fun18629_ip = 3659; continue _fun18629 }
 1167867: case 3656:
 1167868:                     r6 = !r18;
 1167869: case 3659:
 1167870:                     r50 = /* fn#35254 already emitted */;
 1167871:                     r44 = /* fn#35254 already emitted */;
 1167872:                     r43 = /* fn#35254 already emitted */;
 1167873:                     r37 = r12.jsxs;
 1167874:                     r36 = r12.Fragment;
 1167875:                     r17 = {'children': null};
 1167876:                     r41 = r12.jsx;
 1167877:                     r40 = r39.Text;
 1167878:                     r38 = {'style': null, 'children': 'For specific data storage requirements, provide a S3 compatible bucket. Participants still benefit from one-tap uploads, but data goes directly to the bucket and not through our servers. Only write permission is needed. Some Study management features may not be available.'};
 1167879:                     r51 = r51.bodyText;
 1167880:                     r38[0] = r51;
 1167881:                     r40 = r41.bind(r2)(r40, r38);
 1167882:                     r38 = new Array(6);
 1167883:                     r38[0] = r40;
 1167884:                     r51 = r12.jsx;
 1167885:                     r41 = r15.InfoLink;
 1167886:                     r40 = {'link': 'https://github.com/tszheichoi/awesome-sensor-logger/blob/main/STUDY_DATA_DELIVERY.md#bring-your-own-bucket', 'text': 'Guide to Buckets'};
 1167887:                     r40 = r51.bind(r2)(r41, r40);
 1167888:                     r38[1] = r40;
 1167889:                     r41 = r12.jsx;
 1167890:                     r40 = {'title': 'Bucket URL', 'placeholder': 'https://my-bucket.s3.amazonaws.com', 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1167891:                     r40[2] = r49;
 1167892:                     r40[3] = r50;
 1167893:                     r40[5] = r24;
 1167894:                     r40 = r41.bind(r2)(r42, r40);
 1167895:                     r38[2] = r40;
 1167896:                     r41 = r12.jsx;
 1167897:                     r40 = {'title': 'Access Key ID', 'placeholder': 'Enter your access key', 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1167898:                     r40[2] = r48;
 1167899:                     r40[3] = r44;
 1167900:                     r40[5] = r24;
 1167901:                     r40 = r41.bind(r2)(r42, r40);
 1167902:                     r38[3] = r40;
 1167903:                     r41 = r12.jsx;
 1167904:                     r40 = {'title': 'Secret Access Key', 'placeholder': 'Enter your secret access key', 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1167905:                     r40[2] = r47;
 1167906:                     r40[3] = r43;
 1167907:                     r40[5] = r24;
 1167908:                     r40 = r41.bind(r2)(r42, r40);
 1167909:                     r38[4] = r40;
 1167910:                     r41 = r12.jsx;
 1167911:                     r40 = r39.View;
 1167912:                     r39 = {'style': null, 'children': null};
 1167913:                     r42 = {'marginLeft': 'auto', 'marginTop': 10};
 1167914:                     r39[0] = r42;
 1167915:                     r44 = r12.jsx;
 1167916:                     r43 = _closure0_slot53;
 1167917:                     r42 = {'userId': null, 'bucketUrl': null, 'accessKeyId': null, 'secretAccessKey': null, 'accentColor': null, 'byobTested': null, 'setByobTested': null};
 1167918:                     r50 = r34.getCustomerId;
 1167919:                     r50 = r50.bind(r2)(r33);
 1167920:                     r42[0] = r50;
 1167921:                     r42[1] = r49;
 1167922:                     r42[2] = r48;
 1167923:                     r42[3] = r47;
 1167924:                     r42[4] = r24;
 1167925:                     r42[5] = r46;
 1167926:                     r42[6] = r45;
 1167927:                     r42 = r44.bind(r2)(r43, r42);
 1167928:                     r39[1] = r42;
 1167929:                     r39 = r41.bind(r2)(r40, r39);
 1167930:                     r38[5] = r39;
 1167931:                     r17[0] = r38;
 1167932:                     r17 = r37.bind(r2)(r36, r17);
 1167933:                     r17 = r32.bind(r2)(r6, r17);
 1167934:                     r11[5] = r17;
 1167935:                     r15 = r15.renderIf;
 1167936:                     if(r3) { _fun18629_ip = 4013; continue _fun18629 }
 1167937: case 4010:
 1167938:                     r3 = r5;
 1167939: case 4013:
 1167940:                     r32 = r12.jsx;
 1167941:                     r12 = _closure0_slot12;
 1167942:                     r17 = r12.ToggleSetting;
 1167943:                     r12 = {'title': 'Delete After Upload', 'subtitle': 'Delete local copies of recordings from participants’ devices after successful upload.', 'value': null, 'setValue': null, 'accentColor': null, 'paddingHorizontal': 0, 'paddingTop': 10, 'isInStudy': null, 'additionalTextStyle': null, 'additionalSwitchStyle': null, 'additionalInfoTextStyle': null};
 1167944:                     r12[2] = r35;
 1167945:                     r35 = function(a0) { // Original name: setValue, environment: r23
 1167946:                         _fun28764: for(var _fun28764_ip = 0; ; ) switch(_fun28764_ip) {
 1167947: case 0:
 1167948:                             r1 = _closure1_slot17;
 1167949:                             if(!(typeof r1 !== 'object')) { _fun28764_ip = 23; continue _fun28764 }
 1167950: case 15:
 1167951:                             r7 = 'Trying to call a non-function';
 1167952:                             r2 = throwTypeError(r8);
 1167953: case 23:
 1167954:                             r4 = a0;
 1167955:                             r2 = _closure0_slot2;
 1167956:                             r1 = {};
 1167957:                             r6 = _closure0_slot1;
 1167958:                             r7 = r1;
 1167959:                             r5 = copyDataProperties(r8, r7);
 1167960:                             r3 = _closure1_slot0;
 1167961:                             r1[3] = r4;
 1167962:                             r0 = undefined;
 1167963:                             r1 = r2.bind(r0)(r1);
 1167964:                             return r0;
 1167965:                         }
 1167966:                     };
 1167967:                     r12[3] = r35;
 1167968:                     r12[4] = r24;
 1167969:                     r34 = r34.getActiveStudy;
 1167970:                     r34 = r34.bind(r2)(r33);
 1167971:                     r5 = r34 != r4;
 1167972:                     r12[7] = r5;
 1167973:                     r34 = {'paddingLeft': 0};
 1167974:                     r12[8] = r34;
 1167975:                     r34 = {'marginRight': 0};
 1167976:                     r12[9] = r34;
 1167977:                     r34 = {'paddingHorizontal': 0, 'paddingBottom': 10};
 1167978:                     r12[10] = r34;
 1167979:                     r12 = r32.bind(r2)(r17, r12);
 1167980:                     r12 = r15.bind(r2)(r3, r12);
 1167981:                     r11[6] = r12;
 1167982:                     r8[1] = r11;
 1167983:                     r8 = r10.bind(r2)(r9, r8);
 1167984:                     return r8;
 1167985: case 4132:
 1167986:                     r12 = _closure0_slot19;
 1167987:                     r10 = r12.jsxs;
 1167988:                     r11 = _closure0_slot4;
 1167989:                     r9 = r11.View;
 1167990:                     r8 = {'style': null, 'children': null};
 1167991:                     r15 = {'paddingBottom': 15};
 1167992:                     r8[0] = r15;
 1167993:                     r17 = r12.jsx;
 1167994:                     r15 = r11.Text;
 1167995:                     r11 = {'style': null, 'children': "Define how data is collected from each participant's device e.g. sampling frequencies, rules and export formats."};
 1167996:                     r32 = _closure0_slot54;
 1167997:                     r34 = r32.bodyText;
 1167998:                     r32 = new Array(2);
 1167999:                     r32[0] = r34;
 1168000:                     r34 = {'marginHorizontal': null, 'marginBottom': 10};
 1168001:                     r3 = _closure0_slot21;
 1168002:                     r34[0] = r3;
 1168003:                     r32[1] = r34;
 1168004:                     r11[0] = r32;
 1168005:                     r15 = r17.bind(r2)(r15, r11);
 1168006:                     r11 = new Array(4);
 1168007:                     r11[0] = r15;
 1168008:                     r34 = r12.jsx;
 1168009:                     r15 = _closure0_slot10;
 1168010:                     r32 = r15.LinkItem;
 1168011:                     r17 = {'title': 'Configure Sensors & Rules', 'icon': 'cogs', 'onPress': null};
 1168012:                     r35 = function() { // Original name: onPress, environment: r23
 1168013:                         r4 = _closure1_slot0;
 1168014:                         r3 = r4.navigate;
 1168015:                         r2 = {'fromScreen': 'Create Study', 'recordings': null, 'disabledSections': null, 'hintTitle': 'Prescribe Configuration', 'hintMessage': "Configure exactly how data should be collected. If you've access to paid features, your participants temporarily inherit the settings here for free.", 'calloutMessage': 'Free users can store up to 10 recordings locally but may upload unlimited recordings to a Study. If you have a Pro or Ultimate subscription, your participants get unlimited local recordings while in your Study.'};
 1168016:                         r1 = new Array(0);
 1168017:                         r2[1] = r1;
 1168018:                         r1 = ['saveExportAndRestore', 'orderSensors', 'deviceSettings', 'manageStreams'];
 1168019:                         r2[2] = r1;
 1168020:                         r1 = 'All Settings';
 1168021:                         r1 = r3.bind(r4)(r1, r2);
 1168022:                         r0 = undefined;
 1168023:                         return r0;
 1168024:                     };
 1168025:                     r17[2] = r35;
 1168026:                     r17 = r34.bind(r2)(r32, r17);
 1168027:                     r11[1] = r17;
 1168028:                     r32 = r12.jsx;
 1168029:                     r17 = r15.LinkItem;
 1168030:                     r15 = {'title': 'File Format & Naming', 'icon': 'copy', 'onPress': null};
 1168031:                     r34 = function() { // Original name: onPress, environment: r23
 1168032:                         r4 = _closure1_slot0;
 1168033:                         r3 = r4.navigate;
 1168034:                         r2 = {'fromScreen': 'Create Study', 'recordings': null, 'hintTitle': 'Prescribe Configuration', 'hintMessage': "Configure exactly how data should be collected. If you've access to paid features, your participants temporarily inherit the settings here for free."};
 1168035:                         r1 = new Array(0);
 1168036:                         r2[1] = r1;
 1168037:                         r1 = 'Export';
 1168038:                         r1 = r3.bind(r4)(r1, r2);
 1168039:                         r0 = undefined;
 1168040:                         return r0;
 1168041:                     };
 1168042:                     r15[2] = r34;
 1168043:                     r15 = r32.bind(r2)(r17, r15);
 1168044:                     r11[2] = r15;
 1168045:                     r17 = r12.jsx;
 1168046:                     r12 = _closure0_slot12;
 1168047:                     r15 = r12.ToggleSetting;
 1168048:                     r12 = {'title': 'Prompt to Rename', 'subtitle': 'Recordings are automatically named by the Naming settings. If enabled, on recording end, participants are additionally prompted to rename, or to accept the default.', 'value': null, 'setValue': null, 'paddingTop': 5, 'paddingHorizontal': 20, 'accentColor': null, 'isInStudy': null, 'additionalTextStyle': null, 'additionalSwitchStyle': null, 'additionalInfoTextStyle': null};
 1168049:                     r12[2] = r31;
 1168050:                     r31 = function(a0) { // Original name: setValue, environment: r23
 1168051:                         _fun28761: for(var _fun28761_ip = 0; ; ) switch(_fun28761_ip) {
 1168052: case 0:
 1168053:                             r1 = _closure1_slot19;
 1168054:                             if(!(typeof r1 !== 'object')) { _fun28761_ip = 23; continue _fun28761 }
 1168055: case 15:
 1168056:                             r7 = 'Trying to call a non-function';
 1168057:                             r2 = throwTypeError(r8);
 1168058: case 23:
 1168059:                             r4 = a0;
 1168060:                             r2 = _closure0_slot2;
 1168061:                             r1 = {};
 1168062:                             r6 = _closure0_slot1;
 1168063:                             r7 = r1;
 1168064:                             r5 = copyDataProperties(r8, r7);
 1168065:                             r3 = _closure1_slot0;
 1168066:                             r1[3] = r4;
 1168067:                             r0 = undefined;
 1168068:                             r1 = r2.bind(r0)(r1);
 1168069:                             return r0;
 1168070:                         }
 1168071:                     };
 1168072:                     r12[3] = r31;
 1168073:                     r12[6] = r24;
 1168074:                     r31 = _closure0_slot6;
 1168075:                     r31 = r31.getActiveStudy;
 1168076:                     r31 = r31.bind(r2)(r33);
 1168077:                     r3 = r31 != r4;
 1168078:                     r12[7] = r3;
 1168079:                     r31 = {'paddingLeft': 0};
 1168080:                     r12[8] = r31;
 1168081:                     r31 = {'marginRight': 0};
 1168082:                     r12[9] = r31;
 1168083:                     r31 = {'paddingTop': 5, 'paddingBottom': 0};
 1168084:                     r12[10] = r31;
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
 1168102:                     r9 = r11.View;
 1168103:                     r8 = {'style': null, 'children': null};
 1168104:                     r15 = {'paddingBottom': 10, 'marginHorizontal': null};
 1168105:                     r3 = _closure0_slot21;
 1168106:                     r15[1] = r3;
 1168107:                     r8[0] = r15;
 1168108:                     r17 = r12.jsx;
 1168109:                     r15 = r11.Text;
 1168110:                     r11 = {'style': null, 'children': 'Define the size of your Study. Contact us if you require larger Study sizes.'};
 1168111:                     r31 = _closure0_slot54;
 1168112:                     r31 = r31.bodyText;
 1168113:                     r11[0] = r31;
 1168114:                     r15 = r17.bind(r2)(r15, r11);
 1168115:                     r11 = new Array(2);
 1168116:                     r11[0] = r15;
 1168117:                     r17 = r12.jsx;
 1168118:                     r15 = _closure0_slot35;
 1168119:                     r12 = {'options': null, 'selected': null, 'setSelected': null, 'accentColor': null};
 1168120:                     r34 = _closure0_slot28;
 1168121:                     r32 = r34.map;
 1168122:                     r31 = function(a0) {
 1168123:                         r0 = a0;
 1168124:                         r0 = r0.label;
 1168125:                         return r0;
 1168126:                     };
 1168127:                     r31 = r32.bind(r34)(r31);
 1168128:                     r12[0] = r31;
 1168129:                     r12[1] = r20;
 1168130:                     r20 = function(a0) { // Original name: setSelected, environment: r23
 1168131:                         _fun28758: for(var _fun28758_ip = 0; ; ) switch(_fun28758_ip) {
 1168132: case 0:
 1168133:                             r7 = a0;
 1168134:                             var _closure2_slot0 = r7;
 1168135:                             r5 = _closure0_slot28;
 1168136:                             r4 = r5.find;
 1168137:                             r1 = function(a0) { // Environment: r6
 1168138:                                 r1 = a0;
 1168139:                                 r2 = r1.label;
 1168140:                                 r1 = _closure2_slot0;
 1168141:                                 r0 = r2 === r1;
 1168142:                                 return r0;
 1168143:                             };
 1168144:                             r1 = r4.bind(r5)(r1);
 1168145:                             r5 = _closure1_slot28;
 1168146:                             r4 = r1.tier;
 1168147:                             if(!(!(r5 < r4))) { _fun28758_ip = 111; continue _fun28758 }
 1168148: case 49:
 1168149:                             r3 = _closure1_slot10;
 1168150:                             if(!(typeof r3 !== 'object')) { _fun28758_ip = 69; continue _fun28758 }
 1168151: case 61:
 1168152:                             r11 = 'Trying to call a non-function';
 1168153:                             r4 = throwTypeError(r12);
 1168154: case 69:
 1168155:                             r4 = _closure0_slot2;
 1168156:                             r3 = {};
 1168157:                             r10 = _closure0_slot1;
 1168158:                             r11 = r3;
 1168159:                             r8 = copyDataProperties(r12, r11);
 1168160:                             r5 = _closure1_slot0;
 1168161:                             r3[5] = r7;
 1168162:                             r0 = undefined;
 1168163:                             r3 = r4.bind(r0)(r3);
 1168164:                             return r0;
 1168165: case 111:
 1168166:                             r2 = _closure0_slot4;
 1168167:                             r5 = r2.Alert;
 1168168:                             r4 = r5.alert;
 1168169:                             r7 = r1.tier;
 1168170:                             r1 = global;
 1168171:                             r1 = r1.HermesInternal;
 1168172:                             r3 = r1.concat;
 1168173:                             r2 = ' or higher to select this Study size.';
 1168174:                             r1 = 'You need a subscription to ';
 1168175:                             r3 = r3.bind(r1)(r7, r2);
 1168176:                             r2 = new Array(2);
 1168177:                             r1 = {'text': 'Cancel', 'style': 'cancel'};
 1168178:                             r2[0] = r1;
 1168179:                             r1 = {'text': 'Upgrade', 'onPress': null};
 1168180:                             r6 = function() { // Original name: onPress, environment: r6
 1168181:                                 r4 = _closure1_slot0;
 1168182:                                 r3 = r4.navigate;
 1168183:                                 r2 = {'logReason': null};
 1168184:                                 r6 = _closure2_slot0;
 1168185:                                 r1 = global;
 1168186:                                 r1 = r1.HermesInternal;
 1168187:                                 r5 = r1.concat;
 1168188:                                 r1 = 'Study size: ';
 1168189:                                 r1 = r5.bind(r1)(r6);
 1168190:                                 r2[0] = r1;
 1168191:                                 r1 = 'Subscribe';
 1168192:                                 r1 = r3.bind(r4)(r1, r2);
 1168193:                                 r0 = undefined;
 1168194:                                 return r0;
 1168195:                             };
 1168196:                             r1[1] = r6;
 1168197:                             r2[1] = r1;
 1168198:                             r1 = 'Subscription Required';
 1168199:                             r1 = r4.bind(r5)(r1, r3, r2);
 1168200:                             r0 = undefined;
 1168201:                             return r0;
 1168202:                         }
 1168203:                     };
 1168204:                     r12[2] = r20;
 1168205:                     r12[3] = r24;
 1168206:                     r12 = r17.bind(r2)(r15, r12);
 1168207:                     r11[1] = r12;
 1168208:                     r8[1] = r11;
 1168209:                     r8 = r10.bind(r2)(r9, r8);
 1168210:                     return r8;
 1168211: case 4647:
 1168212:                     r32 = _closure0_slot6;
 1168213:                     r9 = r32.getData;
 1168214:                     r8 = r33.sensors;
 1168215:                     r3 = true;
 1168216:                     r10 = r9.bind(r2)(r8, r3);
 1168217:                     r9 = r10.map;
 1168218:                     r8 = function(a0) {
 1168219:                         r0 = a0;
 1168220:                         r0 = r0.data;
 1168221:                         return r0;
 1168222:                     };
 1168223:                     r9 = r9.bind(r10)(r8);
 1168224:                     r8 = r9.flat;
 1168225:                     r10 = r8.bind(r9)();
 1168226:                     r9 = r10.map;
 1168227:                     r8 = function(a0) {
 1168228:                         r0 = a0;
 1168229:                         r0 = r0.title;
 1168230:                         return r0;
 1168231:                     };
 1168232:                     r8 = r9.bind(r10)(r8);
 1168233:                     _closure1_slot27 = r8;
 1168234:                     r8 = r32.getDATA;
 1168235:                     r10 = r8.bind(r2)();
 1168236:                     r9 = r10.map;
 1168237:                     r8 = function(a0) {
 1168238:                         r0 = a0;
 1168239:                         r0 = r0.data;
 1168240:                         return r0;
 1168241:                     };
 1168242:                     r10 = r9.bind(r10)(r8);
 1168243:                     r9 = r10.concat;
 1168244:                     r8 = _closure0_slot13;
 1168245:                     r8 = r8.bluetoothSensor;
 1168246:                     r8 = r8.bind(r2)();
 1168247:                     r9 = r9.bind(r10)(r8);
 1168248:                     r8 = r9.flat;
 1168249:                     r34 = r8.bind(r9)();
 1168250:                     r8 = global;
 1168251:                     r10 = r8.Object;
 1168252:                     r9 = r10.keys;
 1168253:                     r8 = r33.sensorState;
 1168254:                     r10 = r9.bind(r10)(r8);
 1168255:                     r9 = r10.filter;
 1168256:                     r8 = function(a0) { // Environment: r23
 1168257:                         _fun28753: for(var _fun28753_ip = 0; ; ) switch(_fun28753_ip) {
 1168258: case 0:
 1168259:                             r2 = _closure1_slot4;
 1168260:                             r3 = r2.sensorState;
 1168261:                             r2 = a0;
 1168262:                             r3 = r3[r2];
 1168263:                             r0 = null;
 1168264:                             r1 = r3 == r0;
 1168265:                             r2 = undefined;
 1168266:                             if(r1) { _fun28753_ip = 36; continue _fun28753 }
 1168267: case 31:
 1168268:                             r2 = r3.enabled;
 1168269: case 36:
 1168270:                             if(!(r2 == r0)) { _fun28753_ip = 42; continue _fun28753 }
 1168271: case 40:
 1168272:                             r2 = false;
 1168273: case 42:
 1168274:                             return r2;
 1168275:                         }
 1168276:                     };
 1168277:                     r10 = r9.bind(r10)(r8);
 1168278:                     r9 = r10.some;
 1168279:                     r8 = function(a0) {
 1168280:                         r2 = ['Accelerometer', 'Gravity', 'Gyroscope', 'Orientation'];
 1168281:                         r1 = r2.includes;
 1168282:                         r0 = a0;
 1168283:                         r0 = r1.bind(r2)(r0);
 1168284:                         return r0;
 1168285:                     };
 1168286:                     r17 = r9.bind(r10)(r8);
 1168287:                     r15 = _closure0_slot19;
 1168288:                     r10 = r15.jsxs;
 1168289:                     r12 = _closure0_slot4;
 1168290:                     r9 = r12.View;
 1168291:                     r8 = {'style': null, 'children': null};
 1168292:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
 1168293:                     r3 = _closure0_slot21;
 1168294:                     r11[1] = r3;
 1168295:                     r8[0] = r11;
 1168296:                     r31 = r15.jsx;
 1168297:                     r20 = r12.Text;
 1168298:                     r11 = {'style': null, 'children': "Define the enabled sensors for this Study. If the participant's device does not support all, it will be a subset of what is being specified here."};
 1168299:                     r36 = {};
 1168300:                     r35 = _closure0_slot54;
 1168301:                     r67 = r35.bodyText;
 1168302:                     r68 = r36;
 1168303:                     r37 = copyDataProperties(r69, r68);
 1168304:                     r0 = 10;
 1168305:                     r36['marginBottom'] = r0;
 1168306:                     r11[0] = r36;
 1168307:                     r20 = r31.bind(r2)(r20, r11);
 1168308:                     r11 = new Array(4);
 1168309:                     r11[0] = r20;
 1168310:                     r31 = r34.map;
 1168311:                     r20 = function(a0) { // Environment: r23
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
 1168343:                                 r9 = r10.bind(r0)(r5, r9);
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
 1168360: case 70:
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
 1168388:                                 };
 1168389:                                 r17 = undefined;
 1168390:                                 r16 = r5;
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
 1168407:                                         r2 = _closure3_slot0;
 1168408:                                         r0 = undefined;
 1168409:                                         r1 = a0;
 1168410:                                         r1 = r4.bind(r0)(r1, r3, r2);
 1168411:                                         return r1;
 1168412:                                     };
 1168413:                                     r1 = r2.bind(r0)(r1);
 1168414:                                     return r1;
 1168415:                                 };
 1168416:                                 r17 = undefined;
 1168417:                                 r16 = r5;
 1168418:                                 r15 = r3;
 1168419:                                 r1 = r18[r4](r17, r16, r15, r14, r13);
 1168420:                                 return r0;
 1168421:                             }
 1168422:                         };
 1168423:                         r2[3] = r6;
 1168424:                         r5 = _closure1_slot3;
 1168425:                         r2[4] = r5;
 1168426:                         r1 = r1.title;
 1168427:                         r1 = r4.bind(r0)(r3, r2, r1);
 1168428:                         return r1;
 1168429:                     };
 1168430:                     r20 = r31.bind(r34)(r20);
 1168431:                     r11[1] = r20;
 1168432:                     r31 = r15.jsx;
 1168433:                     r20 = r12.Text;
 1168434:                     r12 = {'style': null, 'children': "*Unavailable on your phone, but could be available on your participants' devices."};
 1168435:                     r34 = {};
 1168436:                     r67 = r35.bodyText;
 1168437:                     r68 = r34;
 1168438:                     r35 = copyDataProperties(r69, r68);
 1168439:                     r34['marginVertical'] = r0;
 1168440:                     r0 = 12;
 1168441:                     r34['fontSize'] = r0;
 1168442:                     r12[0] = r34;
 1168443:                     r12 = r31.bind(r2)(r20, r12);
 1168444:                     r11[2] = r12;
 1168445:                     r12 = null;
 1168446:                     if(!r17) { _fun18629_ip = 5225; continue _fun18629 }
 1168447: case 5031:
 1168448:                     r20 = r15.jsxs;
 1168449:                     r17 = r15.Fragment;
 1168450:                     r35 = r15.jsx;
 1168451:                     r31 = _closure0_slot12;
 1168452:                     r34 = r31.ToggleSetting;
 1168453:                     r31 = {'title': 'Standardise Units & Frames', 'subtitle': 'Ensures units and coordinate frames consistency for sensors across platforms.', 'value': null, 'setValue': null, 'accentColor': null, 'paddingHorizontal': 0, 'isInStudy': null, 'additionalTextStyle': null, 'additionalSwitchStyle': null, 'additionalInfoTextStyle': null};
 1168454:                     r36 = r32.getStandardise;
 1168455:                     r36 = r36.bind(r2)(r33);
 1168456:                     r31[2] = r36;
 1168457:                     r36 = function(a0) { // Original name: setValue, environment: r23
 1168458:                         r6 = a0;
 1168459:                         var _closure2_slot0 = r6;
 1168460:                         r3 = _closure0_slot6;
 1168461:                         r5 = r3.checkFusionRequirements;
 1168462:                         r10 = _closure1_slot4;
 1168463:                         r9 = _closure1_slot5;
 1168464:                         r2 = {'standardise': null};
 1168465:                         r2[0] = r6;
 1168466:                         r0 = undefined;
 1168467:                         r7 = function() { // Environment: r1
 1168468:                             r1 = _closure0_slot6;
 1168469:                             r3 = r1.setStandardise;
 1168470:                             r2 = _closure1_slot5;
 1168471:                             r1 = _closure2_slot0;
 1168472:                             r0 = undefined;
 1168473:                             r1 = r3.bind(r0)(r2, r1);
 1168474:                             return r1;
 1168475:                         };
 1168476:                         r11 = undefined;
 1168477:                         r8 = r2;
 1168478:                         r1 = r12[r5](r11, r10, r9, r8, r7);
 1168479:                         return r0;
 1168480:                     };
 1168481:                     r31[3] = r36;
 1168482:                     r31[4] = r24;
 1168483:                     r36 = r32.getActiveStudy;
 1168484:                     r36 = r36.bind(r2)(r33);
 1168485:                     r3 = r36 != r4;
 1168486:                     r31[6] = r3;
 1168487:                     r36 = {'paddingLeft': 0};
 1168488:                     r31[7] = r36;
 1168489:                     r36 = {'marginRight': 0};
 1168490:                     r31[8] = r36;
 1168491:                     r36 = {'paddingHorizontal': 0, 'paddingBottom': 0};
 1168492:                     r31[9] = r36;
 1168493:                     r34 = r35.bind(r2)(r34, r31);
 1168494:                     r31 = new Array(2);
 1168495:                     r31[0] = r34;
 1168496:                     r32 = r32.getStandardise;
 1168497:                     r33 = r32.bind(r2)(r33);
 1168498:                     r32 = null;
 1168499:                     if(r33) { _fun18629_ip = 5205; continue _fun18629 }
 1168500: case 5174:
 1168501:                     r34 = r15.jsx;
 1168502:                     r15 = _closure0_slot10;
 1168503:                     r33 = r15.CalloutBox;
 1168504:                     r15 = {'link': 'https://github.com/tszheichoi/awesome-sensor-logger/blob/main/CROSSPLATFORM.md', 'icon': 'warning', 'text': 'Are you sure? Some sensors may report differently across platforms. Tap to learn.'};
 1168505:                     r32 = r34.bind(r2)(r33, r15);
 1168506: case 5205:
 1168507:                     r15 = {'children': null};
 1168508:                     r31[1] = r32;
 1168509:                     r15[0] = r31;
 1168510:                     r12 = r20.bind(r2)(r17, r15);
 1168511: case 5225:
 1168512:                     r11[3] = r12;
 1168513:                     r8[1] = r11;
 1168514:                     r8 = r10.bind(r2)(r9, r8);
 1168515:                     return r8;
 1168516: case 5241:
 1168517:                     r20 = _closure0_slot19;
 1168518:                     r10 = r20.jsxs;
 1168519:                     r17 = _closure0_slot4;
 1168520:                     r9 = r17.View;
 1168521:                     r8 = {'style': null, 'children': null};
 1168522:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
 1168523:                     r3 = _closure0_slot21;
 1168524:                     r11[1] = r3;
 1168525:                     r8[0] = r11;
 1168526:                     r12 = r20.jsx;
 1168527:                     r15 = _closure0_slot34;
 1168528:                     r31 = undefined;
 1168529:                     if(r18) { _fun18629_ip = 5306; continue _fun18629 }
 1168530: case 5301:
 1168531:                     r31 = function() { // Environment: r23
 1168532:                         _fun28745: for(var _fun28745_ip = 0; ; ) switch(_fun28745_ip) {
 1168533: case 0:
 1168534:                             r1 = _closure1_slot7;
 1168535:                             r2 = _closure0_slot7;
 1168536:                             r3 = r2.StudyNames;
 1168537:                             r6 = global;
 1168538:                             r5 = r6.Math;
 1168539:                             r4 = r5.floor;
 1168540:                             r7 = r6.Math;
 1168541:                             r6 = r7.random;
 1168542:                             r6 = r6.bind(r7)();
 1168543:                             r2 = r2.StudyNames;
 1168544:                             r2 = r2.length;
 1168545:                             r2 = r6 * r2;
 1168546:                             r2 = r4.bind(r5)(r2);
 1168547:                             r4 = r3[r2];
 1168548:                             if(!(typeof r1 !== 'object')) { _fun28745_ip = 89; continue _fun28745 }
 1168549: case 81:
 1168550:                             r9 = 'Trying to call a non-function';
 1168551:                             r2 = throwTypeError(r10);
 1168552: case 89:
 1168553:                             r2 = _closure0_slot2;
 1168554:                             r1 = {};
 1168555:                             r8 = _closure0_slot1;
 1168556:                             r9 = r1;
 1168557:                             r5 = copyDataProperties(r10, r9);
 1168558:                             r3 = _closure1_slot0;
 1168559:                             r1[3] = r4;
 1168560:                             r0 = undefined;
 1168561:                             r1 = r2.bind(r0)(r1);
 1168562:                             return r0;
 1168563:                         }
 1168564:                     };
 1168565: case 5306:
 1168566:                     r11 = {'title': 'Study Name', 'placeholder': 'My Beautiful Study', 'description': 'Give your Study a descriptive title.', 'generatingFunc': null, 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1168567:                     r11[3] = r31;
 1168568:                     r11[4] = r30;
 1168569:                     r11[5] = r13;
 1168570:                     r11[7] = r24;
 1168571:                     r12 = r12.bind(r2)(r15, r11);
 1168572:                     r11 = new Array(6);
 1168573:                     r11[0] = r12;
 1168574:                     r13 = r20.jsx;
 1168575:                     r12 = {'title': 'Investigator Name', 'placeholder': 'Lord Kelvin', 'description': 'Name the principle investigator.', 'value': null, 'onChangeText': null, 'generatingFunc': null, 'accentColor': null};
 1168576:                     r12[3] = r29;
 1168577:                     r12[4] = r28;
 1168578:                     r28 = undefined;
 1168579:                     if(r18) { _fun18629_ip = 5379; continue _fun18629 }
 1168580: case 5374:
 1168581:                     r28 = function() { // Environment: r23
 1168582:                         _fun28746: for(var _fun28746_ip = 0; ; ) switch(_fun28746_ip) {
 1168583: case 0:
 1168584:                             r1 = _closure1_slot12;
 1168585:                             r2 = _closure0_slot8;
 1168586:                             r3 = r2.InvestigatorNames;
 1168587:                             r6 = global;
 1168588:                             r5 = r6.Math;
 1168589:                             r4 = r5.floor;
 1168590:                             r7 = r6.Math;
 1168591:                             r6 = r7.random;
 1168592:                             r6 = r6.bind(r7)();
 1168593:                             r2 = r2.InvestigatorNames;
 1168594:                             r2 = r2.length;
 1168595:                             r2 = r6 * r2;
 1168596:                             r2 = r4.bind(r5)(r2);
 1168597:                             r4 = r3[r2];
 1168598:                             if(!(typeof r1 !== 'object')) { _fun28746_ip = 89; continue _fun28746 }
 1168599: case 81:
 1168600:                             r9 = 'Trying to call a non-function';
 1168601:                             r2 = throwTypeError(r10);
 1168602: case 89:
 1168603:                             r2 = _closure0_slot2;
 1168604:                             r1 = {};
 1168605:                             r8 = _closure0_slot1;
 1168606:                             r9 = r1;
 1168607:                             r5 = copyDataProperties(r10, r9);
 1168608:                             r3 = _closure1_slot0;
 1168609:                             r1[3] = r4;
 1168610:                             r0 = undefined;
 1168611:                             r1 = r2.bind(r0)(r1);
 1168612:                             return r0;
 1168613:                         }
 1168614:                     };
 1168615: case 5379:
 1168616:                     r26 = /* fn#35254 already emitted */;
 1168617:                     r12[5] = r28;
 1168618:                     r12[6] = r24;
 1168619:                     r12 = r13.bind(r2)(r15, r12);
 1168620:                     r11[1] = r12;
 1168621:                     r13 = r20.jsx;
 1168622:                     r12 = {'title': 'Contact Email', 'placeholder': 'myStudy@myStudy.com', 'description': 'Where participants can contact you.', 'value': null, 'onChangeText': null, 'isEmail': true, 'generatingFunc': undefined, 'accentColor': null};
 1168623:                     r12[3] = r27;
 1168624:                     r12[4] = r26;
 1168625:                     r12[7] = r24;
 1168626:                     r12 = r13.bind(r2)(r15, r12);
 1168627:                     r11[2] = r12;
 1168628:                     r13 = r20.jsx;
 1168629:                     r12 = {'title': 'Study Description', 'placeholder': 'This Study is about...', 'description': 'Describe your Study and its purpose.', 'value': null, 'onChangeText': null, 'multiline': true, 'generatingFunc': null, 'accentColor': null};
 1168630:                     r12[3] = r22;
 1168631:                     r12[4] = r21;
 1168632:                     r21 = undefined;
 1168633:                     if(r18) { _fun18629_ip = 5472; continue _fun18629 }
 1168634: case 5467:
 1168635:                     r21 = function() { // Environment: r23
 1168636:                         _fun28747: for(var _fun28747_ip = 0; ; ) switch(_fun28747_ip) {
 1168637: case 0:
 1168638:                             r1 = _closure1_slot8;
 1168639:                             r2 = _closure0_slot8;
 1168640:                             r3 = r2.StudyDescriptions;
 1168641:                             r6 = global;
 1168642:                             r5 = r6.Math;
 1168643:                             r4 = r5.floor;
 1168644:                             r7 = r6.Math;
 1168645:                             r6 = r7.random;
 1168646:                             r6 = r6.bind(r7)();
 1168647:                             r2 = r2.StudyDescriptions;
 1168648:                             r2 = r2.length;
 1168649:                             r2 = r6 * r2;
 1168650:                             r2 = r4.bind(r5)(r2);
 1168651:                             r4 = r3[r2];
 1168652:                             if(!(typeof r1 !== 'object')) { _fun28747_ip = 89; continue _fun28747 }
 1168653: case 81:
 1168654:                             r9 = 'Trying to call a non-function';
 1168655:                             r2 = throwTypeError(r10);
 1168656: case 89:
 1168657:                             r2 = _closure0_slot2;
 1168658:                             r1 = {};
 1168659:                             r8 = _closure0_slot1;
 1168660:                             r9 = r1;
 1168661:                             r5 = copyDataProperties(r10, r9);
 1168662:                             r3 = _closure1_slot0;
 1168663:                             r1[3] = r4;
 1168664:                             r0 = undefined;
 1168665:                             r1 = r2.bind(r0)(r1);
 1168666:                             return r0;
 1168667:                         }
 1168668:                     };
 1168669: case 5472:
 1168670:                     r12[6] = r21;
 1168671:                     r12[7] = r24;
 1168672:                     r12 = r13.bind(r2)(r15, r12);
 1168673:                     r11[3] = r12;
 1168674:                     r13 = r20.jsx;
 1168675:                     r12 = {'title': 'Privacy Statement', 'placeholder': 'We will not share your data with...', 'description': "How will you handle participant's data?", 'value': null, 'onChangeText': null, 'multiline': true, 'generatingFunc': null, 'accentColor': null};
 1168676:                     r12[3] = r19;
 1168677:                     r12[4] = r16;
 1168678:                     r16 = undefined;
 1168679:                     if(r18) { _fun18629_ip = 5523; continue _fun18629 }
 1168680: case 5518:
 1168681:                     r16 = function() { // Environment: r23
 1168682:                         _fun28748: for(var _fun28748_ip = 0; ; ) switch(_fun28748_ip) {
 1168683: case 0:
 1168684:                             r1 = _closure1_slot9;
 1168685:                             r2 = _closure0_slot8;
 1168686:                             r3 = r2.PrivacyStatements;
 1168687:                             r6 = global;
 1168688:                             r5 = r6.Math;
 1168689:                             r4 = r5.floor;
 1168690:                             r7 = r6.Math;
 1168691:                             r6 = r7.random;
 1168692:                             r6 = r6.bind(r7)();
 1168693:                             r2 = r2.PrivacyStatements;
 1168694:                             r2 = r2.length;
 1168695:                             r2 = r6 * r2;
 1168696:                             r2 = r4.bind(r5)(r2);
 1168697:                             r4 = r3[r2];
 1168698:                             if(!(typeof r1 !== 'object')) { _fun28748_ip = 89; continue _fun28748 }
 1168699: case 81:
 1168700:                             r9 = 'Trying to call a non-function';
 1168701:                             r2 = throwTypeError(r10);
 1168702: case 89:
 1168703:                             r2 = _closure0_slot2;
 1168704:                             r1 = {};
 1168705:                             r8 = _closure0_slot1;
 1168706:                             r9 = r1;
 1168707:                             r5 = copyDataProperties(r10, r9);
 1168708:                             r3 = _closure1_slot0;
 1168709:                             r1[3] = r4;
 1168710:                             r0 = undefined;
 1168711:                             r1 = r2.bind(r0)(r1);
 1168712:                             return r0;
 1168713:                         }
 1168714:                     };
 1168715: case 5523:
 1168716:                     r12[6] = r16;
 1168717:                     r12[7] = r24;
 1168718:                     r12 = r13.bind(r2)(r15, r12);
 1168719:                     r11[4] = r12;
 1168720:                     r15 = r20.jsxs;
 1168721:                     r13 = r17.View;
 1168722:                     r12 = {'style': null, 'children': null};
 1168723:                     r16 = {'paddingVertical': 8};
 1168724:                     r12[0] = r16;
 1168725:                     r19 = r20.jsx;
 1168726:                     r18 = r17.Text;
 1168727:                     r16 = {'style': null, 'children': 'Additional Info'};
 1168728:                     r21 = {};
 1168729:                     r26 = _closure0_slot54;
 1168730:                     r67 = r26.subtitle;
 1168731:                     r68 = r21;
 1168732:                     r22 = copyDataProperties(r69, r68);
 1168733:                     r0 = 2;
 1168734:                     r21['paddingBottom'] = r0;
 1168735:                     r21['color'] = r24;
 1168736:                     r16[0] = r21;
 1168737:                     r18 = r19.bind(r2)(r18, r16);
 1168738:                     r16 = new Array(3);
 1168739:                     r16[0] = r18;
 1168740:                     r21 = r20.jsxs;
 1168741:                     r19 = r17.Text;
 1168742:                     r18 = {'style': null, 'children': null};
 1168743:                     r22 = {};
 1168744:                     r67 = r26.bodyText;
 1168745:                     r68 = r22;
 1168746:                     r26 = copyDataProperties(r69, r68);
 1168747:                     r26 = _closure0_slot5;
 1168748:                     r26 = r26.default;
 1168749:                     r26 = r26.grey3;
 1168750:                     r22['color'] = r26;
 1168751:                     r0 = 4;
 1168752:                     r22['marginTop'] = r0;
 1168753:                     r18[0] = r22;
 1168754:                     r22 = r25;
 1168755:                     if(!(r22 == r4)) { _fun18629_ip = 5713; continue _fun18629 }
 1168756: case 5709:
 1168757:                     r22 = '';
 1168758: case 5713:
 1168759:                     r26 = r22.length;
 1168760:                     r22 = ['Provide additional information, background & instructions for participants. ('];
 1168761:                     r22[1] = r26;
 1168762:                     r26 = '/5000 characters)';
 1168763:                     r22[2] = r26;
 1168764:                     r18[1] = r22;
 1168765:                     r18 = r21.bind(r2)(r19, r18);
 1168766:                     r16[1] = r18;
 1168767:                     r19 = r20.jsx;
 1168768:                     r18 = r17.View;
 1168769:                     r17 = {'style': null, 'children': null};
 1168770:                     r21 = {'marginLeft': 'auto', 'marginTop': 10};
 1168771:                     r17[0] = r21;
 1168772:                     r22 = r20.jsx;
 1168773:                     r20 = _closure0_slot10;
 1168774:                     r21 = r20.PillButton;
 1168775:                     r26 = 'plus';
 1168776:                     if(!r25) { _fun18629_ip = 5810; continue _fun18629 }
 1168777: case 5806:
 1168778:                     r26 = 'pencil-alt';
 1168779: case 5810:
 1168780:                     r20 = {'icon': null, 'backgroundColor': null, 'text': null, 'onPress': null};
 1168781:                     r20[0] = r26;
 1168782:                     r20[1] = r24;
 1168783:                     r24 = 'Add Info';
 1168784:                     if(!r25) { _fun18629_ip = 5835; continue _fun18629 }
 1168785: case 5831:
 1168786:                     r24 = 'Edit Info';
 1168787: case 5835:
 1168788:                     r20[2] = r24;
 1168789:                     r23 = function() { // Original name: onPress, environment: r23
 1168790:                         r3 = _closure1_slot0;
 1168791:                         r2 = r3.navigate;
 1168792:                         r1 = {'initialInfo': null, 'accentColor': null, 'onSave': null};
 1168793:                         r4 = _closure1_slot22;
 1168794:                         r1[0] = r4;
 1168795:                         r4 = _closure1_slot3;
 1168796:                         r1[1] = r4;
 1168797:                         r0 = function(a0) { // Original name: onSave, environment: r0
 1168798:                             _fun35255: for(var _fun35255_ip = 0; ; ) switch(_fun35255_ip) {
 1168799: case 0:
 1168800:                                 r1 = _closure1_slot20;
 1168801:                                 if(!(typeof r1 !== 'object')) { _fun35255_ip = 23; continue _fun35255 }
 1168802: case 15:
 1168803:                                 r7 = 'Trying to call a non-function';
 1168804:                                 r2 = throwTypeError(r8);
 1168805: case 23:
 1168806:                                 r4 = a0;
 1168807:                                 r2 = _closure0_slot2;
 1168808:                                 r1 = {};
 1168809:                                 r6 = _closure0_slot1;
 1168810:                                 r7 = r1;
 1168811:                                 r5 = copyDataProperties(r8, r7);
 1168812:                                 r3 = _closure1_slot0;
 1168813:                                 r1[3] = r4;
 1168814:                                 r0 = undefined;
 1168815:                                 r1 = r2.bind(r0)(r1);
 1168816:                                 return r1;
 1168817:                             }
 1168818:                         };
 1168819:                         r1[2] = r0;
 1168820:                         r0 = 'Info Editor';
 1168821:                         r0 = r2.bind(r3)(r0, r1);
 1168822:                         return r0;
 1168823:                     };
 1168824:                     r20[3] = r23;
 1168825:                     r20 = r22.bind(r2)(r21, r20);
 1168826:                     r17[1] = r20;
 1168827:                     r17 = r19.bind(r2)(r18, r17);
 1168828:                     r16[2] = r17;
 1168829:                     r12[1] = r16;
 1168830:                     r12 = r15.bind(r2)(r13, r12);
 1168831:                     r11[5] = r12;
 1168832:                     r8[1] = r11;
 1168833:                     r8 = r10.bind(r2)(r9, r8);
 1168834:                     return r8;
 1168835: case 5894:
 1168836:                     r12 = _closure0_slot19;
 1168837:                     r10 = r12.jsx;
 1168838:                     r11 = _closure0_slot4;
 1168839:                     r9 = r11.View;
 1168840:                     r8 = {'style': null, 'children': null};
 1168841:                     r13 = {'paddingBottom': 15, 'marginHorizontal': null};
 1168842:                     r4 = _closure0_slot21;
 1168843:                     r13[1] = r4;
 1168844:                     r8[0] = r13;
 1168845:                     r13 = r12.jsx;
 1168846:                     r12 = r11.Text;
 1168847:                     r11 = {'style': null, 'children': 'Collect data from other Sensor Logger users, ensuring data consistency and privacy compliance.'};
 1168848:                     r14 = _closure0_slot54;
 1168849:                     r14 = r14.bodyText;
 1168850:                     r11[0] = r14;
 1168851:                     r11 = r13.bind(r2)(r12, r11);
 1168852:                     r8[1] = r11;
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
 1168870:                 r13 = a0;
 1168871:                 r14 = undefined;
 1168872:                 r2 = r15[r7](r14, r13, r12, r11, r10, r9, r8);
 1168873:                 return r0;
 1168874:             };
 1168875:             var _closure0_slot44 = r7;
 1168876:             r7 = function(a0, a1, a2) { // Original name: validateQuestionnaire, environment: r3
 1168877:                 _fun18631: for(var _fun18631_ip = 0; ; ) switch(_fun18631_ip) {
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
 1168895:                     if(!(r7 !== r6)) { _fun18631_ip = 72; continue _fun18631 }
 1168896: case 64:
 1168897:                     r6 = 'pro';
 1168898:                     if(!(r7 === r6)) { _fun18631_ip = 84; continue _fun18631 }
 1168899: case 72:
 1168900:                     r7 = r5.length;
 1168901:                     r6 = 3;
 1168902:                     if(!(!(r7 > r6))) { _fun18631_ip = 192; continue _fun18631 }
 1168903: case 84:
 1168904:                     r7 = r5.length;
 1168905:                     r6 = 100;
 1168906:                     if(!(!(r7 > r6))) { _fun18631_ip = 160; continue _fun18631 }
 1168907: case 96:
 1168908:                     r7 = function(a0) { // Original name: _loop, environment: r3
 1168909:                         _fun28777: for(var _fun28777_ip = 0; ; ) switch(_fun28777_ip) {
 1168910: case 0:
 1168911:                             r0 = a0;
 1168912:                             var _closure2_slot0 = r0;
 1168913:                             r3 = _closure1_slot0;
 1168914:                             r2 = r3.filter;
 1168915:                             r1 = function(a0) { // Environment: r1
 1168916:                                 _fun35263: for(var _fun35263_ip = 0; ; ) switch(_fun35263_ip) {
 1168917: case 0:
 1168918:                                     r3 = a0;
 1168919:                                     r5 = r3.title;
 1168920:                                     r2 = _closure2_slot0;
 1168921:                                     r4 = r2.title;
 1168922:                                     r0 = r5 === r4;
 1168923:                                     if(!r0) { _fun35263_ip = 31; continue _fun35263 }
 1168924: case 27:
 1168925:                                     r0 = r3 !== r2;
 1168926: case 31:
 1168927:                                     return r0;
 1168928:                                 }
 1168929:                             };
 1168930:                             r1 = r2.bind(r3)(r1);
 1168931:                             r2 = r1.length;
 1168932:                             r1 = 0;
 1168933:                             if(!(!(r2 > r1))) { _fun28777_ip = 512; continue _fun28777 }
 1168934: case 49:
 1168935:                             r1 = r0.title;
 1168936:                             r3 = '';
 1168937:                             if(!(r1 !== r3)) { _fun28777_ip = 473; continue _fun28777 }
 1168938: case 65:
 1168939:                             r1 = r0.description;
 1168940:                             if(!(r1 !== r3)) { _fun28777_ip = 434; continue _fun28777 }
 1168941: case 77:
 1168942:                             r1 = r0.description;
 1168943:                             r2 = r1.length;
 1168944:                             r1 = 1000;
 1168945:                             if(!(!(r2 > r1))) { _fun28777_ip = 395; continue _fun28777 }
 1168946: case 100:
 1168947:                             r1 = r0.title;
 1168948:                             r2 = r1.length;
 1168949:                             r1 = 100;
 1168950:                             if(!(!(r2 > r1))) { _fun28777_ip = 356; continue _fun28777 }
 1168951: case 120:
 1168952:                             r2 = r0.type;
 1168953:                             r1 = 'Select';
 1168954:                             if(!(r2 !== r1)) { _fun28777_ip = 149; continue _fun28777 }
 1168955: case 133:
 1168956:                             r2 = r0.type;
 1168957:                             r1 = 'MultiSelect';
 1168958:                             if(!(r2 === r1)) { _fun28777_ip = 274; continue _fun28777 }
 1168959: case 149:
 1168960:                             r1 = r0.selections;
 1168961:                             r2 = r1.length;
 1168962:                             r1 = 2;
 1168963:                             if(!(!(r2 < r1))) { _fun28777_ip = 317; continue _fun28777 }
 1168964: case 170:
 1168965:                             r1 = r0.selections;
 1168966:                             r2 = r1.length;
 1168967:                             r1 = 20;
 1168968:                             if(!(!(r2 > r1))) { _fun28777_ip = 278; continue _fun28777 }
 1168969: case 188:
 1168970:                             r0 = r0.selections;
 1168971:                             r2 = r0;
 1168972:                             r1 = r2[Symbol.iterator];
 1168973:                             r2 = r1().next;
 1168974:                             r0 = undefined;
 1168975: case 202:
 1168976:                             r4 = r2;
 1168977:                             r4 = r4().value;
 1168978:                             r5 = r1;
 1168979:                             if(!(r5 !== r0)) { _fun28777_ip = 274; continue _fun28777 }
 1168980: case 216: // try_start_0
 1168981:                             if(!(r4 !== r3)) { _fun28777_ip = 222; continue _fun28777 }
 1168982: case 220:
 1168983:                             _fun28777_ip = 202; continue _fun28777;
 1168984: case 222:
 1168985:                             r0 = _closure0_slot4;
 1168986:                             r4 = r0.Alert;
 1168987:                             r3 = r4.alert;
 1168988:                             r2 = 'All select options must have a value.';
 1168989:                             r0 = 'Missing Option';
 1168990:                             r0 = r3.bind(r4)(r0, r2);
 1168991: case 253: // try_end0
 1168992:                             r0 = {'v': false};
 1168993:                             r2 = r1;
 1168994:                             r2.return();
 1168995:                             return r0;
 1168996: case 267: // catch_target0
 1168997:                             CatchBlockStart(arg_register=0);
 1168998:                             r1.return();
 1168999:                             throw r0;
 1169000: case 274:
 1169001:                             r0 = undefined;
 1169002:                             return r0;
 1169003: case 278:
 1169004:                             r0 = _closure0_slot4;
 1169005:                             r3 = r0.Alert;
 1169006:                             r2 = r3.alert;
 1169007:                             r1 = 'Select questions must have at most 20 options.';
 1169008:                             r0 = 'Too Many Options';
 1169009:                             r0 = r2.bind(r3)(r0, r1);
 1169010:                             r0 = {'v': false};
 1169011:                             return r0;
~~~

## StudyMetadata.json export/helper reference census

### persistMetadata

Occurrences: 3

#### Source line 1384775 — persistMetadata (source line 1384775)

~~~text
 1384765:             r14 = r15.defineProperty;
 1384766:             r13 = {'enumerable': true, 'get': null};
 1384767:             r12 = function() { // Original name: get, environment: r4
 1384768:                 r0 = _closure0_slot58;
 1384769:                 return r0;
 1384770:             };
 1384771:             r13[1] = r12;
 1384772:             r12 = 'default';
 1384773:             r12 = r14.bind(r15)(r5, r12, r13);
 1384774:             r5['StudyMetadataView'] = r11;
 1384775:             r11 = function(a0, a1) { // Original name: persistMetadata, environment: r4
 1384776:                 _fun21008: for(var _fun21008_ip = 0; ; ) switch(_fun21008_ip) {
 1384777: case 0:
 1384778:                     r7 = a1;
 1384779:                     r1 = null;
 1384780:                     if(!(r7 != r1)) { _fun21008_ip = 109; continue _fun21008 }
 1384781: case 9:
 1384782:                     r2 = r7.length;
 1384783:                     r0 = 0;
 1384784:                     if(!(r2 !== r0)) { _fun21008_ip = 109; continue _fun21008 }
 1384785: case 20:
 1384786:                     r13 = a0;
 1384787:                     r3 = _closure0_slot12;
 1384788:                     r3 = r3.default;
 1384789:                     r6 = r3.fs;
 1384790:                     r5 = r6.writeFile;
 1384791:                     r15 = _closure0_slot40;
 1384792:                     r2 = global;
 1384793:                     r3 = r2.HermesInternal;
 1384794:                     r9 = r3.concat;
~~~

#### Source line 1384810 — persistMetadata (source line 1384775)

~~~text
 1384800:                     r2 = r3.stringify;
 1384801:                     r3 = r2.bind(r3)(r7);
 1384802:                     r2 = 'utf8';
 1384803:                     r2 = r5.bind(r6)(r4, r3, r2);
 1384804:                     return r2;
 1384805: case 109:
 1384806:                     r1 = undefined;
 1384807:                     return r1;
 1384808:                 }
 1384809:             };
 1384810:             r5['persistMetadata'] = r11;
 1384811:             r11 = function(a0) { // Original name: camelCaseToTitleCase
 1384812:                 _fun21010: for(var _fun21010_ip = 0; ; ) switch(_fun21010_ip) {
 1384813: case 0:
 1384814:                     r1 = a0;
 1384815:                     r2 = 'dBFS';
 1384816:                     if(!(r1 !== r2)) { _fun21010_ip = 74; continue _fun21010 }
 1384817: case 11:
 1384818:                     r4 = r1.replace;
 1384819:                     r3 = ' $1';
 1384820:                     r2 = /([A-Z])/g;
 1384821:                     r5 = r4.bind(r1)(r2, r3);
 1384822:                     r4 = r5.replace;
 1384823:                     r0 = undefined;
 1384824:                     r3 = /* fn#30043 already emitted */;
 1384825:                     r2 = /^./;
 1384826:                     r2 = r4.bind(r5)(r2, r3);
 1384827:                     return r2;
 1384828: case 74:
 1384829:                     return r1;
~~~

#### Source line 1450536 — ?anon_0_next (source line 1450451)

~~~text
 1450526:                                                     r5[0] = r0;
 1450527:                                                     return r5;
 1450528: case 234: // try_start_4
 1450529:                                                     r2 = r6;
 1450530:                                                     _closure3_slot3 = r6;
 1450531:                                                     throw r0;
 1450532: case 243:
 1450533:                                                     var _closure3_slot1 = r5;
 1450534:                                                     r9 = _closure3_slot0;
 1450535:                                                     r7 = _closure1_slot58;
 1450536:                                                     r8 = r7.persistMetadata;
 1450537:                                                     r5 = _closure2_slot6;
 1450538:                                                     r7 = r5.path;
 1450539:                                                     r5 = undefined;
 1450540:                                                     r7 = r8.bind(r5)(r7, r9);
 1450541:                                                     r5 = 1;
 1450542:                                                     _closure3_slot2 = r5;
 1450543:                                                     r2 = r5;
 1450544:                                                     _closure3_slot3 = r5;
 1450545: case 303: // try_end4
 1450546:                                                     r5 = {'value': null, 'done': false};
 1450547:                                                     r5[0] = r7;
 1450548:                                                     return r5;
 1450549: case 315: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1450550:                                                     CatchBlockStart(arg_register=5);
 1450551:                                                     r2 = r6;
 1450552:                                                     _closure3_slot3 = r6;
 1450553:                                                     throw r5;
 1450554: case 326:
 1450555:                                                     r5 = 1;
~~~

### StudyMetadata.json

Occurrences: 8

#### Source line 1062822 — ?anon_2_exportRecordingToServer (source line 1062473)

~~~text
 1062812:                             r7 = _closure1_slot7;
 1062813:                             r8 = _closure1_slot8;
 1062814:                             r9 = {};
 1062815:                             _env_r7_slot8 = r9;
 1062816:                             r24 = _env_r8_slot33;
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
~~~

#### Source line 1063857 — ?anon_2_sqlite (source line 1063548)

~~~text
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
~~~

#### Source line 1378957 — PlotsScreen (source line 1378859)

~~~text
 1378947:                             r4 = _closure1_slot0;
 1378948:                             r3 = _closure1_slot1;
 1378949:                             r1 = _closure1_slot2;
 1378950:                             r2 = r4.params;
 1378951:                             r5 = r2.name;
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
~~~

#### Source line 1379139 — PlotsScreen (source line 1378859)

~~~text
 1379129:                     if(!(r10 !== r3)) { _fun21005_ip = 2733; continue _fun21005 }
 1379130: case 584:
 1379131:                     r13 = r11.indexOf;
 1379132:                     r10 = 'Result';
 1379133:                     r10 = r13.bind(r11)(r10);
 1379134:                     if(!(r10 === r3)) { _fun21005_ip = 2657; continue _fun21005 }
 1379135: case 605:
 1379136:                     r10 = 'Camera';
 1379137:                     if(!(r11 !== r10)) { _fun21005_ip = 2614; continue _fun21005 }
 1379138: case 616:
 1379139:                     r10 = 'StudyMetadata.json';
 1379140:                     if(!(r11 !== r10)) { _fun21005_ip = 2571; continue _fun21005 }
 1379141: case 627:
 1379142:                     r13 = r11.indexOf;
 1379143:                     r10 = 'Annotation';
 1379144:                     r13 = r13.bind(r11)(r10);
 1379145:                     r19 = r11.indexOf;
 1379146:                     r10 = 'Rules';
 1379147:                     r10 = r19.bind(r11)(r10);
 1379148:                     r20 = r22.useEffect;
 1379149:                     r19 = new Array(1);
 1379150:                     r19[0] = r9;
 1379151:                     r9 = function() { // Environment: r26
 1379152:                         r1 = false;
 1379153:                         var _closure2_slot0 = r1;
 1379154:                         r3 = _closure1_slot4;
 1379155:                         r0 = 0;
 1379156:                         r1 = undefined;
 1379157:                         r3 = r3.bind(r1)(r0);
 1379158:                         r3 = async function() { // Original name: inner, environment: r2
~~~

#### Source line 1380841 — StudyMetadata (source line 1380778)

~~~text
 1380831:                     r5 = function() { // Environment: r5
 1380832:                         r3 = _closure0_slot12;
 1380833:                         r3 = r3.default;
 1380834:                         r5 = r3.fs;
 1380835:                         r4 = r5.readFile;
 1380836:                         r13 = _closure0_slot40;
 1380837:                         r11 = _closure1_slot0;
 1380838:                         r2 = global;
 1380839:                         r2 = r2.HermesInternal;
 1380840:                         r7 = r2.concat;
 1380841:                         r10 = '/StudyMetadata.json';
 1380842:                         r12 = '/';
 1380843:                         r14 = '';
 1380844:                         r3 = r15[r7](r14, r13, r12, r11, r10);
 1380845:                         r2 = 'utf8';
 1380846:                         r3 = r4.bind(r5)(r3, r2);
 1380847:                         r2 = r3.then;
 1380848:                         r1 = function(a0) { // Environment: r1
 1380849:                             r2 = _closure1_slot1;
 1380850:                             r1 = global;
 1380851:                             r4 = r1.JSON;
 1380852:                             r3 = r4.parse;
 1380853:                             r1 = a0;
 1380854:                             r1 = r3.bind(r4)(r1);
 1380855:                             r0 = undefined;
 1380856:                             r1 = r2.bind(r0)(r1);
 1380857:                             return r0;
 1380858:                         };
 1380859:                         r1 = r2.bind(r3)(r1);
 1380860:                         r0 = undefined;
~~~

#### Source line 1380921 — action (source line 1380898)

~~~text
 1380911:                             if(!(r4 !== r0)) { _fun30041_ip = 121; continue _fun30041 }
 1380912: case 34:
 1380913:                             r5 = _closure0_slot12;
 1380914:                             r5 = r5.default;
 1380915:                             r8 = r5.fs;
 1380916:                             r7 = r8.writeFile;
 1380917:                             r17 = _closure0_slot40;
 1380918:                             r4 = global;
 1380919:                             r5 = r4.HermesInternal;
 1380920:                             r11 = r5.concat;
 1380921:                             r14 = '/StudyMetadata.json';
 1380922:                             r16 = '/';
 1380923:                             r18 = '';
 1380924:                             r15 = r13;
 1380925:                             r6 = r19[r11](r18, r17, r16, r15, r14);
 1380926:                             r5 = r4.JSON;
 1380927:                             r4 = r5.stringify;
 1380928:                             r5 = r4.bind(r5)(r9);
 1380929:                             r4 = 'utf8';
 1380930:                             r3 = r7.bind(r8)(r6, r5, r4);
 1380931: case 121:
 1380932:                             return r3;
 1380933:                         }
 1380934:                     };
 1380935:                     r7[5] = r10;
 1380936:                     r7 = r9.bind(r2)(r8, r7);
 1380937:                     r4[1] = r7;
 1380938:                     r4 = r6.bind(r2)(r5, r4);
 1380939:                     return r4;
 1380940: case 349:
~~~

#### Source line 1384795 — persistMetadata (source line 1384775)

~~~text
 1384785: case 20:
 1384786:                     r13 = a0;
 1384787:                     r3 = _closure0_slot12;
 1384788:                     r3 = r3.default;
 1384789:                     r6 = r3.fs;
 1384790:                     r5 = r6.writeFile;
 1384791:                     r15 = _closure0_slot40;
 1384792:                     r2 = global;
 1384793:                     r3 = r2.HermesInternal;
 1384794:                     r9 = r3.concat;
 1384795:                     r12 = '/StudyMetadata.json';
 1384796:                     r14 = '/';
 1384797:                     r16 = '';
 1384798:                     r4 = r17[r9](r16, r15, r14, r13, r12);
 1384799:                     r3 = r2.JSON;
 1384800:                     r2 = r3.stringify;
 1384801:                     r3 = r2.bind(r3)(r7);
 1384802:                     r2 = 'utf8';
 1384803:                     r2 = r5.bind(r6)(r4, r3, r2);
 1384804:                     return r2;
 1384805: case 109:
 1384806:                     r1 = undefined;
 1384807:                     return r1;
 1384808:                 }
 1384809:             };
 1384810:             r5['persistMetadata'] = r11;
 1384811:             r11 = function(a0) { // Original name: camelCaseToTitleCase
 1384812:                 _fun21010: for(var _fun21010_ip = 0; ; ) switch(_fun21010_ip) {
 1384813: case 0:
 1384814:                     r1 = a0;
~~~

#### Source line 1441146 — ?anon_0_ (source line 1440734)

~~~text
 1441136:                             if(r60) { _fun35908_ip = 1297; continue _fun35908 }
 1441137: case 1292:
 1441138:                             r58 = r59.length;
 1441139: case 1297:
 1441140:                             if(!(r58 > r56)) { _fun35908_ip = 1363; continue _fun35908 }
 1441141: case 1301:
 1441142:                             r61 = _closure1_slot19;
 1441143:                             r58 = _closure1_slot20;
 1441144:                             r60 = _env_r58_slot141;
 1441145:                             r59 = r60.push;
 1441146:                             r58 = {'name': 'StudyMetadata.json', 'content': null};
 1441147:                             r63 = r42.JSON;
 1441148:                             r62 = r63.stringify;
 1441149:                             r61 = _env_r61_slot17;
 1441150:                             r61 = r61.questionnaire;
 1441151:                             r61 = r62.bind(r63)(r61);
 1441152:                             r58[1] = r61;
 1441153:                             r58 = r59.bind(r60)(r58);
 1441154: case 1363:
 1441155:                             r58 = _closure1_slot20;
 1441156:                             r58 = _env_r58_slot150;
 1441157:                             r59 = r58.bind(r56)();
 1441158:                             _closure1_slot23 = r16;
 1441159:                             r2 = r5;
 1441160:                             _closure1_slot24 = r5;
 1441161: case 1386: // try_end6
 1441162:                             r58 = {'value': null, 'done': false};
 1441163:                             r58[0] = r59;
 1441164:                             return r58;
 1441165: case 1398: // try_start_7
~~~

### QuestionnaireScreen

Occurrences: 1

#### Source line 1523392 — QuestionnaireScreen (source line 1523392)

~~~text
 1523382:     r3 = r8.bind(r2)(r3, r7, r6);
 1523383:     r8 = r0.__d;
 1523384:     r7 = 3118;
 1523385:     r6 = [53, 2922, 295, 1563, 615, 2403, 230];
 1523386:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1523387:         _fun3125: for(var _fun3125_ip = 0; ; ) switch(_fun3125_ip) {
 1523388: case 0:
 1523389:             r3 = a1;
 1523390:             r8 = a5;
 1523391:             r1 = a6;
 1523392:             r4 = function(a0) { // Original name: QuestionnaireScreen, environment: r2
 1523393:                 _fun22606: for(var _fun22606_ip = 0; ; ) switch(_fun22606_ip) {
 1523394: case 0:
 1523395:                     r4 = a0;
 1523396:                     r3 = r4.route;
 1523397:                     r12 = r4.navigation;
 1523398:                     var _closure1_slot0 = r12;
 1523399:                     r0 = undefined;
 1523400:                     var _closure1_slot1 = r0;
 1523401:                     var _closure1_slot2 = r0;
 1523402:                     r3 = r3.params;
 1523403:                     r13 = r3.text;
 1523404:                     r10 = r3.initialMetadata;
 1523405:                     r8 = r3.action;
 1523406:                     r11 = r3.type;
 1523407:                     r9 = r3.showReadOnlyStudyQuestionnaire;
 1523408:                     r7 = r3.cancelAction;
 1523409:                     _closure1_slot1 = r7;
 1523410:                     r3 = _closure0_slot3;
 1523411:                     r4 = r3.useStore;
~~~

### Questionnaire

Occurrences: 24

#### Source line 221735 — options (source line 221720)

~~~text
  221725:                         r1 = 'screenTitle.settingsPreview';
  221726:                         r1 = r2.bind(r3)(r1);
  221727:                         r0[0] = r1;
  221728:                         return r0;
  221729:                     };
  221730:                     r17[2] = r21;
  221731:                     r17 = r20.bind(r0)(r19, r17);
  221732:                     r14[4] = r17;
  221733:                     r20 = r16.jsx;
  221734:                     r19 = r15.Screen;
  221735:                     r17 = {'name': 'Questionnaire', 'component': null, 'options': null};
  221736:                     r21 = _closure0_slot41;
  221737:                     r21 = r21.default;
  221738:                     r17[1] = r21;
  221739:                     r21 = function() { // Original name: options, environment: r18
  221740:                         r1 = {'title': null, 'headerLeft': null, 'gestureEnabled': false};
  221741:                         r2 = _closure0_slot75;
  221742:                         r4 = r2.i18n;
  221743:                         r3 = r4.t;
  221744:                         r2 = 'screenTitle.questionnaire';
  221745:                         r2 = r3.bind(r4)(r2);
  221746:                         r1[0] = r2;
  221747:                         r0 = undefined;
  221748:                         r2 = function() { // Original name: headerLeft
  221749:                             r0 = null;
  221750:                             return r0;
  221751:                         };
  221752:                         r1[1] = r2;
  221753:                         return r1;
  221754:                     };
~~~

#### Source line 565292 — get (source line 565207)

~~~text
  565282:         var _closure0_slot1 = r2;
  565283:         r1 = undefined;
  565284:         return r1;
  565285:     };
  565286:     r3 = r8.bind(r2)(r3, r7, r6);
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
~~~

#### Source line 565466 — get (source line 565207)

~~~text
  565456:         r1 = {'instruction': 'Ask your Study investigator for an eight-digit or QR code to join a Study.', 'byCode': 'By Code', 'byQrCode': 'By QR Code', 'cameraPermissionsAlert': null, 'enterCode': 'Enter Code', 'scanAnotherQrCode': 'Scan Another QR Code', 'invalidQrCode': 'Invalid QR code detected.', 'invalidCodeAlert': null, 'viewStudy': 'View Study'};
  565457:         r3 = {'title': 'Camera Permissions', 'message': 'You need to grant camera permissions in settings to scan QR codes.'};
  565458:         r1[3] = r3;
  565459:         r3 = {'title': 'Invalid Code', 'message': 'The Study code provided by the Study investigator should be between 6 and 8 characters.'};
  565460:         r1[7] = r3;
  565461:         r2[24] = r1;
  565462:         r1 = {'description': 'Play mini-games and physics experiments with real-time sensor data. Open the link below on another device, phone or computer, and scan the QR code here.', 'openInBrowser': 'Open in Browser', 'scanQrCode': 'Scan QR Code', 'scanQrCodeSubtext': 'Scan a Sandbox QR code to join a session', 'makeYourOwn': 'Make Your Own Sandbox', 'makeYourOwnSubtext': 'Documentation and sample code', 'unavailable': 'Unavailable', 'cameraPermissionRequired': 'Camera permission is required to scan QR codes.', 'noCameraAvailable': 'No camera available on this device.'};
  565463:         r2[25] = r1;
  565464:         r1 = {'description': 'Sensor Logger is used in research around the world. If it helped your work, please cite it.', 'howToCite': 'How to Cite', 'howToCiteSubtext': 'Citation file for your references', 'usedInResearch': 'Used in Research', 'usedInResearchSubtext': 'Papers and projects that use Sensor Logger'};
  565465:         r2[26] = r1;
  565466:         r1 = {'stats': null, 'alerts': null, 'copiedTitle': 'Copied %{title}', 'modifyDescription': 'Modify Description', 'modifyContact': 'Modify Study Investigator Contact Details', 'modifyInvestigatorName': 'Modify Investigator Name', 'enabledSensors': 'Enabled Sensors', 'enabledSensorsInfo': 'The sensors that will be enabled for this Study. Some sensors may be disabled if they are not available on your device.', 'fileFormat': 'File Format', 'fileFormatInfo': 'Your data will be stored in this format before being sent to the investigator.', 'streamTitle': 'Stream', 'streamOn': 'Recordings are streamed live to Sensor Logger Cloud while recording.', 'streamOff': 'Off', 'streamInfo': "When on, each recording is streamed live to Sensor Logger Cloud as it's recorded. The investigator can watch and download it, and so can anyone given its link. It counts towards the Study's cloud storage.", 'studySize': 'Study Size', 'sharingMethod': 'Sharing Method', 'sharingMethodInfo': 'This is the method by which your data will be sent to the investigator.', 'storageLocation': 'Storage Location', 'storageLocationInfo': 'The geographical location where Study recordings are stored.', 'storageRegionUs': 'United States', 'storageRegionEu': 'European Union', 'uploadInstructions': 'Upload Instructions', 'privacyStatement': 'Privacy Statement', 'modifyPrivacyStatement': 'Modify Privacy Statement', 'privacyStatementInfo': 'This is the privacy statement provided by the investigator, outlining how your data will be used and protected.', 'questionnaire': 'Questionnaire', 'questionnaireInfo': 'The investigator may use a questionnaire to collect additional information. Questions can be asked when joining the Study and at the end of each recording.', 'numberOfRules': 'Number of Rules', 'rulesInfo': 'Rules are automation designed by the investigator to collect data based on certain conditions.', 'webhookInfo': 'Webhooks allow the investigator to receive real-time notifications when a participant uploads a recording, and optionally provide an analysis report in PDF or markdown format.', 'notificationsAndReminders': 'Notifications & Reminders', 'notificationsInfo': 'The investigator may use notifications to remind you to record or upload data. The investigator configures how frequently and when these notifications are sent. You can opt out of these notifications at any time, without affecting your participation in the Study.', 'createdAt': 'Created at', 'endingAt': 'Ending at', 'studyDuration': 'Study Duration', 'recordingsLimit': 'Recordings Limit', 'recordingsLimitUnlimited': 'Participants can make an unlimited number of recordings, and store an unlimited number of recordings on their device, whilst in this Study.', 'recordingsLimitCapped': 'Participants can make an unlimited number of recordings, but the limit on how many can be stored on the device at any one time still applies. They can delete recordings as they upload them to make room.', 'recordingsLimitUpgrade': 'Upgrade to Pro or Ultimate to give your participants unlimited stored recordings whilst in your Study. If you have already upgraded, edit this Study once, for example by extending its duration, to apply the change.', 'disclaimer': 'The content of this Study is provided by the Study owner. The Study and the data collected are not endorsed by Sensor Logger. Please understand the purpose of the Study before you contribute.', 'noNotifications': 'This Study has no notifications.', 'uploadReminder': "You'll be reminded once if you have not uploaded your recording.", 'noUploadReminder': 'No upload reminder configured.', 'recordingReminders': ' You will also receive start recording reminders: ', 'notificationAt': ' notification at ', 'on': ' on ', 'notificationsToggleInfo': 'You will only receive reminders when this Study is active. Opt-out by silencing notifications.', 'notificationsLabel': 'Notifications ', 'notificationsPromptTitle': 'Notifications', 'notificationsPromptMessage': 'This Study would like to send you notifications, would you like to enable them for this Study?', 'notificationsPromptMessageExtra': ' If you choose yes, you will then be asked to enable notifications for Sensor Logger.', 'yes': 'Yes', 'no': 'No', 'extendOneDay': 'Extend by 1 Day', 'extendFiveDays': 'Extend by 5 Days', 'extendOneWeek': 'Extend by 1 Week', 'extendOneMonth': 'Extend by 1 Month', 'extendStudyDuration': 'Extend Study Duration', 'extendStudyMessage': 'You can repeatedly extend the duration of a Study.', 'sizeS': 'to S (Up to 3 Participants)', 'sizeM': 'to M (Up to 10 Participants)', 'sizeL': 'to L (Up to 100 Participants)', 'sizeXL': 'to XL (Up to 2K Participants)', 'changeStudySize': 'Change Study Size', 'changeStudySizeMessage': 'Change the size of your Study to allow more or less participants to join. If you reduce the size to less than the number of participants currently in the Study, no new participants will be able to join.', 'shareLink': 'Share Using a Link', 'shareQr': 'Share Using a QR Code', 'shareCode': 'Share Using a Code', 'shareLinkInstruction1': 'Share the link ', 'shareLinkInstruction2': ' with participants. They will be asked to install the app if they do not already have it installed.', 'downloadSensorLogger': 'Download Sensor Logger: www.tszheichoi.com/sensorlogger', 'scanQrInstruction': 'Open the camera app, scan the QR code below and follow the instructions.', 'openStudiesTabInstruction': "Open Sensor Logger to the Studies tab and tap on the 'Create / Join' button. Then tap 'Join a Study'.", 'enterCodeInstruction': 'Enter the code below.', 'investigatorJoinTip': 'As an investigator, you can also join the Study yourself to contribute your own recordings to the Study.', 'leaveStudyTip': 'You can leave a Study at any time.', 'copied': 'Copied!', 'ownerMessage': 'You are the owner of this Study.', 'activateMessage': 'Activate to start contributing to this Study.', 'recordingMessage': "Recordings made while this Study is active will conform to the Study's configuration.", 'joinMessage': 'Join to start contributing to this Study.', 'editStudy': 'Edit Study', 'duplicateStudy': 'Duplicate Study', 'manageStudy': 'Manage Study', 'manageStudyMessage': 'Delete this Study, or create a new one based on it, inheriting all its descriptions, settings, contacts, questionnaire and more, but not its participants or recordings. During duplication, all local configurations will be overridden by those of this Study.', 'deactivateAndContinue': 'Deactivate & Continue', 'manage': 'Manage', 'by': 'By ', 'pause': 'Pause', 'activate': 'Activate', 'reactivate': 'Reactivate', 'edit': 'Edit', 'details': 'Details', 'invite': 'Invite', 'statsTab': 'Stats', 'dataTab': 'Data', 'recordingsTab': 'Recordings', 'noRecordingsYet': 'No recordings yet. Start the Study and start recording to see them here.', 'infoTab': 'Info', 'description': 'Description', 'pointOfContact': 'Point of Contact', 'investigator': 'Investigator', 'leave': 'Leave', 'leaveButton': 'Leave Study', 'leaveConfirmation': 'Are you sure you want to leave this Study?', 'hintBar': null, 'descriptionInfo': 'What is the purpose of the Study, as described by the investigator.', 'contactInfo': "The investigator's contact information. Should you want to learn more about the Study, understand how your data is used or request to have your data deleted, you can contact the investigator using this information.", 'investigatorInfo': 'The investigator who is running the Study.'};
  565467:         r3 = {'daysRemaining': 'Days Remaining', 'days': 'Days', 'daysRemainingExplanation': 'Once ended, you will no longer be able to collect data from your participants. You may extend the Study duration in the Details tab.', 'participants': 'Participants', 'participantsExplanation': 'Number of participants who have joined your Study. You can have up to %{count} participants.', 'recordings': 'Recordings', 'recordingsExplanation': 'Total number of recordings your participants have successfully uploaded to the cloud.', 'byobRecordingsExplanation': 'Since you have configured your own data bucket, Sensor Logger cannot track the number of recordings uploaded. Please check your bucket to see how many recordings have been uploaded.', 'storage': 'Storage', 'storageExplanation': 'You have used %{studyStorage} GB for this Study out of %{totalStorage} GB total storage across all Studies. Maximum is %{maxStorage} GB.', 'loadingStats': 'Loading Study statistics, internet connection required.'};
  565468:         r1[0] = r3;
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
~~~

#### Source line 566990 — no nearby Original name marker

~~~text
  566980:         r1['exports'] = r2;
  566981:         r0 = undefined;
  566982:         return r0;
  566983:     };
  566984:     r3 = r8.bind(r2)(r3, r7, r6);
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
  566999:         r2[4] = r1;
  567000:         r1 = {'noInternet': "Vous n'êtes pas connecté à Internet.", 'genericError': "Une erreur s'est produite. Veuillez réessayer plus tard.", 'uploadError': "Une erreur s'est produite lors du téléchargement : %{error}"};
  567001:         r2[5] = r1;
  567002:         r1 = {'storiesTab': 'Histoires', 'recordingsTab': 'Captures', 'create': 'Créer', 'upload': 'Envoyer', 'connectToInternet': 'Se connecter à Internet', 'noConnectionSubtitle': 'Impossible de charger les histoires et enregistrements sans connexion.', 'whatAreStories': 'Que sont les Histoires ?', 'whatBullet1': 'Visualisez vos enregistrements sous forme de graphiques', 'whatBullet2': 'Partagez facilement via le web', 'whatBullet3': 'Traitez vos données avec un minimum de code', 'tellStoriesWithData': 'Racontez des Histoires avec des Données', 'tellStoriesSubtitle': 'Créez des histoires basées sur les données avec vos enregistrements et partagez-les sur le web.', 'foundStories': "%{count} %{noun} trouvée(s) que vous possédez. Créez-en d'autres, dupliquez une existante ou commencez avec un modèle.", 'storyNounSingular': 'Histoire', 'storyNounPlural': 'Histoires', 'learnTo': 'Apprenez à :', 'uploadRecordings': 'Télécharger des Enregistrements', 'uploadRecordingsSubtitle': 'Téléchargez des enregistrements vers Sensor Logger Cloud pour les utiliser dans les Histoires.', 'uploaded': 'Téléchargé %{date}', 'recorded': 'Enregistré %{date}'};
  567003:         r2[6] = r1;
  567004:         r1 = {'templateTitle': "Commencer à partir d'un modèle", 'templateSubtitle': "Commencez avec un modèle prédéfini et personnalisez-le pour raconter l'histoire que vous souhaitez avec vos données.", 'templateAction': 'Voir la galerie', 'scratchTitle': 'Commencer de zéro', 'scratchSubtitle': 'Je sais ce que je fais et je connais les bases de SQLite.', 'scratchAction': 'Créer', 'duplicateTitle': 'Dupliquer une histoire existante', 'duplicateSubtitle': "Je veux m'appuyer sur une histoire existante et la personnaliser.", 'duplicateAction': 'Faire une copie', 'footnote': "Toute personne disposant du lien peut voir et copier votre histoire. Ne mettez pas d'informations sensibles."};
  567005:         r2[7] = r1;
  567006:         r1 = {'instruction': 'Commencez avec un modèle et créez votre propre histoire de données.', 'footnote': "Vous pouvez aussi créer des histoires à partir d'histoires créées par d'autres.", 'previewWithRealData': 'Aperçu avec des données réelles', 'whatIsItAbout': "De quoi s'agit-il ?", 'whatSensors': 'Quels capteurs sont utilisés ?', 'whatWillILearn': "Qu'est-ce que j'apprendrai ?", 'category': 'Catégorie', 'previewFootnote': 'Vous pouvez aussi prévisualiser ce modèle avec vos propres enregistrements. Visitez le lien et remplacez les données dans les Sources.', 'useTemplate': 'Utiliser le modèle', 'copiedToClipboard': 'Copié dans le presse-papiers', 'visitLink': "Visitez %{link} dans n'importe quel navigateur web, de préférence sur un écran plus grand ou un ordinateur."};
  567007:         r2[8] = r1;
  567008:         r1 = {'steps': 'Étapes', 'creatingStory': "Création de l'histoire...", 'uploading': 'Téléchargement %{progress}%', 'uploadAndContinue': "Télécharger l'enregistrement et continuer", 'openAndDone': "Ouvrir l'histoire et terminer", 'whatIsStory': "Qu'est-ce qu'une Histoire ?", 'whatIsStoryDescription': "Histoire est un outil de tableau de bord. Il est conçu pour vous permettre de créer des visualisations personnalisées à partir d'enregistrements réalisés avec Sensor Logger.", 'howDoesItWork': 'Comment ça fonctionne ?', 'howDoesItWorkDescription': "Téléchargez cet enregistrement vers Sensor Logger Cloud. Une fois téléchargé, vous aurez un lien pour afficher et construire l'histoire sur le web. Vous seul aurez accès aux enregistrements téléchargés et aux histoires créées, sauf si vous partagez le lien avec d'autres.", 'viewExamples': 'Voir les exemples', 'viewExamplesDescription': "Appuyez pour voir une galerie d'exemples d'histoires pour vous inspirer.", 'freeFootnote': "Histoire est gratuit. Chaque utilisateur dispose d’une petite quantité de stockage gratuit sur Sensor Logger Cloud. Si vous souhaitez télécharger davantage, envisagez de passer à l'un des forfaits payants.", 'whatsNext': 'Et ensuite ?', 'whatsNextDescription': "Une nouvelle histoire a été créée avec cet enregistrement joint. Visitez ce lien dans n'importe quel navigateur pour continuer. Vous pouvez y modifier et construire votre histoire.", 'viewStory': "Voir l'histoire", 'storiesTabFootnote': "Vous pouvez toujours retrouver ce lien, ainsi que toutes les autres histoires que vous possédez, dans l'onglet Histoires de l'application."};
  567009:         r2[9] = r1;
~~~

#### Source line 567162 — no nearby Original name marker

~~~text
  567152:         r1 = {'instruction': "Demandez à l'investigateur de votre étude un code à huit chiffres ou un QR code pour rejoindre une étude.", 'byCode': 'Par code', 'byQrCode': 'Par QR code', 'cameraPermissionsAlert': null, 'enterCode': 'Entrer le code', 'scanAnotherQrCode': 'Scanner un autre QR code', 'invalidQrCode': 'QR code invalide détecté.', 'invalidCodeAlert': null, 'viewStudy': "Voir l'étude"};
  567153:         r3 = {'title': 'Autorisations de la caméra', 'message': 'Vous devez accorder les autorisations de la caméra dans les paramètres pour scanner les QR codes.'};
  567154:         r1[3] = r3;
  567155:         r3 = {'title': 'Code invalide', 'message': "Le code d'étude fourni par l'investigateur de l'étude doit comporter entre 6 et 8 caractères."};
  567156:         r1[7] = r3;
  567157:         r2[23] = r1;
  567158:         r1 = {'description': 'Jouez à des mini-jeux et réalisez des expériences de physique avec des données de capteurs en temps réel. Ouvrez le lien ci-dessous sur un autre appareil, téléphone ou ordinateur, et scannez le code QR ici.', 'openInBrowser': 'Ouvrir dans le navigateur', 'scanQrCode': 'Scanner le code QR', 'scanQrCodeSubtext': 'Scannez un code QR Sandbox pour rejoindre une session', 'makeYourOwn': 'Créer votre propre Sandbox', 'makeYourOwnSubtext': 'Documentation et exemples de code', 'unavailable': 'Indisponible', 'cameraPermissionRequired': "L'autorisation de la caméra est requise pour scanner les codes QR.", 'noCameraAvailable': 'Aucune caméra disponible sur cet appareil.'};
  567159:         r2[24] = r1;
  567160:         r1 = {'description': "Sensor Logger est utilisé dans la recherche partout dans le monde. S'il a aidé vos travaux, merci de le citer.", 'howToCite': 'Comment citer', 'howToCiteSubtext': 'Fichier de citation pour vos références', 'usedInResearch': 'Utilisé en recherche', 'usedInResearchSubtext': 'Articles et projets utilisant Sensor Logger'};
  567161:         r2[25] = r1;
  567162:         r1 = {'stats': null, 'alerts': null, 'copiedTitle': '%{title} copié', 'modifyDescription': 'Modifier la description', 'modifyContact': "Modifier les coordonnées de l'investigateur de l'étude", 'modifyInvestigatorName': "Modifier le nom de l'investigateur", 'enabledSensors': 'Capteurs activés', 'enabledSensorsInfo': "Les capteurs qui seront activés pour cette étude. Certains capteurs peuvent être désactivés s'ils ne sont pas disponibles sur votre appareil.", 'fileFormat': 'Format de fichier', 'fileFormatInfo': "Vos données seront stockées dans ce format avant d'être envoyées à l'investigateur.", 'streamTitle': 'Sensor Logger Stream', 'streamOn': "Les enregistrements sont diffusés en direct vers Sensor Logger Cloud pendant l'enregistrement.", 'streamOff': 'Désactivé', 'streamInfo': "Lorsque cette option est activée, chaque enregistrement est diffusé en direct vers Sensor Logger Cloud au fur et à mesure. L'investigateur peut le consulter et le télécharger, tout comme toute personne disposant de son lien. Il est comptabilisé dans le stockage cloud de l'étude.", 'studySize': "Taille de l'étude", 'sharingMethod': 'Méthode de partage', 'sharingMethodInfo': "C'est la méthode par laquelle vos données seront envoyées à l'investigateur.", 'storageLocation': 'Emplacement de stockage', 'storageLocationInfo': "L'emplacement géographique où les enregistrements de l'étude sont stockés.", 'storageRegionUs': 'États-Unis', 'storageRegionEu': 'Union européenne', 'uploadInstructions': 'Instructions de téléchargement', 'privacyStatement': 'Déclaration de confidentialité', 'modifyPrivacyStatement': 'Modifier la déclaration de confidentialité', 'privacyStatementInfo': "Ceci est la déclaration de confidentialité fournie par l'investigateur, décrivant comment vos données seront utilisées et protégées.", 'questionnaire': 'Questionnaire', 'questionnaireInfo': "L'investigateur peut utiliser un questionnaire pour collecter des informations supplémentaires. Des questions peuvent être posées lors de l'adhésion à l'étude et à la fin de chaque enregistrement.", 'numberOfRules': 'Nombre de règles', 'rulesInfo': "Les règles sont des automatisations conçues par l'investigateur pour collecter des données en fonction de certaines conditions.", 'webhookInfo': "Les webhooks permettent à l'investigateur de recevoir des notifications en temps réel lorsqu'un participant télécharge un enregistrement, et éventuellement de fournir un rapport d'analyse au format PDF ou markdown.", 'notificationsAndReminders': 'Notifications et rappels', 'notificationsInfo': "L'investigateur peut utiliser des notifications pour vous rappeler d'enregistrer ou de télécharger des données. L'investigateur configure la fréquence et le moment où ces notifications sont envoyées. Vous pouvez vous désinscrire de ces notifications à tout moment, sans affecter votre participation à l'étude.", 'createdAt': 'Créé le', 'endingAt': 'Se termine le', 'studyDuration': "Durée de l'étude", 'recordingsLimit': "Limite d'enregistrements", 'recordingsLimitUnlimited': "Les participants peuvent réaliser un nombre illimité d'enregistrements et stocker un nombre illimité d'enregistrements sur leur appareil pendant qu'ils participent à cette étude.", 'recordingsLimitCapped': "Les participants peuvent réaliser un nombre illimité d'enregistrements, mais la limite du nombre d'enregistrements pouvant être stockés sur l'appareil s'applique toujours.", 'recordingsLimitUpgrade': "Passez à Pro ou Ultimate pour offrir à vos participants un stockage illimité d'enregistrements pendant votre étude. Si vous avez déjà effectué la mise à niveau, modifiez cette étude une fois, par exemple en prolongeant sa durée, pour appliquer le changement.", 'disclaimer': "Le contenu de cette étude est fourni par le propriétaire de l'étude. L'étude et les données collectées ne sont pas approuvées par Sensor Logger. Veuillez comprendre le but de l'étude avant de contribuer.", 'noNotifications': "Cette étude n'a pas de notifications.", 'uploadReminder': "Vous recevrez un rappel si vous n'avez pas téléchargé votre enregistrement.", 'noUploadReminder': 'Aucun rappel de téléchargement configuré.', 'recordingReminders': " Vous recevrez également des rappels de début d'enregistrement : ", 'notificationAt': ' notification à ', 'on': ' le ', 'notificationsToggleInfo': 'Vous ne recevrez des rappels que lorsque cette étude sera active. Désactivez-les en mettant les notifications en sourdine.', 'notificationsLabel': 'Notifications ', 'notificationsPromptTitle': 'Notifications', 'notificationsPromptMessage': 'Cette étude souhaite vous envoyer des notifications. Voulez-vous les activer pour cette étude ?', 'notificationsPromptMessageExtra': ' Si vous choisissez oui, vous serez invité à activer les notifications pour Sensor Logger.', 'yes': 'Oui', 'no': 'Non', 'extendOneDay': 'Prolonger de 1 jour', 'extendFiveDays': 'Prolonger de 5 jours', 'extendOneWeek': 'Prolonger de 1 semaine', 'extendOneMonth': 'Prolonger de 1 mois', 'extendStudyDuration': "Prolonger la durée de l'étude", 'extendStudyMessage': "Vous pouvez prolonger la durée d'une étude à plusieurs reprises.", 'sizeS': "vers S (Jusqu'à 3 participants)", 'sizeM': "vers M (Jusqu'à 10 participants)", 'sizeL': "vers L (Jusqu'à 100 participants)", 'sizeXL': "vers XL (Jusqu'à 2K participants)", 'changeStudySize': "Changer la taille de l'étude", 'changeStudySizeMessage': "Modifiez la taille de votre étude pour permettre à plus ou moins de participants de se joindre. Si vous réduisez la taille à moins du nombre de participants actuellement dans l'étude, aucun nouveau participant ne pourra se joindre.", 'shareLink': 'Partager le lien', 'shareQr': 'Partager le code QR', 'shareCode': 'Partager le code', 'shareLinkInstruction1': 'Partagez le lien ', 'shareLinkInstruction2': " avec les participants. Il leur sera demandé d'installer l'application s'ils ne l'ont pas déjà fait.", 'downloadSensorLogger': 'Télécharger Sensor Logger : www.tszheichoi.com/sensorlogger', 'scanQrInstruction': "Ouvrez l'application appareil photo, scannez le code QR ci-dessous et suivez les instructions.", 'openStudiesTabInstruction': "Ouvrez Sensor Logger dans l'onglet Études et appuyez sur le bouton 'Créer / Rejoindre'. Appuyez ensuite sur 'Rejoindre une étude'.", 'enterCodeInstruction': 'Entrez le code ci-dessous.', 'investigatorJoinTip': "En tant qu'investigateur, vous pouvez également rejoindre l'étude vous-même pour contribuer vos propres enregistrements à l'étude.", 'leaveStudyTip': 'Vous pouvez quitter une étude à tout moment.', 'copied': 'Copié !', 'ownerMessage': 'Vous êtes le propriétaire de cette étude.', 'activateMessage': 'Activer pour commencer à contribuer à cette étude.', 'recordingMessage': "Les enregistrements effectués pendant que cette étude est active seront conformes à la configuration de l'étude.", 'joinMessage': 'Rejoindre pour commencer à contribuer à cette étude.', 'editStudy': "Modifier l'étude", 'duplicateStudy': "Dupliquer l'étude", 'manageStudy': "Gérer l'étude", 'manageStudyMessage': 'Supprimez cette étude ou créez-en une nouvelle basée sur celle-ci, en héritant de toutes ses descriptions, paramètres, contacts, questionnaire et plus encore, mais pas de ses participants ou enregistrements. Lors de la duplication, toutes les configurations locales seront remplacées par celles de cette étude.', 'deactivateAndContinue': 'Désactiver et continuer', 'manage': 'Gérer', 'by': 'Par ', 'pause': 'Pause', 'activate': 'Activer', 'reactivate': 'Réactiver', 'edit': 'Modifier', 'details': 'Détails', 'invite': 'Inviter', 'statsTab': 'Stats', 'dataTab': 'Données', 'recordingsTab': 'Captures', 'infoTab': 'Infos', 'description': 'Description', 'pointOfContact': 'Point de contact', 'investigator': 'Investigateur', 'leave': 'Quitter', 'leaveButton': "Quitter l'étude", 'leaveConfirmation': 'Êtes-vous sûr de vouloir quitter cette étude ?', 'hintBar': null, 'descriptionInfo': "Quel est le but de l'étude, tel que décrit par l'investigateur.", 'contactInfo': "Les coordonnées de l'investigateur. Si vous souhaitez en savoir plus sur l'étude, comprendre comment vos données sont utilisées ou demander la suppression de vos données, vous pouvez contacter l'investigateur en utilisant ces informations.", 'investigatorInfo': "L'investigateur qui mène l'étude.", 'noRecordingsYet': "Pas encore d'enregistrements. Démarrez l'étude et commencez à enregistrer pour les voir ici."};
  567163:         r3 = {'daysRemaining': 'Jours restants', 'days': 'Jours', 'daysRemainingExplanation': "Une fois terminée, vous ne pourrez plus collecter de données auprès de vos participants. Vous pouvez prolonger la durée de l'étude dans l'onglet Détails.", 'participants': 'Participants', 'participantsExplanation': "Nombre de participants ayant rejoint votre étude. Vous pouvez avoir jusqu'à %{count} participants.", 'recordings': 'Captures', 'recordingsExplanation': "Nombre total d'enregistrements que vos participants ont téléchargés avec succès sur le cloud.", 'byobRecordingsExplanation': "Étant donné que vous avez configuré votre propre compartiment de données, Sensor Logger ne peut pas suivre le nombre d'enregistrements téléchargés. Veuillez vérifier votre compartiment pour voir combien d'enregistrements ont été téléchargés.", 'storage': 'Stockage', 'storageExplanation': 'Vous avez utilisé %{studyStorage} Go pour cette étude sur %{totalStorage} Go de stockage total pour toutes les études. Le maximum est de %{maxStorage} Go.', 'loadingStats': "Chargement des statistiques de l'étude, connexion Internet requise."};
  567164:         r1[0] = r3;
  567165:         r3 = {'deleteStudyTitle': "Supprimer l'étude", 'deleteStudyMessage': 'Êtes-vous sûr de vouloir supprimer cette étude ? Cette action ne peut pas être annulée et toutes les données collectées seront supprimées.', 'studyActive': 'Étude active', 'activeStudyEditMessage': "Vous avez actuellement une étude active. Vous devez d'abord la désactiver avant de modifier une étude.", 'studyEnded': 'Étude Terminée', 'studyEndedEditMessage': 'Cette étude est terminée et ne peut plus être modifiée. Vous pouvez la réactiver pour apporter des modifications.', 'activeStudyDuplicateMessage': "Vous avez actuellement une étude active. Vous devez d'abord la désactiver avant de dupliquer une étude.", 'studyTooOld': 'Étude trop ancienne', 'studyTooOldMessage': 'Cette étude est inactive depuis plus de 90 jours. Conformément à la politique de confidentialité et de conservation des données de Sensor Logger, les données associées à cette étude ont déjà été purgées. Vous devrez créer une nouvelle étude.', 'subscriptionRequired': 'Abonnement requis', 'reactivateSubscriptionMessage': "Vous devez être abonné à l'un des niveaux payants pour réactiver une étude. Sinon, vous pouvez dupliquer cette étude sous 'Gérer'.", 'joinedStudy': 'Étude rejointe'};
  567166:         r1[1] = r3;
  567167:         r3 = {'studyEnded': 'Étude terminée', 'studyEndedMessage1': 'Les participants ne peuvent plus rejoindre ou contribuer. Cette étude et les enregistrements téléchargés seront supprimés 90 jours après sa fin.', 'studyEndedMessage2': "Contactez l'investigateur ou quittez l'étude.", 'studyEndedMessage3': "Contactez l'investigateur pour plus d'informations.", 'studyEndedMessage4': "Elle ne peut pas être rejointe. Contactez l'investigateur de l'étude.", 'studyEndedMessage5': "Les participants ne peuvent plus contribuer. Vous pouvez prolonger la durée de l'étude ou supprimer l'étude.", 'viewingAsInvestigator': "Affichage en tant qu'investigateur", 'viewingAsInvestigatorMessage': "Vous pouvez voir l'étude en tant que participant depuis l'écran Études.", 'viewingAsParticipant': 'Affichage en tant que participant', 'viewingAsParticipantMessage': "Vous possédez cette étude. Visualisez-la en tant qu'investigateur depuis l'écran Études."};
  567168:         r1[104] = r3;
  567169:         r2[26] = r1;
  567170:         r1 = {'fileFormat': 'Format de fichier', 'namingPattern': 'Modèle de dénomination', 'resample': 'Rééchantillonner', 'downsample': 'Sous-échantillonner', 'upsample': 'Sur-échantillonner', 'precision': 'Précision', 'compression': 'Compression', 'namingPatternReset': 'Réinitialisation du modèle de dénomination', 'namingPatternResetMessage': "Parce que vous avez sélectionné un format de fichier qui n'effectue aucune agrégation, le modèle de dénomination a été réinitialisé à la valeur par défaut.", 'advancedExportFormats': "Formats d'exportation avancés", 'advancedExportFormatsMessage': "L'exportation CSV combiné, Excel, KML, SQLite ou Parquet n'est disponible que pour les abonnés payants.", 'incompatibleNamingPattern': 'Modèle de dénomination incompatible', 'incompatibleNamingPatternMessage': "Parce que vous avez sélectionné un format de fichier qui n'effectue aucune agrégation, vous ne pouvez pas sélectionner un modèle de dénomination qui inclut des agrégateurs.", 'customFileNames': 'Noms de fichiers personnalisés', 'customFileNamesMessage': "Le nom de fichier personnalisé n'est disponible que pour les abonnés payants.", 'help': 'Aide', 'footerNote': 'Les heures locales sont déterminées au moment de l\'exportation, pas au moment de l\'enregistrement. Les exportations sont mises en cache. Réduisez l\'utilisation du stockage en utilisant périodiquement le bouton "Vider le cache d\'exportation" sur l\'écran Enregistrements, sans risque de perte de données.', 'exportRecording': "Exporter l'enregistrement", 'exportRecordings': 'Exporter %{count} enregistrements', 'fileServerTip': 'Export volumineux ? Essayez le serveur de fichiers local.', 'tokens': null};
  567171:         r3 = {'name': 'Nom', 'local': 'Locale', 'utc': 'UTC', 'device': 'Appareil', 'platform': 'Plateforme', 'epoch': 'Époque', 'aggregators': 'Agrégateurs'};
  567172:         r1[20] = r3;
  567173:         r2[27] = r1;
  567174:         r1 = {'bulkModeInstruction': 'Ajout de tags à %{count} enregistrements. Créez de nouveaux tags ou appuyez pour attribuer/désattribuer des tags sur tous les enregistrements sélectionnés.', 'singleModeInstruction': 'Ajoutez des tags aux enregistrements pour mieux les organiser et les filtrer. Créez de nouveaux tags, appuyez pour attribuer et désattribuer des tags.', 'enterNewTag': 'Entrer un nouveau tag', 'addTag': 'Ajouter un tag', 'tagTooLong': 'Tag trop long', 'tagTooLongMessage': 'Les tags doivent comporter moins de 20 caractères.', 'invalidTag': 'Tag invalide', 'invalidTagMessage': 'Ce tag est réservé à un usage interne. Veuillez choisir un autre tag.', 'deleteTag': 'Supprimer le tag ?', 'deleteTagMessage': "Ce tag n'est associé à aucun autre enregistrement. Souhaitez-vous le supprimer ?", 'keepTag': 'Conserver le tag', 'deleteTagButton': 'Supprimer le tag', 'noTags': 'Aucun tag', 'noTagsSubtitle': 'Ajoutez un tag à un enregistrement pour mieux les organiser et les filtrer.', 'bulkModeTip': "Les tags avec une coche sont appliqués à tous les enregistrements sélectionnés. Les tags avec une bordure en pointillés sont partiellement appliqués. Appuyez sur n'importe quel tag pour basculer sur tous les enregistrements sélectionnés.", 'singleModeTip': "Une fois qu'un tag a été dissocié de tous les enregistrements, il sera supprimé."};
  567175:         r2[28] = r1;
  567176:         r1 = {'asParticipant': 'Participant', 'asInvestigator': 'Investigateur', 'by': 'Par %{investigatorName}', 'createJoin': 'Créer / Rejoindre', 'joinStudy': 'Rejoindre une étude', 'joinStudySubtitle': "Contribuez vos enregistrements à d'autres chercheurs facilement et en toute sécurité.", 'createStudy': 'Créer une étude', 'createStudySubtitle': "Demandez des données à d'autres utilisateurs de Sensor Logger de manière transparente.", 'whatAreStudies': 'Que sont les études ?', 'bullet1': 'Collectez des données pour la recherche en groupe', 'bullet2': "Rassemblez des enregistrements d'amis pour des loisirs", 'bullet3': 'Enregistrez de manière cohérente sur plusieurs appareils', 'foundStudies': '%{count} études trouvées.%{activeText}', 'activeText': ' Une étude active.', 'cloudStorageExplanation': "Stockage cloud pour toutes vos études, histoires, sauvegardes et Streams. Mettez à niveau l'abonnement pour augmenter."};
  567177:         r2[29] = r1;
  567178:         r1 = {'batteryWarning': "Une fréquence d'échantillonnage élevée peut vider rapidement la batterie.", 'changeSamplingFrequency': "Modifier la fréquence d'échantillonnage", 'logAdditionalData': 'Enregistrer des données supplémentaires', 'gpsConfiguration': 'Configuration GPS', 'cameraConfiguration': 'Configuration de la caméra', 'microphoneConfiguration': 'Configuration du microphone', 'accelerometer': null, 'gravity': null, 'gyroscope': null, 'orientation': null, 'magnetometer': null, 'compass': null, 'barometer': null, 'location': null, 'camera': null, 'heartRate': null, 'wristMotion': null, 'watchLocation': null, 'watchBarometer': null, 'watchMagnetometer': null, 'watchCompass': null, 'watchMicrophone': null, 'microphone': null, 'light': null, 'hinge': null, 'pedometer': null, 'headphone': null, 'battery': null, 'batteryTemp': null, 'brightness': null, 'network': null, 'wifi': null, 'activity': null, 'bluetooth': null};
  567179:         r3 = {'subtitle': 'Accélération linéaire', 'description': "Mesure l'accélération dans le système de coordonnées de l'appareil. L'influence de la gravité a été supprimée. Ce post-traitement est effectué par le système d'exploitation, pas par cette application. Lorsque disponible, un fichier supplémentaire nommé TotalAcceleration est enregistré, contenant la somme de l'accélération linéaire et du vecteur d'accélération gravitationnelle.", 'units': "Rapporté en m/s². Toujours dans le système de coordonnées de l'appareil (x, y, z). Suppose que g est de 9,80665 m/s²."};
  567180:         r1[6] = r3;
  567181:         r3 = {'subtitle': 'Vecteur de gravité', 'description': "Mesure l'accélération due à la gravité. C'est la contribution du vecteur d'accélération gravitationnelle au vecteur d'accélération totale.", 'units': "Rapporté en m/s². Toujours dans le système de coordonnées de l'appareil (x, y, z). Suppose que g est de 9,80665 m/s²."};
~~~

#### Source line 1151166 — joinTheStudy (source line 1151146)

~~~text
 1151156:                                 r11 = _closure1_slot19;
 1151157:                                 r8 = /* fn#37829 already emitted */;
 1151158:                                 r13 = undefined;
 1151159:                                 r10 = r7;
 1151160:                                 r9 = r6;
 1151161:                                 r2 = r14[r5](r13, r12, r11, r10, r9, r8);
 1151162:                                 return r0;
 1151163:                             };
 1151164:                             r6 = _closure1_slot0;
 1151165:                             r5 = r6.navigate;
 1151166:                             r4 = {'fromScreen': 'Logger', 'type': 'Join Study', 'text': 'The study investigator has requested additional information when joining this study.', 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': false, 'action': null, 'cancelAction': null};
 1151167:                             r8 = r8.questionnaire;
 1151168:                             r4[3] = r8;
 1151169:                             r4[5] = r7;
 1151170:                             r3 = function() { // Original name: cancelAction, environment: r3
 1151171:                                 r3 = _closure0_slot20;
 1151172:                                 r4 = r3.navigateToStudyResetNav;
 1151173:                                 r8 = _closure1_slot0;
 1151174:                                 r7 = _closure1_slot1;
 1151175:                                 r1 = undefined;
 1151176:                                 r9 = undefined;
 1151177:                                 r6 = false;
 1151178:                                 r5 = false;
 1151179:                                 r2 = r10[r4](r9, r8, r7, r6, r5);
 1151180:                                 return r1;
 1151181:                             };
 1151182:                             r4[6] = r3;
 1151183:                             r3 = 'Questionnaire';
 1151184:                             r3 = r5.bind(r6)(r3, r4);
 1151185: case 173:
~~~

#### Source line 1151183 — cancelAction (source line 1151170)

~~~text
 1151173:                                 r8 = _closure1_slot0;
 1151174:                                 r7 = _closure1_slot1;
 1151175:                                 r1 = undefined;
 1151176:                                 r9 = undefined;
 1151177:                                 r6 = false;
 1151178:                                 r5 = false;
 1151179:                                 r2 = r10[r4](r9, r8, r7, r6, r5);
 1151180:                                 return r1;
 1151181:                             };
 1151182:                             r4[6] = r3;
 1151183:                             r3 = 'Questionnaire';
 1151184:                             r3 = r5.bind(r6)(r3, r4);
 1151185: case 173:
 1151186:                             return r1;
 1151187:                         }
 1151188:                     };
 1151189:                     r53[5] = r57;
 1151190:                     r53 = r56.bind(r3)(r55, r53);
 1151191:                     r7 = !r7;
 1151192:                     r53 = r54.bind(r3)(r7, r53);
 1151193:                     r52[1] = r53;
 1151194:                     r48[0] = r52;
 1151195:                     r48 = r51.bind(r3)(r50, r48);
 1151196:                     r48 = r49.bind(r3)(r6, r48);
 1151197:                     r44[1] = r48;
 1151198:                     r44 = r47.bind(r3)(r46, r44);
 1151199:                     r44 = r45.bind(r3)(r4, r44);
 1151200:                     r31[3] = r44;
 1151201:                     r46 = r21.renderIf;
 1151202:                     r45 = r39;
~~~

#### Source line 1166762 — RenderSection (source line 1166548)

~~~text
 1166752: case 910:
 1166753:                     r10 = 'configuration';
 1166754:                     if(!(r9 !== r10)) { _fun18629_ip = 4132; continue _fun18629 }
 1166755: case 921:
 1166756:                     r10 = 'dataDeliveryMechanism';
 1166757:                     if(!(r9 !== r10)) { _fun18629_ip = 3172; continue _fun18629 }
 1166758: case 932:
 1166759:                     r10 = 'webhook';
 1166760:                     if(!(r9 !== r10)) { _fun18629_ip = 2714; continue _fun18629 }
 1166761: case 943:
 1166762:                     r10 = 'participantQuestionnaire';
 1166763:                     if(!(r9 !== r10)) { _fun18629_ip = 2443; continue _fun18629 }
 1166764: case 954:
 1166765:                     if(!(r9 !== r8)) { _fun18629_ip = 2189; continue _fun18629 }
 1166766: case 961:
 1166767:                     r8 = 'customId';
 1166768:                     if(!(r9 !== r8)) { _fun18629_ip = 1328; continue _fun18629 }
 1166769: case 972:
 1166770:                     r8 = 'notifications';
 1166771:                     if(!(r9 !== r8)) { _fun18629_ip = 982; continue _fun18629 }
 1166772: case 980:
 1166773:                     return r4;
 1166774: case 982:
 1166775:                     r32 = _closure0_slot19;
 1166776:                     r10 = r32.jsxs;
 1166777:                     r15 = _closure0_slot4;
 1166778:                     r9 = r15.View;
 1166779:                     r8 = {'style': null, 'children': null};
 1166780:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
 1166781:                     r3 = _closure0_slot21;
~~~

#### Source line 1167512 — onChange (source line 1167455)

~~~text
 1167502:                     r52 = copyDataProperties(r69, r68);
 1167503:                     r0 = 0;
 1167504:                     r34['marginBottom'] = r0;
 1167505:                     r11[0] = r34;
 1167506:                     r15 = r32.bind(r2)(r15, r11);
 1167507:                     r11 = new Array(4);
 1167508:                     r11[0] = r15;
 1167509:                     r52 = r50.jsx;
 1167510:                     r34 = _closure0_slot10;
 1167511:                     r32 = r34.InfoLink;
 1167512:                     r15 = {'style': null, 'link': 'https://github.com/tszheichoi/awesome-sensor-logger/blob/main/QUESTIONNAIRE.md', 'text': 'Learn About Questionnaires'};
 1167513:                     r53 = {'marginBottom': 15};
 1167514:                     r15[0] = r53;
 1167515:                     r15 = r52.bind(r2)(r32, r15);
 1167516:                     r11[1] = r15;
 1167517:                     r32 = r51.map;
 1167518:                     r15 = function(a0, a1) { // Environment: r23
 1167519:                         r5 = a1;
 1167520:                         r3 = _closure0_slot19;
 1167521:                         r4 = r3.jsx;
 1167522:                         r3 = _closure0_slot46;
 1167523:                         r2 = {'index': null, 'questionnaire': null, 'setQuestionnaire': null, 'accentColor': null};
 1167524:                         r2[0] = r5;
 1167525:                         r6 = _closure1_slot24;
 1167526:                         r2[1] = r6;
 1167527:                         r6 = _closure1_slot14;
 1167528:                         r2[2] = r6;
 1167529:                         r1 = _closure1_slot3;
 1167530:                         r2[3] = r1;
 1167531:                         r1 = r5.toString;
~~~

#### Source line 1167523 — onChange (source line 1167455)

~~~text
 1167513:                     r53 = {'marginBottom': 15};
 1167514:                     r15[0] = r53;
 1167515:                     r15 = r52.bind(r2)(r32, r15);
 1167516:                     r11[1] = r15;
 1167517:                     r32 = r51.map;
 1167518:                     r15 = function(a0, a1) { // Environment: r23
 1167519:                         r5 = a1;
 1167520:                         r3 = _closure0_slot19;
 1167521:                         r4 = r3.jsx;
 1167522:                         r3 = _closure0_slot46;
 1167523:                         r2 = {'index': null, 'questionnaire': null, 'setQuestionnaire': null, 'accentColor': null};
 1167524:                         r2[0] = r5;
 1167525:                         r6 = _closure1_slot24;
 1167526:                         r2[1] = r6;
 1167527:                         r6 = _closure1_slot14;
 1167528:                         r2[2] = r6;
 1167529:                         r1 = _closure1_slot3;
 1167530:                         r2[3] = r1;
 1167531:                         r1 = r5.toString;
 1167532:                         r1 = r1.bind(r5)();
 1167533:                         r0 = undefined;
 1167534:                         r1 = r4.bind(r0)(r3, r2, r1);
 1167535:                         return r1;
 1167536:                     };
 1167537:                     r15 = r32.bind(r51)(r15);
 1167538:                     r11[2] = r15;
 1167539:                     r32 = r50.jsx;
 1167540:                     r15 = r12.View;
 1167541:                     r12 = {'style': null, 'children': null};
 1167542:                     r51 = {'marginLeft': 'auto', 'marginBottom': 5};
~~~

#### Source line 1168863 — questionnaireNag (source line 1168858)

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
 1168870:                 r13 = a0;
 1168871:                 r14 = undefined;
 1168872:                 r2 = r15[r7](r14, r13, r12, r11, r10, r9, r8);
 1168873:                 return r0;
 1168874:             };
 1168875:             var _closure0_slot44 = r7;
 1168876:             r7 = function(a0, a1, a2) { // Original name: validateQuestionnaire, environment: r3
 1168877:                 _fun18631: for(var _fun18631_ip = 0; ; ) switch(_fun18631_ip) {
 1168878: case 0:
 1168879:                     r5 = a0;
 1168880:                     var _closure1_slot0 = r5;
 1168881:                     r4 = a1;
 1168882:                     r0 = undefined;
~~~

#### Source line 1168876 — validateQuestionnaire (source line 1168876)

~~~text
 1168866:                     r0 = undefined;
 1168867:                     return r0;
 1168868:                 };
 1168869:                 r12 = a1;
 1168870:                 r13 = a0;
 1168871:                 r14 = undefined;
 1168872:                 r2 = r15[r7](r14, r13, r12, r11, r10, r9, r8);
 1168873:                 return r0;
 1168874:             };
 1168875:             var _closure0_slot44 = r7;
 1168876:             r7 = function(a0, a1, a2) { // Original name: validateQuestionnaire, environment: r3
 1168877:                 _fun18631: for(var _fun18631_ip = 0; ; ) switch(_fun18631_ip) {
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
 1168895:                     if(!(r7 !== r6)) { _fun18631_ip = 72; continue _fun18631 }
~~~

#### Source line 1169123 — QuestionnaireInput (source line 1169123)

~~~text
 1169113:                     return r2;
 1169114: case 224:
 1169115:                     r3 = a2;
 1169116:                     r2 = _closure0_slot44;
 1169117:                     r1 = 0;
 1169118:                     r1 = r2.bind(r1)(r4, r3);
 1169119:                     return r0;
 1169120:                 }
 1169121:             };
 1169122:             var _closure0_slot45 = r7;
 1169123:             r7 = function(a0) { // Original name: QuestionnaireInput, environment: r3
 1169124:                 _fun18632: for(var _fun18632_ip = 0; ; ) switch(_fun18632_ip) {
 1169125: case 0:
 1169126:                     r6 = a0;
 1169127:                     r26 = r6.index;
 1169128:                     var _closure1_slot0 = r26;
 1169129:                     r25 = r6.questionnaire;
 1169130:                     var _closure1_slot1 = r25;
 1169131:                     r7 = r6.setQuestionnaire;
 1169132:                     var _closure1_slot2 = r7;
 1169133:                     r29 = r6.accentColor;
 1169134:                     r23 = {'accentColor': null, 'style': null};
 1169135:                     r23[0] = r29;
 1169136:                     r6 = {'marginBottom': 5};
 1169137:                     r23[1] = r6;
 1169138:                     r22 = _closure0_slot19;
 1169139:                     r8 = r22.jsxs;
 1169140:                     r21 = _closure0_slot4;
 1169141:                     r7 = r21.View;
 1169142:                     r6 = {'style': null, 'children': null};
~~~

#### Source line 1169131 — QuestionnaireInput (source line 1169123)

~~~text
 1169121:             };
 1169122:             var _closure0_slot45 = r7;
 1169123:             r7 = function(a0) { // Original name: QuestionnaireInput, environment: r3
 1169124:                 _fun18632: for(var _fun18632_ip = 0; ; ) switch(_fun18632_ip) {
 1169125: case 0:
 1169126:                     r6 = a0;
 1169127:                     r26 = r6.index;
 1169128:                     var _closure1_slot0 = r26;
 1169129:                     r25 = r6.questionnaire;
 1169130:                     var _closure1_slot1 = r25;
 1169131:                     r7 = r6.setQuestionnaire;
 1169132:                     var _closure1_slot2 = r7;
 1169133:                     r29 = r6.accentColor;
 1169134:                     r23 = {'accentColor': null, 'style': null};
 1169135:                     r23[0] = r29;
 1169136:                     r6 = {'marginBottom': 5};
 1169137:                     r23[1] = r6;
 1169138:                     r22 = _closure0_slot19;
 1169139:                     r8 = r22.jsxs;
 1169140:                     r21 = _closure0_slot4;
 1169141:                     r7 = r21.View;
 1169142:                     r6 = {'style': null, 'children': null};
 1169143:                     r9 = {'borderWidth': 1, 'borderColor': null, 'borderRadius': 5, 'marginBottom': 10};
 1169144:                     r28 = _closure0_slot5;
 1169145:                     r10 = r28.default;
 1169146:                     r10 = r10.grey3;
 1169147:                     r9[1] = r10;
 1169148:                     r6[0] = r9;
 1169149:                     r11 = r22.jsxs;
 1169150:                     r10 = r21.View;
~~~

#### Source line 1172353 — get (source line 1172175)

~~~text
 1172343:             r5[2] = r6;
 1172344:             r4[4] = r5;
 1172345:             r5 = {'title': 'Study Participants', 'icon': 'people', 'data': null};
 1172346:             r6 = ['studyParticipants'];
 1172347:             r5[2] = r6;
 1172348:             r4[5] = r5;
 1172349:             r5 = {'title': 'Duration', 'icon': 'time', 'data': null};
 1172350:             r6 = ['duration'];
 1172351:             r5[2] = r6;
 1172352:             r4[6] = r5;
 1172353:             r5 = {'title': 'Questionnaire', 'icon': 'folder', 'data': null, 'collapsible': true, 'badge': null};
 1172354:             r6 = ['participantQuestionnaire'];
 1172355:             r5[2] = r6;
 1172356:             r6 = function(a0) { // Original name: badge
 1172357:                 _fun18648: for(var _fun18648_ip = 0; ; ) switch(_fun18648_ip) {
 1172358: case 0:
 1172359:                     r1 = a0;
 1172360:                     r2 = r1.questionnaire;
 1172361:                     r0 = null;
 1172362:                     r0 = r2 == r0;
 1172363:                     r1 = undefined;
 1172364:                     if(r0) { _fun18648_ip = 25; continue _fun18648 }
 1172365: case 20:
 1172366:                     r1 = r2.length;
 1172367: case 25:
 1172368:                     return r1;
 1172369:                 }
 1172370:             };
 1172371:             r5[4] = r6;
 1172372:             r4[7] = r5;
~~~

#### Source line 1172354 — get (source line 1172175)

~~~text
 1172344:             r4[4] = r5;
 1172345:             r5 = {'title': 'Study Participants', 'icon': 'people', 'data': null};
 1172346:             r6 = ['studyParticipants'];
 1172347:             r5[2] = r6;
 1172348:             r4[5] = r5;
 1172349:             r5 = {'title': 'Duration', 'icon': 'time', 'data': null};
 1172350:             r6 = ['duration'];
 1172351:             r5[2] = r6;
 1172352:             r4[6] = r5;
 1172353:             r5 = {'title': 'Questionnaire', 'icon': 'folder', 'data': null, 'collapsible': true, 'badge': null};
 1172354:             r6 = ['participantQuestionnaire'];
 1172355:             r5[2] = r6;
 1172356:             r6 = function(a0) { // Original name: badge
 1172357:                 _fun18648: for(var _fun18648_ip = 0; ; ) switch(_fun18648_ip) {
 1172358: case 0:
 1172359:                     r1 = a0;
 1172360:                     r2 = r1.questionnaire;
 1172361:                     r0 = null;
 1172362:                     r0 = r2 == r0;
 1172363:                     r1 = undefined;
 1172364:                     if(r0) { _fun18648_ip = 25; continue _fun18648 }
 1172365: case 20:
 1172366:                     r1 = r2.length;
 1172367: case 25:
 1172368:                     return r1;
 1172369:                 }
 1172370:             };
 1172371:             r5[4] = r6;
 1172372:             r4[7] = r5;
 1172373:             r5 = {'title': 'Webhooks', 'icon': 'paper-plane', 'data': null, 'collapsible': true, 'badge': null};
~~~

#### Source line 1377449 — StudyMetadataView (source line 1377429)

~~~text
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
~~~

#### Source line 1433781 — get (source line 1433511)

~~~text
 1433771:             r5 = {'title': 'New Languages', 'description': 'Sensor Logger is now available in Vietnamese, Turkish and Indonesian.', 'icon': 'language'};
 1433772:             r3[2] = r5;
 1433773:             r1[3] = r3;
 1433774:             r4[17] = r1;
 1433775:             r1 = {'version': '1.54', 'date': 'February 2026', 'description': 'A third February update! Improvements to Studies, reliability improvements to Bluetooth, and image streaming.', 'data': null};
 1433776:             r3 = new Array(4);
 1433777:             r5 = {'title': 'Image Streaming', 'description': 'Both MQTT and HTTP Push now support streaming encoded images in real-time', 'icon': 'cloud-upload'};
 1433778:             r3[0] = r5;
 1433779:             r5 = {'title': 'Cloud Dashboard', 'description': 'Refreshed Sensor Logger Cloud dashboard for Studies with UX enhancements, including tracking downloaded recordings.', 'icon': 'cloud'};
 1433780:             r3[1] = r5;
 1433781:             r5 = {'title': 'Study Improvements', 'description': "Investigators can now edit an existing Study's settings directly from the Manage menu. Questionnaires also support a new multi-select question type.", 'icon': 'pencil'};
 1433782:             r3[2] = r5;
 1433783:             r5 = {'title': 'Bluetooth Reliability', 'description': 'BLE scanning now recovers when interrupted, and connected devices will reconnect if they drop.', 'icon': 'bluetooth'};
 1433784:             r3[3] = r5;
 1433785:             r1[3] = r3;
 1433786:             r4[18] = r1;
 1433787:             r1 = {'version': '1.53', 'date': 'February 2026', 'description': 'Hello. Hola. Bonjour. Hallo. Ciao. Olá. こんにちは. 你好. 안녕하세요.', 'data': null};
 1433788:             r3 = new Array(4);
 1433789:             r5 = {'title': 'Translations', 'description': 'Now available in multiple languages! Change language under About. Volunteer translators welcome!', 'icon': 'language'};
 1433790:             r3[0] = r5;
 1433791:             r5 = {'title': 'Camera Enhancements', 'description': 'Precise video timestamps for aligning video with other sensors. Set Wide, Ultra Wide & Telephoto preferences.', 'icon': 'camera'};
 1433792:             r3[1] = r5;
 1433793:             r5 = {'title': 'Improved Visualisations', 'description': 'Plots now show more data, and you can customize inline previews.', 'icon': 'eye'};
 1433794:             r3[2] = r5;
 1433795:             r5 = {'title': 'Export Improvements', 'description': 'Tags are now included in all export formats. Metadata now includes platform version.', 'icon': 'documents'};
 1433796:             r3[3] = r5;
 1433797:             r1[3] = r3;
 1433798:             r4[19] = r1;
 1433799:             r1 = {'version': '1.52', 'date': 'February 2026', 'description': 'Smarter studies, snappier snaps, and watch transfers information.', 'data': null};
 1433800:             r3 = new Array(3);
~~~

#### Source line 1450610 — ?anon_0_next (source line 1450451)

~~~text
 1450600:                                     _closure2_slot2 = r7;
 1450601:                                     r2 = r7;
 1450602:                                     _closure2_slot1 = r7;
 1450603: case 370: // try_end3
 1450604:                                     r7 = {'value': null, 'done': false};
 1450605:                                     r7[0] = r8;
 1450606:                                     return r7;
 1450607: case 382: // try_start_4
 1450608:                                     r9 = _closure1_slot0;
 1450609:                                     r8 = r9.navigate;
 1450610:                                     r7 = {'fromScreen': null, 'type': 'Recording End', 'text': 'The study investigator has requested additional optional information. You may leave these blank.', 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': false, 'action': null};
 1450611:                                     r11 = _closure1_slot29;
 1450612:                                     r13 = r11.i18n;
 1450613:                                     r12 = r13.t;
 1450614:                                     r11 = 'screenTitle.logger';
 1450615:                                     r11 = r12.bind(r13)(r11);
 1450616:                                     r7[0] = r11;
 1450617:                                     r10 = r10.questionnaire;
 1450618:                                     r7[3] = r10;
 1450619:                                     r7[5] = r5;
 1450620:                                     r5 = 'Questionnaire';
 1450621:                                     r5 = r8.bind(r9)(r5, r7);
 1450622:                                     r2 = r6;
 1450623:                                     _closure2_slot1 = r6;
 1450624: case 464: // try_end4
 1450625:                                     r5 = {'value': undefined, 'done': true};
 1450626:                                     return r5;
 1450627: case 472: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1450628:                                     CatchBlockStart(arg_register=5);
 1450629:                                     r2 = r6;
~~~

#### Source line 1450620 — ?anon_0_next (source line 1450451)

~~~text
 1450610:                                     r7 = {'fromScreen': null, 'type': 'Recording End', 'text': 'The study investigator has requested additional optional information. You may leave these blank.', 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': false, 'action': null};
 1450611:                                     r11 = _closure1_slot29;
 1450612:                                     r13 = r11.i18n;
 1450613:                                     r12 = r13.t;
 1450614:                                     r11 = 'screenTitle.logger';
 1450615:                                     r11 = r12.bind(r13)(r11);
 1450616:                                     r7[0] = r11;
 1450617:                                     r10 = r10.questionnaire;
 1450618:                                     r7[3] = r10;
 1450619:                                     r7[5] = r5;
 1450620:                                     r5 = 'Questionnaire';
 1450621:                                     r5 = r8.bind(r9)(r5, r7);
 1450622:                                     r2 = r6;
 1450623:                                     _closure2_slot1 = r6;
 1450624: case 464: // try_end4
 1450625:                                     r5 = {'value': undefined, 'done': true};
 1450626:                                     return r5;
 1450627: case 472: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1450628:                                     CatchBlockStart(arg_register=5);
 1450629:                                     r2 = r6;
 1450630:                                     _closure2_slot1 = r6;
 1450631:                                     throw r5;
 1450632: case 483:
 1450633:                                     r5 = 1;
 1450634:                                     if(!(r3 !== r5)) { _fun38134_ip = 514; continue _fun38134 }
 1450635: case 490:
 1450636:                                     if(!(r3 !== r4)) { _fun38134_ip = 502; continue _fun38134 }
 1450637: case 494:
 1450638:                                     r3 = {'value': undefined, 'done': true};
 1450639:                                     return r3;
~~~

#### Source line 1476984 — get (source line 1476599)

~~~text
 1476974:             r11 = r11.bind(r8)(r1, r10);
 1476975:             r9[1] = r11;
 1476976:             r11 = r7.HermesInternal;
 1476977:             r11 = r11.concat;
 1476978:             r11 = r11.bind(r8)(r2, r10);
 1476979:             r9[2] = r11;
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
~~~

#### Source line 1523392 — QuestionnaireScreen (source line 1523392)

~~~text
 1523382:     r3 = r8.bind(r2)(r3, r7, r6);
 1523383:     r8 = r0.__d;
 1523384:     r7 = 3118;
 1523385:     r6 = [53, 2922, 295, 1563, 615, 2403, 230];
 1523386:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1523387:         _fun3125: for(var _fun3125_ip = 0; ; ) switch(_fun3125_ip) {
 1523388: case 0:
 1523389:             r3 = a1;
 1523390:             r8 = a5;
 1523391:             r1 = a6;
 1523392:             r4 = function(a0) { // Original name: QuestionnaireScreen, environment: r2
 1523393:                 _fun22606: for(var _fun22606_ip = 0; ; ) switch(_fun22606_ip) {
 1523394: case 0:
 1523395:                     r4 = a0;
 1523396:                     r3 = r4.route;
 1523397:                     r12 = r4.navigation;
 1523398:                     var _closure1_slot0 = r12;
 1523399:                     r0 = undefined;
 1523400:                     var _closure1_slot1 = r0;
 1523401:                     var _closure1_slot2 = r0;
 1523402:                     r3 = r3.params;
 1523403:                     r13 = r3.text;
 1523404:                     r10 = r3.initialMetadata;
 1523405:                     r8 = r3.action;
 1523406:                     r11 = r3.type;
 1523407:                     r9 = r3.showReadOnlyStudyQuestionnaire;
 1523408:                     r7 = r3.cancelAction;
 1523409:                     _closure1_slot1 = r7;
 1523410:                     r3 = _closure0_slot3;
 1523411:                     r4 = r3.useStore;
~~~

#### Source line 1523407 — QuestionnaireScreen (source line 1523392)

~~~text
 1523397:                     r12 = r4.navigation;
 1523398:                     var _closure1_slot0 = r12;
 1523399:                     r0 = undefined;
 1523400:                     var _closure1_slot1 = r0;
 1523401:                     var _closure1_slot2 = r0;
 1523402:                     r3 = r3.params;
 1523403:                     r13 = r3.text;
 1523404:                     r10 = r3.initialMetadata;
 1523405:                     r8 = r3.action;
 1523406:                     r11 = r3.type;
 1523407:                     r9 = r3.showReadOnlyStudyQuestionnaire;
 1523408:                     r7 = r3.cancelAction;
 1523409:                     _closure1_slot1 = r7;
 1523410:                     r3 = _closure0_slot3;
 1523411:                     r4 = r3.useStore;
 1523412:                     r14 = r4.bind(r0)();
 1523413:                     r4 = r14;
 1523414:                     r6 = r4[Symbol.iterator];
 1523415:                     r4 = r6().next;
 1523416:                     r14 = r4().value;
 1523417:                     r4 = r6;
 1523418:                     r1 = r4 === r0;
 1523419:                     r4 = undefined;
 1523420:                     if(r1) { _fun22606_ip = 116; continue _fun22606 }
 1523421: case 113:
 1523422:                     r4 = r14;
 1523423: case 116:
 1523424:                     if(r1) { _fun22606_ip = 122; continue _fun22606 }
 1523425: case 119:
 1523426:                     r6.return();
~~~

#### Source line 1523504 — QuestionnaireScreen (source line 1523392)

~~~text
 1523494:                     r15 = r15.default;
 1523495:                     r15 = r15.white;
 1523496:                     r7[1] = r15;
 1523497:                     r17 = r7;
 1523498:                     r16 = r14;
 1523499:                     r14 = copyDataProperties(r18, r17);
 1523500:                     r2[0] = r7;
 1523501:                     r7 = r6.jsx;
 1523502:                     r5 = _closure0_slot1;
 1523503:                     r6 = r5.StudyMetadataView;
 1523504:                     r5 = {'text': null, 'navigation': null, 'askedType': null, 'isEditable': true, 'initialMetadata': null, 'showReadOnlyStudyQuestionnaire': null, 'action': null};
 1523505:                     r5[0] = r13;
 1523506:                     r5[1] = r12;
 1523507:                     r5[2] = r11;
 1523508:                     r5[4] = r10;
 1523509:                     r5[5] = r9;
 1523510:                     r5[6] = r8;
 1523511:                     r5 = r7.bind(r0)(r6, r5);
 1523512:                     r2[1] = r5;
 1523513:                     r2 = r4.bind(r0)(r3, r2);
 1523514:                     return r2;
 1523515:                 }
 1523516:             };
 1523517:             var _closure0_slot7 = r4;
 1523518:             r4 = global;
 1523519:             r9 = r4.Object;
 1523520:             r7 = r9.defineProperty;
 1523521:             r6 = '__esModule';
 1523522:             r5 = {'value': true};
 1523523:             r5 = r7.bind(r9)(r8, r6, r5);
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

