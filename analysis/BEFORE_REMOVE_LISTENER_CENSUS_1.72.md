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

