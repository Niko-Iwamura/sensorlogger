# Sensor Logger Android 1.72 — Keep Awake / Proximity Lock caller trace

**Target:** original Android Sensor Logger 1.72 only.
**Evidence:** complete reconstructed Hermes pseudo-source, HBC function index, decompiler diagnostics, and raw Hermes assembly census.
**Caution:** pseudo-source is reconstructed output, not original JavaScript. Closure slot IDs are local to their environment. A textual reference census is not, by itself, proof of a runtime call edge.

- Pseudo-source lines scanned: 1,552,155
- Source target: 1.72 only; no 1.71 comparison is required.

## 1. Whole-bundle reference census

The counts below include definitions, closure accesses, comments and string references. Use the source windows and function ownership markers before treating a hit as a call.

### keepAwakeOn — 28 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 565,341 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubti |
| 565,622 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra |
| 565,907 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备 |
| 566,190 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置 |
| 566,473 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', |
| 566,754 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName' |
| 567,037 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui sur le bouton "Terminer l\'enregistrement" pour éviter les entrées accidentelles. |
| 567,320 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gravação" para evitar entradas acidentais.', 'smartName': 'Nome Inteligente', 'smar |
| 567,605 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartName': '스마트 이름', 'smartNameSubtitle': '위치 센서가 활성화된 경우 위치를 기반으로 녹화에 자동으로 이름을 지정합니다.', 'kee |
| 567,888 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्डिंग समाप्त करें" बटन टैप करते समय एक संवाद प्रदर्शित करता है।', 'smartName': 'स्मार्ट  |
| 568,171 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc ghi" để ngăn thao tác nhầm.', 'smartName': 'Đặt tên thông minh', 'smartNameSubtitle':  |
| 568,454 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir" düğmesine dokunulduğunda bir iletişim kutusu görüntüler.', 'smartName': 'Akıllı Ad', |
| 568,737 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Konfirmasi Sebelum Mengakhiri', 'confirmBeforeEndingSubtitle': 'Menampilkan dialog saat mengetuk tombol "Akhiri Rekaman" untuk mencegah input yang tidak disengaja.', 'smartName': 'Nama Pinta |
| 1,173,885 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r2 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,173,890 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r2 = 'settings.recordingMechanism.keepAwakeOnDim'; |
| 1,173,895 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r1 = 'settings.recordingMechanism.keepAwakeOnBlack'; |
| 1,173,911 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r2 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,173,916 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r2 = 'settings.recordingMechanism.keepAwakeOnDim'; |
| 1,173,921 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r1 = 'settings.recordingMechanism.keepAwakeOnBlack'; |
| 1,174,021 | line 1174011: r2 = function() { // Original name: getOnOffOptions, environment: r3 | r1 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,186,940 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r5 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,186,946 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r5 = 'settings.recordingMechanism.keepAwakeOnDim'; |
| 1,186,952 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r1 = 'settings.recordingMechanism.keepAwakeOnBlack'; |
| 1,186,992 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r0 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,187,004 | line 1186997: r12 = function(a0) { // Original name: setValue, environment: r12 | r4 = 'settings.recordingMechanism.keepAwakeOn'; |
| 1,440,056 | line 1440056: r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6 | r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6 |
| 1,440,062 | line 1440062: r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2 | r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2 |
| 1,440,069 | line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 | r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 |

### keepAwakeOff — 19 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 565,341 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubti |
| 565,622 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra |
| 565,907 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备 |
| 566,190 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置 |
| 566,473 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', |
| 566,754 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName' |
| 567,037 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui sur le bouton "Terminer l\'enregistrement" pour éviter les entrées accidentelles. |
| 567,320 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gravação" para evitar entradas acidentais.', 'smartName': 'Nome Inteligente', 'smar |
| 567,605 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartName': '스마트 이름', 'smartNameSubtitle': '위치 센서가 활성화된 경우 위치를 기반으로 녹화에 자동으로 이름을 지정합니다.', 'kee |
| 567,888 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्डिंग समाप्त करें" बटन टैप करते समय एक संवाद प्रदर्शित करता है।', 'smartName': 'स्मार्ट  |
| 568,171 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc ghi" để ngăn thao tác nhầm.', 'smartName': 'Đặt tên thông minh', 'smartNameSubtitle':  |
| 568,454 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir" düğmesine dokunulduğunda bir iletişim kutusu görüntüler.', 'smartName': 'Akıllı Ad', |
| 568,737 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Konfirmasi Sebelum Mengakhiri', 'confirmBeforeEndingSubtitle': 'Menampilkan dialog saat mengetuk tombol "Akhiri Rekaman" untuk mencegah input yang tidak disengaja.', 'smartName': 'Nama Pinta |
| 1,173,879 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r0 = 'settings.recordingMechanism.keepAwakeOff'; |
| 1,173,906 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r2 = 'settings.recordingMechanism.keepAwakeOff'; |
| 1,174,015 | line 1174011: r2 = function() { // Original name: getOnOffOptions, environment: r3 | r0 = 'settings.recordingMechanism.keepAwakeOff'; |
| 1,186,934 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r5 = 'settings.recordingMechanism.keepAwakeOff'; |
| 1,186,988 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r0 = 'settings.recordingMechanism.keepAwakeOff'; |
| 1,440,172 | line 1440172: r7 = function(a0) { // Original name: keepAwakeOff, environment: r6 | r7 = function(a0) { // Original name: keepAwakeOff, environment: r6 |

### _closure0_slot131 — 28 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 65,052 | line 64976: r3 = function(a0) { // Original name: refreshCache, environment: r1 | r10 = _closure0_slot131; |
| 70,998 | no nearby Original name marker | r22 = _closure0_slot131; |
| 91,814 | line 91807: r13 = function() { // Original name: updateRefresh, environment: r1 | var _closure0_slot131 = r38; |
| 95,697 | line 95264: r5 = function(a0, a1) { // Original name: batchedUpdatesImpl, environment: r1 | r8 = _closure0_slot131; |
| 289,349 | line 289348: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 289,360 | line 289359: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 291,425 | line 291240: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot131 = r4; |
| 314,680 | line 314679: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 321,079 | line 320809: r1 = function() { // Original name: get, environment: r2 | var _closure0_slot131 = r1; |
| 385,784 | line 385783: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 385,795 | line 385794: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 387,475 | line 387290: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot131 = r4; |
| 416,087 | no nearby Original name marker | var _closure0_slot131 = r1; |
| 417,309 | line 417301: r4 = function() { // Original name: fontObserver | r5 = _closure0_slot131; |
| 542,085 | line 542084: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot131; |
| 546,947 | line 546900: r8 = function(a0, a1) { // Original name: ne | var _closure0_slot131 = r4; |
| 724,379 | line 724349: r3 = function(a0) { // Original name: d, environment: r0 | r4 = _closure0_slot131; |
| 724,452 | line 724349: r3 = function(a0) { // Original name: d, environment: r0 | r4 = _closure0_slot131; |
| 725,136 | line 725069: r25 = function(a0, a1) { // Original name: Rr, environment: r28 | r9 = _closure0_slot131; |
| 725,367 | line 725159: r25 = function(a0, a1) { // Original name: Wr, environment: r28 | var _closure0_slot131 = r25; |
| 730,172 | line 729873: r25 = function(a0, a1, a2, a3, a4) { // Original name: nn, environment: r28 | r25 = _closure0_slot131; |
| 730,179 | line 729873: r25 = function(a0, a1, a2, a3, a4) { // Original name: nn, environment: r28 | r24 = _closure0_slot131; |
| 868,976 | line 868838: r31 = function(a0) { // Original name: update_pending_count, environment: r28 | r4 = _closure0_slot131; |
| 1,417,794 | line 1417691: r10 = function(a0) { // Original name: Deflate$1, environment: r2 | r11 = _closure0_slot131; |
| 1,426,924 | line 1426860: r16 = function(a0, a1) { // Original name: utf8border, environment: r2 | var _closure0_slot131 = r14; |
| 1,426,975 | line 1426860: r16 = function(a0, a1) { // Original name: utf8border, environment: r2 | r3 = _closure0_slot131; |
| 1,439,716 | line 1439661: r7 = function(a0, a1, a2, a3) { // Original name: mqttPushData, environment: r6 | r11 = _closure0_slot131; |
| 1,440,055 | line 1440037: r7 = function() { // Original name: disconnectMqtt, environment: r6 | var _closure0_slot131 = r7; |

### _closure0_slot144 — 81 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 61,100 | line 61000: r3 = function(a0) { // Original name: ensureRootIsScheduled, environment: r1 | r4 = _closure0_slot144; |
| 61,103 | line 61000: r3 = function(a0) { // Original name: ensureRootIsScheduled, environment: r1 | _closure0_slot144 = r0; |
| 61,347 | line 61285: r3 = function() { // Original name: processRootScheduleInImmediateTask, environment: r1 | r5 = _closure0_slot144; |
| 61,350 | line 61285: r3 = function() { // Original name: processRootScheduleInImmediateTask, environment: r1 | _closure0_slot144 = r0; |
| 65,275 | line 65272: r3 = function(a0, a1, a2, a3) { // Original name: dispatchOptimisticSetState, environment: r1 | r3 = _closure0_slot144; |
| 65,295 | line 65272: r3 = function(a0, a1, a2, a3) { // Original name: dispatchOptimisticSetState, environment: r1 | _closure0_slot144 = r4; |
| 78,377 | line 78322: r3 = function(a0) { // Original name: requestUpdateLane, environment: r1 | r4 = _closure0_slot144; |
| 78,395 | line 78322: r3 = function(a0) { // Original name: requestUpdateLane, environment: r1 | _closure0_slot144 = r5; |
| 91,828 | line 91807: r13 = function() { // Original name: updateRefresh, environment: r1 | var _closure0_slot144 = r7; |
| 91,865 | line 91807: r13 = function() { // Original name: updateRefresh, environment: r1 | r7 = _closure0_slot144; |
| 91,884 | line 91807: r13 = function() { // Original name: updateRefresh, environment: r1 | _closure0_slot144 = r6; |
| 289,976 | line 289975: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 289,987 | line 289986: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 289,998 | line 289997: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,009 | line 290008: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,020 | line 290019: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,031 | line 290030: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,042 | line 290041: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,053 | line 290052: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,064 | line 290063: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,075 | line 290074: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 290,086 | line 290085: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 291,464 | line 291240: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot144 = r4; |
| 314,810 | line 314809: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 321,105 | line 320809: r1 = function() { // Original name: get, environment: r2 | var _closure0_slot144 = r1; |
| 386,411 | line 386410: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,422 | line 386421: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,433 | line 386432: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,444 | line 386443: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,455 | line 386454: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,466 | line 386465: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,477 | line 386476: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,488 | line 386487: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,499 | line 386498: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,510 | line 386509: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 386,521 | line 386520: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 387,514 | line 387290: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot144 = r4; |
| 418,005 | line 417986: r1 = function(a0) { // Original name: wrappedCanvasMutationEmit, environment: r4 | r6 = _closure0_slot144; |
| 430,123 | line 430118: r8 = function(a0) { // Original name: trackStylesheetInLinkElement | var _closure0_slot144 = r7; |
| 542,215 | line 542214: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot144; |
| 547,038 | line 546957: r8 = function(a0, a1) { // Original name: or | var _closure0_slot144 = r6; |
| 726,893 | line 726818: r25 = function(a0) { // Original name: gt, environment: r28 | var _closure0_slot144 = r25; |
| 729,778 | line 729749: r25 = function(a0) { // Original name: Qa, environment: r28 | r6 = _closure0_slot144; |
| 733,479 | line 733428: r7 = function() { // Original name: a, environment: r6 | r7 = _closure0_slot144; |
| 741,803 | no nearby Original name marker | r10 = _closure0_slot144; |
| 742,319 | line 742103: r25 = function(a0, a1) { // Original name: yl, environment: r28 | r10 = _closure0_slot144; |
| 745,350 | line 745166: r7 = function() { // Original name: d, environment: r11 | r8 = _closure0_slot144; |
| 745,374 | line 745166: r7 = function() { // Original name: d, environment: r11 | r8 = _closure0_slot144; |
| 753,421 | line 753386: r5 = function(a0) { // Original name: r, environment: r3 | r10 = _closure0_slot144; |
| 753,445 | line 753386: r5 = function(a0) { // Original name: r, environment: r3 | r10 = _closure0_slot144; |
| 756,845 | no nearby Original name marker | r17 = _closure0_slot144; |
| 762,654 | line 762651: r9 = function(a0) { // Original name: A, environment: r12 | r14 = _closure0_slot144; |
| 773,058 | line 772814: r6 = function(a0, a1) { // Original name: a, environment: r2 | r12 = _closure0_slot144; |
| 775,172 | line 775109: r7 = function() { // Original name: t, environment: r9 | r11 = _closure0_slot144; |
| 777,247 | line 776976: r12 = function() { // Original name: t, environment: r12 | r16 = _closure0_slot144; |
| 779,523 | line 779123: r1 = function* () { // Original name: ?anon_2__loop6, environment: r1 | r15 = _closure0_slot144; |
| 781,980 | line 781887: r14 = function(a0, a1) { // Original name: onButtonAction, environment: r13 | r16 = _closure0_slot144; |
| 788,583 | no nearby Original name marker | r12 = _closure0_slot144; |
| 792,937 | line 792669: r7 = function() { // Original name: p, environment: r10 | r11 = _closure0_slot144; |
| 793,689 | no nearby Original name marker | r8 = _closure0_slot144; |
| 796,439 | line 796285: r7 = function() { // Original name: get message, environment: r7 | r8 = _closure0_slot144; |
| 802,545 | line 802407: r1 = function* (a0) { // Original name: ?anon_0_g, environment: r1 | r14 = _closure0_slot144; |
| 804,342 | line 804045: r7 = function() { // Original name: t, environment: r14 | r10 = _closure0_slot144; |
| 805,486 | line 805315: r6 = function() { // Original name: t, environment: r12 | r9 = _closure0_slot144; |
| 819,441 | line 819070: r26 = function(a0, a1) { // Original name: Mv, environment: r28 | r7 = _closure0_slot144; |
| 824,607 | no nearby Original name marker | r13 = _closure0_slot144; |
| 825,542 | no nearby Original name marker | r12 = _closure0_slot144; |
| 827,104 | line 826877: r14 = function() { // Original name: get productChangeConfirmError, environment: r14 | r11 = _closure0_slot144; |
| 836,079 | no nearby Original name marker | r17 = _closure0_slot144; |
| 838,225 | line 837990: r23 = function() { // Original name: b, environment: r30 | r24 = _closure0_slot144; |
| 839,626 | line 839478: r1 = function* (a0) { // Original name: ?anon_0_n, environment: r1 | r7 = _closure0_slot144; |
| 839,953 | line 839793: r1 = function* (a0) { // Original name: ?anon_0_n, environment: r1 | r16 = _closure0_slot144; |
| 840,425 | line 840296: r6 = function(a0, a1) { // Original name: l | r7 = _closure0_slot144; |
| 847,600 | line 847564: r10 = function(a0) { // Original name: v, environment: r9 | r10 = _closure0_slot144; |
| 855,380 | line 855050: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r13 = _closure0_slot144; |
| 857,172 | line 856996: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r13 = _closure0_slot144; |
| 864,082 | line 863714: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_0_, environment: r1 | r10 = _closure0_slot144; |
| 1,427,150 | line 1427145: r14 = function(a0, a1) { // Original name: inflate_fast, environment: r2 | var _closure0_slot144 = r15; |
| 1,427,348 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r24 = _closure0_slot144; |
| 1,427,509 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r24 = _closure0_slot144; |
| 1,440,171 | line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 | var _closure0_slot144 = r7; |

### _closure0_slot143 — 33 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 61,127 | line 61123: r3 = function(a0, a1) { // Original name: flushSyncWorkAcrossRoots_impl, environment: r1 | r20 = _closure0_slot143; |
| 61,134 | line 61123: r3 = function(a0, a1) { // Original name: flushSyncWorkAcrossRoots_impl, environment: r1 | _closure0_slot143 = r17; |
| 61,278 | line 61123: r3 = function(a0, a1) { // Original name: flushSyncWorkAcrossRoots_impl, environment: r1 | _closure0_slot143 = r20; |
| 91,827 | line 91807: r13 = function() { // Original name: updateRefresh, environment: r1 | var _closure0_slot143 = r10; |
| 289,954 | line 289953: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 289,965 | line 289964: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 291,461 | line 291240: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot143 = r4; |
| 314,800 | line 314799: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 321,103 | line 320809: r1 = function() { // Original name: get, environment: r2 | var _closure0_slot143 = r1; |
| 386,389 | line 386388: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 386,400 | line 386399: r4 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 387,511 | line 387290: r7 = function() { // Original name: get, environment: r7 | var _closure0_slot143 = r4; |
| 418,143 | line 418107: r39 = function(a0) { // Original name: mutationCb, environment: r4 | r7 = _closure0_slot143; |
| 429,943 | line 429907: r8 = function() { // Original name: reset | var _closure0_slot143 = r7; |
| 542,205 | line 542204: r3 = function() { // Original name: get, environment: r2 | r0 = _closure0_slot143; |
| 547,037 | line 546957: r8 = function(a0, a1) { // Original name: or | var _closure0_slot143 = r3; |
| 726,817 | line 726803: r25 = function() { // Original name: pt, environment: r28 | var _closure0_slot143 = r25; |
| 727,827 | line 727691: r25 = function(a0) { // Original name: ta, environment: r28 | r16 = _closure0_slot143; |
| 1,427,148 | line 1427145: r14 = function(a0, a1) { // Original name: inflate_fast, environment: r2 | var _closure0_slot143 = r13; |
| 1,427,201 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r25 = _closure0_slot143; |
| 1,427,209 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r25 = _closure0_slot143; |
| 1,427,227 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r25 = _closure0_slot143; |
| 1,427,264 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r24 = _closure0_slot143; |
| 1,427,277 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r24 = _closure0_slot143; |
| 1,427,300 | line 1427184: r21 = function(a0, a1, a2, a3, a4, a5, a6, a7) { // Original name: inflate_table, environment: r2 | r24 = _closure0_slot143; |
| 1,438,794 | line 1438779: r5 = function(a0) { // Original name: bufferSensorDataForSparkline, environment: r6 | r5 = _closure0_slot143; |
| 1,440,096 | line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 | _closure0_slot143 = r8; |
| 1,440,181 | line 1440172: r7 = function(a0) { // Original name: keepAwakeOff, environment: r6 | _closure0_slot143 = r1; |
| 1,446,601 | line 1446436: r7 = function(a0) { // Original name: LoggerScreen, environment: r6 | r5 = _closure0_slot143; |
| 1,450,172 | line 1450169: r11 = function() { // Original name: handleUserInteraction, environment: r22 | r5 = _closure0_slot143; |
| 1,450,207 | line 1450169: r11 = function() { // Original name: handleUserInteraction, environment: r22 | r5 = _closure0_slot143; |
| 1,450,224 | line 1450169: r11 = function() { // Original name: handleUserInteraction, environment: r22 | r6 = _closure0_slot143; |
| 1,454,866 | line 1454800: r11 = function(a0) { // Original name: format | var _closure0_slot143 = r3; |

### setProximityLock — 8 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 531,198 | line 531198: r3 = function(a0) { // Original name: setProximityLock, environment: r4 | r3 = function(a0) { // Original name: setProximityLock, environment: r4 |
| 531,200 | line 531198: r3 = function(a0) { // Original name: setProximityLock, environment: r4 | r1 = r2.setProximityLock; |
| 531,205 | line 531198: r3 = function(a0) { // Original name: setProximityLock, environment: r4 | r7['setProximityLock'] = r3; |
| 571,641 | line 571641: r11 = function(a0, a1) { // Original name: setProximityLock | r11 = function(a0, a1) { // Original name: setProximityLock |
| 571,650 | line 571641: r11 = function(a0, a1) { // Original name: setProximityLock | r6['setProximityLock'] = r11; |
| 1,186,999 | line 1186997: r12 = function(a0) { // Original name: setValue, environment: r12 | r3 = r2.setProximityLock; |
| 1,440,093 | line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 | r7 = r7.setProximityLock; |
| 1,440,176 | line 1440172: r7 = function(a0) { // Original name: keepAwakeOff, environment: r6 | r3 = r3.setProximityLock; |

### getKeepAwake — 9 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 571,593 | line 571593: r11 = function(a0) { // Original name: getKeepAwake | r11 = function(a0) { // Original name: getKeepAwake |
| 571,611 | line 571593: r11 = function(a0) { // Original name: getKeepAwake | r6['getKeepAwake'] = r11; |
| 1,173,875 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 |
| 1,173,901 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 |
| 1,181,707 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getKeepAwake; |
| 1,441,359 | no nearby Original name marker | r61 = r60.getKeepAwake; |
| 1,444,381 | line 1444345: r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r1 | r13 = r10.getKeepAwake; |
| 1,447,222 | no nearby Original name marker | r0 = r3.getKeepAwake; |
| 1,534,289 | no nearby Original name marker | r14 = r14.getKeepAwake; |

### getProximityLock — 4 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 571,622 | line 571622: r11 = function(a0) { // Original name: getProximityLock | r11 = function(a0) { // Original name: getProximityLock |
| 571,640 | line 571622: r11 = function(a0) { // Original name: getProximityLock | r6['getProximityLock'] = r11; |
| 1,181,709 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getProximityLock; |
| 1,441,364 | no nearby Original name marker | r61 = r60.getProximityLock; |

### setKeepAwake — 5 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 571,612 | line 571612: r11 = function(a0, a1) { // Original name: setKeepAwake | r11 = function(a0, a1) { // Original name: setKeepAwake |
| 571,621 | line 571612: r11 = function(a0, a1) { // Original name: setKeepAwake | r6['setKeepAwake'] = r11; |
| 1,186,928 | line 1186926: r17 = function(a0) { // Original name: setValue, environment: r12 | r3 = r2.setKeepAwake; |
| 1,451,173 | line 1451171: r16 = function() { // Original name: onPress, environment: r4 | r3 = r1.setKeepAwake; |
| 1,534,623 | line 1534621: r31 = function() { // Original name: onButtonPress, environment: r31 | r4 = r2.setKeepAwake; |

### activateKeepAwakeAsync — 10 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 1,061,122 | line 1060967: r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1 | r12 = r8.activateKeepAwakeAsync; |
| 1,062,612 | line 1062473: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_exportRecordingToServer, environment: r1 | r12 = r11.activateKeepAwakeAsync; |
| 1,070,896 | line 1070896: r7 = async function() { // Original name: activateKeepAwakeAsync, environment: r2 | r7 = async function() { // Original name: activateKeepAwakeAsync, environment: r2 |
| 1,070,902 | line 1070902: r2 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1 | r2 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1 |
| 1,070,908 | line 1070908: r1 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1 | r1 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1 |
| 1,071,494 | line 1071482: r8 = function() { // Original name: activateKeepAwake, environment: r2 | r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.'; |
| 1,071,502 | line 1071482: r8 = function() { // Original name: activateKeepAwake, environment: r2 | r6['activateKeepAwakeAsync'] = r7; |
| 1,350,021 | line 1349848: r1 = function* () { // Original name: ?anon_0_startServer, environment: r1 | r19 = r19.activateKeepAwakeAsync; |
| 1,361,245 | line 1361137: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_uploadItem, environment: r1 | r24 = r24.activateKeepAwakeAsync; |
| 1,440,101 | line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1 | r7 = r7.activateKeepAwakeAsync; |

### deactivateKeepAwake — 13 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 1,060,995 | line 1060967: r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1 | r9 = r8.deactivateKeepAwake; |
| 1,062,507 | line 1062473: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_exportRecordingToServer, environment: r1 | r11 = r9.deactivateKeepAwake; |
| 1,071,056 | line 1071056: r5 = async function() { // Original name: deactivateKeepAwake, environment: r2 | r5 = async function() { // Original name: deactivateKeepAwake, environment: r2 |
| 1,071,062 | line 1071062: r2 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1 | r2 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1 |
| 1,071,068 | line 1071068: r1 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1 | r1 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1 |
| 1,071,503 | line 1071482: r8 = function() { // Original name: activateKeepAwake, environment: r2 | r6['deactivateKeepAwake'] = r5; |
| 1,348,895 | line 1348868: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r9 = r8.deactivateKeepAwake; |
| 1,349,059 | line 1349048: r5 = function() { // Original name: onStopped, environment: r3 | r4 = r4.deactivateKeepAwake; |
| 1,349,901 | line 1349848: r1 = function* () { // Original name: ?anon_0_startServer, environment: r1 | r19 = r19.deactivateKeepAwake; |
| 1,361,183 | line 1361137: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_uploadItem, environment: r1 | r24 = r24.deactivateKeepAwake; |
| 1,361,203 | line 1361137: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_uploadItem, environment: r1 | r24 = r24.deactivateKeepAwake; |
| 1,361,223 | line 1361137: r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_2_uploadItem, environment: r1 | r25 = r25.deactivateKeepAwake; |
| 1,440,196 | line 1440172: r7 = function(a0) { // Original name: keepAwakeOff, environment: r6 | r3 = r3.deactivateKeepAwake; |

### useKeepAwake — 2 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 1,071,356 | line 1071356: r8 = function(a0, a1) { // Original name: useKeepAwake, environment: r2 | r8 = function(a0, a1) { // Original name: useKeepAwake, environment: r2 |
| 1,071,481 | line 1071356: r8 = function(a0, a1) { // Original name: useKeepAwake, environment: r2 | r6['useKeepAwake'] = r8; |

### getKeepAwakeOptions — 1 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 1,173,875 | line 1173875: r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 | r2 = function() { // Original name: getKeepAwakeOptions, environment: r3 |

### getKeepAwakeValMap — 1 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 1,173,901 | line 1173901: r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 | r2 = function() { // Original name: getKeepAwakeValMap, environment: r3 |

### toggleRecording — 24 exact line hit(s)

| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |
|---:|---|---|
| 221,545 | line 221212: r5 = function(a0) { // Original name: onChange, environment: r6 | r3 = 'quickActions.toggleRecording'; |
| 221,550 | line 221212: r5 = function(a0) { // Original name: onChange, environment: r6 | r3 = 'quickActions.toggleRecordingSubtitle'; |
| 565,294 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problem |
| 565,577 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'toggleRecording': 'Alternar Grabación', 'toggleRecordingSubtitle': 'Iniciar o Finalizar', 'joinStudy': 'Unirse a Estudio', 'joinStudySubtitle': 'Con Código o QR', 'dontDeleteMe': '¡Espera! ¡No me borres!', 'proble |
| 565,860 | no nearby Original name marker | r1 = {'toggleRecording': '切换记录', 'toggleRecordingSubtitle': '开始或结束记录', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代码或二维码', 'dontDeleteMe': '等等！别删我！', 'problemsHelp': '有问题？我们能帮忙！', 'hereToHelp': '我们随时提供帮助'}; |
| 566,143 | no nearby Original name marker | r1 = {'toggleRecording': '切換記錄', 'toggleRecordingSubtitle': '開始或結束記錄', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代碼或二維碼', 'dontDeleteMe': '等等！別刪我！', 'problemsHelp': '有問題？我們能幫忙！', 'hereToHelp': '我們隨時提供幫助'}; |
| 566,426 | no nearby Original name marker | r1 = {'toggleRecording': '記録切替', 'toggleRecordingSubtitle': '記録開始または終了', 'joinStudy': '研究に参加', 'joinStudySubtitle': 'コードまたはQRコード', 'dontDeleteMe': '削除しないで！', 'problemsHelp': '問題がありますか？', 'hereToHelp': 'サポートします'}; |
| 566,709 | no nearby Original name marker | r1 = {'toggleRecording': 'Aufnahme umschalten', 'toggleRecordingSubtitle': 'Aufnahme starten oder beenden', 'joinStudy': 'Studie beitreten', 'joinStudySubtitle': 'Mit Code oder QR-Code', 'dontDeleteMe': 'Warte! Lösche mi |
| 566,992 | no nearby Original name marker | r1 = {'toggleRecording': "Basculer l'enregistrement", 'toggleRecordingSubtitle': "Démarrer ou arrêter l'enregistrement", 'joinStudy': 'Rejoindre une étude', 'joinStudySubtitle': 'Avec un code ou un QR code', 'dontDeleteM |
| 567,275 | no nearby Original name marker | r1 = {'toggleRecording': 'Alternar Gravação', 'toggleRecordingSubtitle': 'Iniciar ou Encerrar Gravação', 'joinStudy': 'Participar de Estudo', 'joinStudySubtitle': 'Com Código ou QR Code', 'dontDeleteMe': 'Espere! Não Me  |
| 567,558 | no nearby Original name marker | r1 = {'toggleRecording': '녹화 전환', 'toggleRecordingSubtitle': '녹화 시작 또는 종료', 'joinStudy': '연구 참여', 'joinStudySubtitle': '코드 또는 QR 코드로', 'dontDeleteMe': '기다려! 삭제하지 마세요!', 'problemsHelp': '문제가 있나요? 도와드릴게요!', 'hereToHelp': ' |
| 567,841 | no nearby Original name marker | r1 = {'toggleRecording': 'रिकॉर्डिंग टॉगल करें', 'toggleRecordingSubtitle': 'रिकॉर्डिंग शुरू या समाप्त करें', 'joinStudy': 'अध्ययन में शामिल हों', 'joinStudySubtitle': 'कोड या QR कोड के साथ', 'dontDeleteMe': 'रुकें! मुझे |
| 568,124 | no nearby Original name marker | r1 = {'toggleRecording': 'Bật/Tắt ghi', 'toggleRecordingSubtitle': 'Bắt đầu hoặc kết thúc ghi', 'joinStudy': 'Tham gia nghiên cứu', 'joinStudySubtitle': 'Bằng mã hoặc mã QR', 'dontDeleteMe': 'Khoan! Đừng xóa tôi!', 'prob |
| 568,407 | no nearby Original name marker | r1 = {'toggleRecording': 'Kaydı Aç/Kapat', 'toggleRecordingSubtitle': 'Kaydı Başlat veya Bitir', 'joinStudy': 'Çalışmaya Katıl', 'joinStudySubtitle': 'Kod veya QR Kodu ile', 'dontDeleteMe': 'Dur! Beni Silme!', 'problemsH |
| 568,690 | no nearby Original name marker | r1 = {'toggleRecording': 'Aktifkan/Nonaktifkan Rekaman', 'toggleRecordingSubtitle': 'Mulai atau Akhiri Rekaman', 'joinStudy': 'Gabung Studi', 'joinStudySubtitle': 'Dengan Kode atau Kode QR', 'dontDeleteMe': 'Tunggu! Jang |
| 1,440,212 | line 1440212: r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: toggleRecording, environment: r6 | r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: toggleRecording, environment: r6 |
| 1,440,218 | line 1440218: r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r2 | r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r2 |
| 1,440,249 | line 1440249: r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r1 | r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r1 |
| 1,440,365 | line 1440365: r7 = async function() { // Original name: toggleRecordingStart, environment: r6 | r7 = async function() { // Original name: toggleRecordingStart, environment: r6 |
| 1,440,371 | line 1440371: r2 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r2 | r2 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r2 |
| 1,440,379 | line 1440379: r1 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r1 | r1 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r1 |
| 1,444,324 | line 1444324: r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: toggleRecordingEnd, environment: r6 | r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: toggleRecordingEnd, environment: r6 |
| 1,444,330 | line 1444330: r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r2 | r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r2 |
| 1,444,345 | line 1444345: r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r1 | r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r1 |

## 2. Source windows relevant to call ownership

These windows preserve the original reconstructed source around the helper definitions, recording wrapper, LoggerScreen component, and boot deep-link callback. They are intentionally shown together so that a reader can distinguish lexical proximity from an actual call.

### Keep Awake helper definitions and toggleRecording wrapper — pseudo-source 1,440,000–1,440,260

~~~text
  1440000: case 362: // try_end0 // catch_target0
  1440001:                             CatchBlockStart(arg_register=5);
  1440002:                             r4 = _closure1_slot6;
  1440003:                             if(r4) { _fun30362_ip = 392; continue _fun30362 }
  1440004: case 371:
  1440005:                             r4 = true;
  1440006:                             _closure1_slot6 = r4;
  1440007:                             r4 = _closure0_slot4;
  1440008:                             r3 = r4.captureException;
  1440009:                             r3 = r3.bind(r4)(r5);
  1440010: case 392:
  1440011:                             r2 = _closure1_slot0;
  1440012:                             r2 = r2.skip;
  1440013:                             if(r2) { _fun30362_ip = 407; continue _fun30362 }
  1440014: case 405:
  1440015:                             return r1;
  1440016: case 407:
  1440017:                             return r0;
  1440018:                         }
  1440019:                     };
  1440020:                     return r6;
  1440021: case 445:
  1440022:                     r6 = function(a0) {
  1440023:                         r0 = a0;
  1440024:                         return r0;
  1440025:                     };
  1440026:                     return r6;
  1440027: case 452:
  1440028:                     r1 = undefined;
  1440029:                     r6 = function(a0) {
  1440030:                         r0 = a0;
  1440031:                         return r0;
  1440032:                     };
  1440033:                     return r6;
  1440034:                 }
  1440035:             };
  1440036:             var _closure0_slot130 = r7;
  1440037:             r7 = function() { // Original name: disconnectMqtt, environment: r6
  1440038:                 _fun21607: for(var _fun21607_ip = 0; ; ) switch(_fun21607_ip) {
  1440039: case 0:
  1440040:                     r3 = _closure0_slot126;
  1440041:                     r1 = null;
  1440042:                     if(!(r3 != r1)) { _fun21607_ip = 38; continue _fun21607 }
  1440043: case 13:
  1440044:                     r3 = _closure0_slot46;
  1440045:                     r4 = r3.disconnect;
  1440046:                     r3 = _closure0_slot126;
  1440047:                     r0 = undefined;
  1440048:                     r3 = r4.bind(r0)(r3);
  1440049:                     _closure0_slot126 = r1;
  1440050: case 38:
  1440051:                     r1 = undefined;
  1440052:                     return r1;
  1440053:                 }
  1440054:             };
  1440055:             var _closure0_slot131 = r7;
  1440056:             r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6
  1440057:                 r0 = undefined;
  1440058:                 r2 = undefined;
  1440059:                 r2 = arguments;
  1440060:                 r4 = r2;
  1440061:                 r3 = makeAsyncIterator;
  1440062:                 r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
  1440063:                     r2 = a0;
  1440064:                     var _closure1_slot0 = r2;
  1440065:                     r2 = a1;
  1440066:                     var _closure1_slot1 = r2;
  1440067:                     r0 = 0;
  1440068:                     var _closure1_slot2 = r0;
  1440069:                     r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
  1440070:                         _fun35905: for(var _fun35905_ip = 0; ; ) switch(_fun35905_ip) {
  1440071: case 0:
  1440072:                             r0 = _closure1_slot2;
  1440073:                             r2 = r0;
  1440074:                             r4 = 2;
  1440075:                             if(!(r0 !== r4)) { _fun35905_ip = 259; continue _fun35905 }
  1440076: case 20:
  1440077:                             r0 = a1;
  1440078:                             r3 = a0;
  1440079:                             r5 = r2;
  1440080:                             r6 = 3;
  1440081:                             if(!(r5 !== r6)) { _fun35905_ip = 226; continue _fun35905 }
  1440082: case 39: // try_start_0
  1440083:                             r2 = r4;
  1440084:                             _closure1_slot2 = r4;
  1440085:                             r5 = 1;
  1440086:                             if(!(r3 !== r5)) { _fun35905_ip = 206; continue _fun35905 }
  1440087: case 56:
  1440088:                             if(!(r3 !== r4)) { _fun35905_ip = 187; continue _fun35905 }
  1440089: case 63:
  1440090:                             r8 = _closure1_slot0;
  1440091:                             r10 = _closure1_slot1;
  1440092:                             r7 = _closure0_slot14;
  1440093:                             r7 = r7.setProximityLock;
  1440094:                             r9 = undefined;
  1440095:                             r7 = r7.bind(r9)(r10);
  1440096:                             _closure0_slot143 = r8;
  1440097:                             r7 = 'Off';
  1440098:                             if(!(r8 !== r7)) { _fun35905_ip = 172; continue _fun35905 }
  1440099: case 103:
  1440100:                             r7 = _closure0_slot9;
  1440101:                             r7 = r7.activateKeepAwakeAsync;
  1440102:                             r7 = r7.bind(r9)();
  1440103:                             r7 = 'On';
  1440104:                             if(!(r8 !== r7)) { _fun35905_ip = 157; continue _fun35905 }
  1440105: case 125:
  1440106:                             r8 = _closure0_slot7;
  1440107:                             r7 = r8.setBrightnessAsync;
  1440108:                             r5 = 0;
  1440109:                             r5 = r7.bind(r8)(r5);
  1440110:                             r2 = r6;
  1440111:                             _closure1_slot2 = r6;
  1440112: case 149: // try_end0
  1440113:                             r5 = {'value': undefined, 'done': true};
  1440114:                             return r5;
  1440115: case 157: // try_start_1
  1440116:                             r2 = r6;
  1440117:                             _closure1_slot2 = r6;
  1440118: case 164: // try_end1
  1440119:                             r5 = {'value': undefined, 'done': true};
  1440120:                             return r5;
  1440121: case 172: // try_start_2
  1440122:                             r2 = r6;
  1440123:                             _closure1_slot2 = r6;
  1440124: case 179: // try_end2
  1440125:                             r5 = {'value': undefined, 'done': true};
  1440126:                             return r5;
  1440127: case 187: // try_start_3
  1440128:                             r2 = r6;
  1440129:                             _closure1_slot2 = r6;
  1440130: case 194: // try_end3
  1440131:                             r5 = {'value': null, 'done': true};
  1440132:                             r5[0] = r0;
  1440133:                             return r5;
  1440134: case 206: // try_start_4
  1440135:                             r2 = r6;
  1440136:                             _closure1_slot2 = r6;
  1440137:                             throw r0;
  1440138: case 215: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  1440139:                             CatchBlockStart(arg_register=5);
  1440140:                             r2 = r6;
  1440141:                             _closure1_slot2 = r6;
  1440142:                             throw r5;
  1440143: case 226:
  1440144:                             r5 = 1;
  1440145:                             if(!(r3 !== r5)) { _fun35905_ip = 257; continue _fun35905 }
  1440146: case 233:
  1440147:                             if(!(r3 !== r4)) { _fun35905_ip = 245; continue _fun35905 }
  1440148: case 237:
  1440149:                             r3 = {'value': undefined, 'done': true};
  1440150:                             return r3;
  1440151: case 245:
  1440152:                             r3 = {'value': null, 'done': true};
  1440153:                             r3[0] = r0;
  1440154:                             return r3;
  1440155: case 257:
  1440156:                             throw r0;
  1440157: case 259:
  1440158:                             r0 = 3;
  1440159:                             r2 = r0;
  1440160:                             _closure1_slot2 = r0;
  1440161:                             r11 = 'Generator functions may not be called on executing generators';
  1440162:                             r0 = throwTypeError(r12);
  1440163:                         }
  1440164:                     };
  1440165:                     return r1;
  1440166:                 };
  1440167:                 r1 = this;
  1440168:                 r2 = r3.bind(r0)(r2, r1, r4);
  1440169:                 return r2;
  1440170:             };
  1440171:             var _closure0_slot144 = r7;
  1440172:             r7 = function(a0) { // Original name: keepAwakeOff, environment: r6
  1440173:                 _fun21609: for(var _fun21609_ip = 0; ; ) switch(_fun21609_ip) {
  1440174: case 0:
  1440175:                     r3 = _closure0_slot14;
  1440176:                     r3 = r3.setProximityLock;
  1440177:                     r1 = false;
  1440178:                     r0 = undefined;
  1440179:                     r3 = r3.bind(r0)(r1);
  1440180:                     r1 = null;
  1440181:                     _closure0_slot143 = r1;
  1440182:                     r3 = _closure0_slot142;
  1440183:                     if(!r3) { _fun21609_ip = 56; continue _fun21609 }
  1440184: case 35:
  1440185:                     r3 = global;
  1440186:                     r4 = r3.clearTimeout;
  1440187:                     r3 = _closure0_slot142;
  1440188:                     r3 = r4.bind(r0)(r3);
  1440189:                     _closure0_slot142 = r1;
  1440190: case 56:
  1440191:                     r4 = a0;
  1440192:                     r3 = 'Off';
  1440193:                     if(!(r4 !== r3)) { _fun21609_ip = 107; continue _fun21609 }
  1440194: case 67:
  1440195:                     r3 = _closure0_slot9;
  1440196:                     r3 = r3.deactivateKeepAwake;
  1440197:                     r3 = r3.bind(r0)();
  1440198:                     r3 = 'On';
  1440199:                     if(!(r4 !== r3)) { _fun21609_ip = 105; continue _fun21609 }
  1440200: case 89:
  1440201:                     r3 = _closure0_slot7;
  1440202:                     r2 = r3.restoreSystemBrightnessAsync;
  1440203:                     r2 = r2.bind(r3)();
  1440204:                     return r0;
  1440205: case 105:
  1440206:                     return r0;
  1440207: case 107:
  1440208:                     return r0;
  1440209:                 }
  1440210:             };
  1440211:             var _closure0_slot145 = r7;
  1440212:             r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: toggleRecording, environment: r6
  1440213:                 r0 = undefined;
  1440214:                 r2 = undefined;
  1440215:                 r2 = arguments;
  1440216:                 r4 = r2;
  1440217:                 r3 = makeAsyncIterator;
  1440218:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r2
  1440219:                     r2 = a0;
  1440220:                     var _closure1_slot0 = r2;
  1440221:                     r2 = a1;
  1440222:                     var _closure1_slot1 = r2;
  1440223:                     r2 = a2;
  1440224:                     var _closure1_slot2 = r2;
  1440225:                     r2 = a3;
  1440226:                     var _closure1_slot3 = r2;
  1440227:                     r2 = a4;
  1440228:                     var _closure1_slot4 = r2;
  1440229:                     r2 = a5;
  1440230:                     var _closure1_slot5 = r2;
  1440231:                     r2 = a6;
  1440232:                     var _closure1_slot6 = r2;
  1440233:                     r2 = a7;
  1440234:                     var _closure1_slot7 = r2;
  1440235:                     r2 = a8;
  1440236:                     var _closure1_slot8 = r2;
  1440237:                     r2 = a9;
  1440238:                     var _closure1_slot9 = r2;
  1440239:                     r2 = a10;
  1440240:                     var _closure1_slot10 = r2;
  1440241:                     r2 = a11;
  1440242:                     var _closure1_slot11 = r2;
  1440243:                     r2 = a12;
  1440244:                     var _closure1_slot12 = r2;
  1440245:                     r2 = a13;
  1440246:                     var _closure1_slot13 = r2;
  1440247:                     r0 = 0;
  1440248:                     var _closure1_slot14 = r0;
  1440249:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r1
  1440250:                         _fun35906: for(var _fun35906_ip = 0; ; ) switch(_fun35906_ip) {
  1440251: case 0:
  1440252:                             r0 = _closure1_slot14;
  1440253:                             r2 = r0;
  1440254:                             r4 = 2;
  1440255:                             if(!(r0 !== r4)) { _fun35906_ip = 294; continue _fun35906 }
  1440256: case 20:
  1440257:                             r0 = a1;
  1440258:                             r3 = a0;
  1440259:                             r5 = r2;
  1440260:                             r6 = 3;
~~~

### LoggerScreen component and touch handler — pseudo-source 1,446,400–1,450,500

~~~text
  1446400:                         }
  1446401:                     };
  1446402:                     r14 = r14.bind(r19)(r11);
  1446403:                     r11 = new Array(2);
  1446404:                     r11[0] = r14;
  1446405:                     r14 = r13.jsx;
  1446406:                     r13 = _closure0_slot164;
  1446407:                     r12 = {'text': null, 'onPressIn': null, 'onPressOut': null, 'accentColor': null, 'icon': 'plus'};
  1446408:                     r20 = r18.i18n;
  1446409:                     r19 = r20.t;
  1446410:                     r18 = 'logger.custom';
  1446411:                     r18 = r19.bind(r20)(r18);
  1446412:                     r12[0] = r18;
  1446413:                     r12[1] = r17;
  1446414:                     r16 = function(a0) { // Original name: onPressOut, environment: r16
  1446415:                         r2 = _closure1_slot8;
  1446416:                         r0 = undefined;
  1446417:                         r1 = a0;
  1446418:                         r1 = r2.bind(r0)(r1);
  1446419:                         return r1;
  1446420:                     };
  1446421:                     r12[2] = r16;
  1446422:                     r15 = r15.default;
  1446423:                     r15 = r15.grey3;
  1446424:                     r12[3] = r15;
  1446425:                     r12 = r14.bind(r2)(r13, r12);
  1446426:                     r11[1] = r12;
  1446427:                     r8[2] = r11;
  1446428:                     r8 = r10.bind(r2)(r9, r8);
  1446429:                     r7[2] = r8;
  1446430:                     r4[1] = r7;
  1446431:                     r4 = r6.bind(r2)(r5, r4);
  1446432:                     return r4;
  1446433:                 }
  1446434:             };
  1446435:             var _closure0_slot165 = r7;
  1446436:             r7 = function(a0) { // Original name: LoggerScreen, environment: r6
  1446437:                 _fun21628: for(var _fun21628_ip = 0; ; ) switch(_fun21628_ip) {
  1446438: case 0:
  1446439:                     r0 = a0;
  1446440:                     r52 = r0.navigation;
  1446441:                     var _closure1_slot0 = r52;
  1446442:                     r4 = undefined;
  1446443:                     var _closure1_slot1 = r4;
  1446444:                     var _closure1_slot2 = r4;
  1446445:                     var _closure1_slot3 = r4;
  1446446:                     var _closure1_slot4 = r4;
  1446447:                     var _closure1_slot5 = r4;
  1446448:                     var _closure1_slot6 = r4;
  1446449:                     var _closure1_slot7 = r4;
  1446450:                     var _closure1_slot8 = r4;
  1446451:                     var _closure1_slot9 = r4;
  1446452:                     var _closure1_slot10 = r4;
  1446453:                     var _closure1_slot11 = r4;
  1446454:                     var _closure1_slot12 = r4;
  1446455:                     var _closure1_slot13 = r4;
  1446456:                     var _closure1_slot14 = r4;
  1446457:                     var _closure1_slot15 = r4;
  1446458:                     var _closure1_slot16 = r4;
  1446459:                     var _closure1_slot17 = r4;
  1446460:                     var _closure1_slot18 = r4;
  1446461:                     var _closure1_slot19 = r4;
  1446462:                     var _closure1_slot20 = r4;
  1446463:                     var _closure1_slot21 = r4;
  1446464:                     var _closure1_slot22 = r4;
  1446465:                     var _closure1_slot23 = r4;
  1446466:                     var _closure1_slot24 = r4;
  1446467:                     var _closure1_slot25 = r4;
  1446468:                     var _closure1_slot26 = r4;
  1446469:                     var _closure1_slot27 = r4;
  1446470:                     var _closure1_slot28 = r4;
  1446471:                     var _closure1_slot29 = r4;
  1446472:                     var _closure1_slot30 = r4;
  1446473:                     var _closure1_slot31 = r4;
  1446474:                     var _closure1_slot32 = r4;
  1446475:                     var _closure1_slot33 = r4;
  1446476:                     var _closure1_slot34 = r4;
  1446477:                     var _closure1_slot35 = r4;
  1446478:                     var _closure1_slot36 = r4;
  1446479:                     var _closure1_slot37 = r4;
  1446480:                     var _closure1_slot38 = r4;
  1446481:                     var _closure1_slot39 = r4;
  1446482:                     var _closure1_slot40 = r4;
  1446483:                     var _closure1_slot41 = r4;
  1446484:                     var _closure1_slot42 = r4;
  1446485:                     var _closure1_slot43 = r4;
  1446486:                     var _closure1_slot44 = r4;
  1446487:                     var _closure1_slot45 = r4;
  1446488:                     var _closure1_slot46 = r4;
  1446489:                     var _closure1_slot47 = r4;
  1446490:                     var _closure1_slot48 = r4;
  1446491:                     var _closure1_slot49 = r4;
  1446492:                     var _closure1_slot50 = r4;
  1446493:                     var _closure1_slot51 = r4;
  1446494:                     var _closure1_slot52 = r4;
  1446495:                     var _closure1_slot53 = r4;
  1446496:                     var _closure1_slot54 = r4;
  1446497:                     r44 = undefined;
  1446498:                     r34 = undefined;
  1446499:                     r33 = undefined;
  1446500:                     var _closure1_slot55 = r4;
  1446501:                     var _closure1_slot56 = r4;
  1446502:                     var _closure1_slot57 = r4;
  1446503:                     var _closure1_slot58 = r4;
  1446504:                     var _closure1_slot59 = r4;
  1446505:                     var _closure1_slot60 = r4;
  1446506:                     r49 = _closure0_slot11;
  1446507:                     r0 = r49.useState;
  1446508:                     r12 = false;
  1446509:                     r1 = r0.bind(r49)(r12);
  1446510:                     r2 = r1;
  1446511:                     r0 = r2[Symbol.iterator];
  1446512:                     r2 = r0().next;
  1446513:                     r1 = r2;
  1446514:                     r3 = r1().value;
  1446515:                     r1 = r0;
  1446516:                     r1 = r1 === r4;
  1446517:                     r26 = undefined;
  1446518:                     if(r1) { _fun21628_ip = 310; continue _fun21628 }
  1446519: case 307:
  1446520:                     r26 = r3;
  1446521: case 310:
  1446522:                     _closure1_slot1 = r26;
  1446523:                     r61 = undefined;
  1446524:                     if(r1) { _fun21628_ip = 344; continue _fun21628 }
  1446525: case 319:
  1446526:                     r3 = r2().value;
  1446527:                     r2 = r0;
  1446528:                     r2 = r2 === r4;
  1446529:                     r61 = undefined;
  1446530:                     r1 = r2;
  1446531:                     if(r2) { _fun21628_ip = 344; continue _fun21628 }
  1446532: case 338:
  1446533:                     r61 = r3;
  1446534:                     r1 = r2;
  1446535: case 344:
  1446536:                     _closure1_slot2 = r61;
  1446537:                     if(r1) { _fun21628_ip = 354; continue _fun21628 }
  1446538: case 351:
  1446539:                     r0.return();
  1446540: case 354:
  1446541:                     r0 = r49.useState;
  1446542:                     r1 = r0.bind(r49)(r12);
  1446543:                     r3 = r1;
  1446544:                     r0 = r3[Symbol.iterator];
  1446545:                     r3 = r0().next;
  1446546:                     r1 = r3;
  1446547:                     r2 = r1().value;
  1446548:                     r1 = r0;
  1446549:                     r1 = r1 === r4;
  1446550:                     r8 = undefined;
  1446551:                     if(r1) { _fun21628_ip = 392; continue _fun21628 }
  1446552: case 389:
  1446553:                     r8 = r2;
  1446554: case 392:
  1446555:                     r2 = undefined;
  1446556:                     if(r1) { _fun21628_ip = 422; continue _fun21628 }
  1446557: case 397:
  1446558:                     r5 = r3().value;
  1446559:                     r3 = r0;
  1446560:                     r3 = r3 === r4;
  1446561:                     r2 = undefined;
  1446562:                     r1 = r3;
  1446563:                     if(r3) { _fun21628_ip = 422; continue _fun21628 }
  1446564: case 416:
  1446565:                     r2 = r5;
  1446566:                     r1 = r3;
  1446567: case 422:
  1446568:                     _closure1_slot3 = r2;
  1446569:                     if(r1) { _fun21628_ip = 432; continue _fun21628 }
  1446570: case 429:
  1446571:                     r0.return();
  1446572: case 432:
  1446573:                     r0 = _closure0_slot53;
  1446574:                     r1 = r0.useHorizontalSafePadding;
  1446575:                     r30 = r1.bind(r4)();
  1446576:                     r2 = r0.useHorizontalSafePadding;
  1446577:                     r1 = 10;
  1446578:                     r19 = r2.bind(r4)(r1);
  1446579:                     r0 = r0.useHorizontalSafePadding;
  1446580:                     r10 = 15;
  1446581:                     r32 = r0.bind(r4)(r10);
  1446582:                     r2 = r49.useEffect;
  1446583:                     r1 = new Array(0);
  1446584:                     r0 = function() { // Environment: r6
  1446585:                         r1 = _closure0_slot17;
  1446586:                         r1 = r1.endStaleRecordingActivities;
  1446587:                         r0 = undefined;
  1446588:                         r1 = r1.bind(r0)();
  1446589:                         return r0;
  1446590:                     };
  1446591:                     r0 = r2.bind(r49)(r0, r1);
  1446592:                     r2 = r49.useEffect;
  1446593:                     r1 = new Array(1);
  1446594:                     r1[0] = r26;
  1446595:                     r0 = function() { // Environment: r22
  1446596:                         _fun30388: for(var _fun30388_ip = 0; ; ) switch(_fun30388_ip) {
  1446597: case 0:
  1446598:                             r3 = _closure1_slot1;
  1446599:                             if(!r3) { _fun30388_ip = 25; continue _fun30388 }
  1446600: case 10:
  1446601:                             r5 = _closure0_slot143;
  1446602:                             r4 = 'On & Black';
  1446603:                             if(!(r5 !== r4)) { _fun30388_ip = 43; continue _fun30388 }
  1446604: case 25:
  1446605:                             if(r3) { _fun30388_ip = 56; continue _fun30388 }
  1446606: case 28:
  1446607:                             r3 = _closure1_slot3;
  1446608:                             r1 = false;
  1446609:                             r0 = undefined;
  1446610:                             r3 = r3.bind(r0)(r1);
  1446611:                             _fun30388_ip = 56; continue _fun30388;
  1446612: case 43:
  1446613:                             r2 = _closure1_slot3;
  1446614:                             r1 = true;
  1446615:                             r0 = undefined;
  1446616:                             r2 = r2.bind(r0)(r1);
  1446617: case 56:
  1446618:                             r0 = undefined;
  1446619:                             return r0;
  1446620:                         }
  1446621:                     };
  1446622:                     r0 = r2.bind(r49)(r0, r1);
  1446623:                     r0 = r49.useState;
  1446624:                     r1 = r0.bind(r49)();
  1446625:                     r2 = r1;
  1446626:                     r0 = r2[Symbol.iterator];
  1446627:                     r2 = r0().next;
  1446628:                     r1 = r2;
  1446629:                     r3 = r1().value;
  1446630:                     r1 = r0;
  1446631:                     r1 = r1 === r4;
  1446632:                     r35 = undefined;
  1446633:                     if(r1) { _fun21628_ip = 555; continue _fun21628 }
  1446634: case 552:
  1446635:                     r35 = r3;
  1446636: case 555:
  1446637:                     _closure1_slot4 = r35;
  1446638:                     r38 = undefined;
  1446639:                     if(r1) { _fun21628_ip = 589; continue _fun21628 }
  1446640: case 564:
  1446641:                     r3 = r2().value;
  1446642:                     r2 = r0;
  1446643:                     r2 = r2 === r4;
  1446644:                     r38 = undefined;
  1446645:                     r1 = r2;
  1446646:                     if(r2) { _fun21628_ip = 589; continue _fun21628 }
  1446647: case 583:
  1446648:                     r38 = r3;
  1446649:                     r1 = r2;
  1446650: case 589:
  1446651:                     _closure1_slot5 = r38;
  1446652:                     if(r1) { _fun21628_ip = 599; continue _fun21628 }
  1446653: case 596:
  1446654:                     r0.return();
  1446655: case 599:
  1446656:                     r0 = r49.useState;
  1446657:                     r1 = r0.bind(r49)();
  1446658:                     r2 = r1;
  1446659:                     r0 = r2[Symbol.iterator];
  1446660:                     r2 = r0().next;
  1446661:                     r1 = r2;
  1446662:                     r3 = r1().value;
  1446663:                     r1 = r0;
  1446664:                     r1 = r1 === r4;
  1446665:                     r41 = undefined;
  1446666:                     if(r1) { _fun21628_ip = 636; continue _fun21628 }
  1446667: case 633:
  1446668:                     r41 = r3;
  1446669: case 636:
  1446670:                     _closure1_slot6 = r41;
  1446671:                     r40 = undefined;
  1446672:                     if(r1) { _fun21628_ip = 670; continue _fun21628 }
  1446673: case 645:
  1446674:                     r3 = r2().value;
  1446675:                     r2 = r0;
  1446676:                     r2 = r2 === r4;
  1446677:                     r40 = undefined;
  1446678:                     r1 = r2;
  1446679:                     if(r2) { _fun21628_ip = 670; continue _fun21628 }
  1446680: case 664:
  1446681:                     r40 = r3;
  1446682:                     r1 = r2;
  1446683: case 670:
  1446684:                     _closure1_slot7 = r40;
  1446685:                     if(r1) { _fun21628_ip = 680; continue _fun21628 }
  1446686: case 677:
  1446687:                     r0.return();
  1446688: case 680:
  1446689:                     r0 = r49.useState;
  1446690:                     r1 = r0.bind(r49)(r12);
  1446691:                     r3 = r1;
  1446692:                     r0 = r3[Symbol.iterator];
  1446693:                     r3 = r0().next;
  1446694:                     r1 = r3;
  1446695:                     r2 = r1().value;
  1446696:                     r1 = r0;
  1446697:                     r1 = r1 === r4;
  1446698:                     r43 = undefined;
  1446699:                     if(r1) { _fun21628_ip = 718; continue _fun21628 }
  1446700: case 715:
  1446701:                     r43 = r2;
  1446702: case 718:
  1446703:                     r2 = undefined;
  1446704:                     if(r1) { _fun21628_ip = 748; continue _fun21628 }
  1446705: case 723:
  1446706:                     r5 = r3().value;
  1446707:                     r3 = r0;
  1446708:                     r3 = r3 === r4;
  1446709:                     r2 = undefined;
  1446710:                     r1 = r3;
  1446711:                     if(r3) { _fun21628_ip = 748; continue _fun21628 }
  1446712: case 742:
  1446713:                     r2 = r5;
  1446714:                     r1 = r3;
  1446715: case 748:
  1446716:                     _closure1_slot8 = r2;
  1446717:                     if(r1) { _fun21628_ip = 758; continue _fun21628 }
  1446718: case 755:
  1446719:                     r0.return();
  1446720: case 758:
  1446721:                     r0 = r49.useState;
  1446722:                     r1 = r0.bind(r49)(r12);
  1446723:                     r3 = r1;
  1446724:                     r0 = r3[Symbol.iterator];
  1446725:                     r3 = r0().next;
  1446726:                     r1 = r3;
  1446727:                     r2 = r1().value;
  1446728:                     r1 = r0;
  1446729:                     r1 = r1 === r4;
  1446730:                     r42 = undefined;
  1446731:                     if(r1) { _fun21628_ip = 796; continue _fun21628 }
  1446732: case 793:
  1446733:                     r42 = r2;
  1446734: case 796:
  1446735:                     r2 = undefined;
  1446736:                     if(r1) { _fun21628_ip = 826; continue _fun21628 }
  1446737: case 801:
  1446738:                     r5 = r3().value;
  1446739:                     r3 = r0;
  1446740:                     r3 = r3 === r4;
  1446741:                     r2 = undefined;
  1446742:                     r1 = r3;
  1446743:                     if(r3) { _fun21628_ip = 826; continue _fun21628 }
  1446744: case 820:
  1446745:                     r2 = r5;
  1446746:                     r1 = r3;
  1446747: case 826:
  1446748:                     _closure1_slot9 = r2;
  1446749:                     if(r1) { _fun21628_ip = 836; continue _fun21628 }
  1446750: case 833:
  1446751:                     r0.return();
  1446752: case 836:
  1446753:                     r0 = r49.useState;
  1446754:                     r1 = r0.bind(r49)(r12);
  1446755:                     r3 = r1;
  1446756:                     r0 = r3[Symbol.iterator];
  1446757:                     r3 = r0().next;
  1446758:                     r1 = r3;
  1446759:                     r2 = r1().value;
  1446760:                     r1 = r0;
  1446761:                     r1 = r1 === r4;
  1446762:                     r5 = undefined;
  1446763:                     if(r1) { _fun21628_ip = 874; continue _fun21628 }
  1446764: case 871:
  1446765:                     r5 = r2;
  1446766: case 874:
  1446767:                     _closure1_slot10 = r5;
  1446768:                     r2 = undefined;
  1446769:                     if(r1) { _fun21628_ip = 908; continue _fun21628 }
  1446770: case 883:
  1446771:                     r7 = r3().value;
  1446772:                     r3 = r0;
  1446773:                     r3 = r3 === r4;
  1446774:                     r2 = undefined;
  1446775:                     r1 = r3;
  1446776:                     if(r3) { _fun21628_ip = 908; continue _fun21628 }
  1446777: case 902:
  1446778:                     r2 = r7;
  1446779:                     r1 = r3;
  1446780: case 908:
  1446781:                     _closure1_slot11 = r2;
  1446782:                     if(r1) { _fun21628_ip = 918; continue _fun21628 }
  1446783: case 915:
  1446784:                     r0.return();
  1446785: case 918:
  1446786:                     r0 = r49.useState;
  1446787:                     r1 = r0.bind(r49)(r12);
  1446788:                     r2 = r1;
  1446789:                     r0 = r2[Symbol.iterator];
  1446790:                     r2 = r0().next;
  1446791:                     r1 = r2;
  1446792:                     r3 = r1().value;
  1446793:                     r1 = r0;
  1446794:                     r1 = r1 === r4;
  1446795:                     r16 = undefined;
  1446796:                     if(r1) { _fun21628_ip = 956; continue _fun21628 }
  1446797: case 953:
  1446798:                     r16 = r3;
  1446799: case 956:
  1446800:                     _closure1_slot12 = r16;
  1446801:                     r37 = undefined;
  1446802:                     if(r1) { _fun21628_ip = 990; continue _fun21628 }
  1446803: case 965:
  1446804:                     r3 = r2().value;
  1446805:                     r2 = r0;
  1446806:                     r2 = r2 === r4;
  1446807:                     r37 = undefined;
  1446808:                     r1 = r2;
  1446809:                     if(r2) { _fun21628_ip = 990; continue _fun21628 }
  1446810: case 984:
  1446811:                     r37 = r3;
  1446812:                     r1 = r2;
  1446813: case 990:
  1446814:                     _closure1_slot13 = r37;
  1446815:                     if(r1) { _fun21628_ip = 1000; continue _fun21628 }
  1446816: case 997:
  1446817:                     r0.return();
  1446818: case 1000:
  1446819:                     r0 = r49.useState;
  1446820:                     r25 = 0;
  1446821:                     r1 = r0.bind(r49)(r25);
  1446822:                     r3 = r1;
  1446823:                     r0 = r3[Symbol.iterator];
  1446824:                     r3 = r0().next;
  1446825:                     r1 = r3;
  1446826:                     r2 = r1().value;
  1446827:                     r1 = r0;
  1446828:                     r1 = r1 === r4;
  1446829:                     r46 = undefined;
  1446830:                     if(r1) { _fun21628_ip = 1040; continue _fun21628 }
  1446831: case 1037:
  1446832:                     r46 = r2;
  1446833: case 1040:
  1446834:                     r2 = undefined;
  1446835:                     if(r1) { _fun21628_ip = 1070; continue _fun21628 }
  1446836: case 1045:
  1446837:                     r7 = r3().value;
  1446838:                     r3 = r0;
  1446839:                     r3 = r3 === r4;
  1446840:                     r2 = undefined;
  1446841:                     r1 = r3;
  1446842:                     if(r3) { _fun21628_ip = 1070; continue _fun21628 }
  1446843: case 1064:
  1446844:                     r2 = r7;
  1446845:                     r1 = r3;
  1446846: case 1070:
  1446847:                     _closure1_slot14 = r2;
  1446848:                     if(r1) { _fun21628_ip = 1080; continue _fun21628 }
  1446849: case 1077:
  1446850:                     r0.return();
  1446851: case 1080:
  1446852:                     r0 = r49.useState;
  1446853:                     r1 = r0.bind(r49)(r25);
  1446854:                     r2 = r1;
  1446855:                     r0 = r2[Symbol.iterator];
  1446856:                     r2 = r0().next;
  1446857:                     r1 = r2;
  1446858:                     r7 = r1().value;
  1446859:                     r1 = r0;
  1446860:                     r1 = r1 === r4;
  1446861:                     r3 = undefined;
  1446862:                     if(r1) { _fun21628_ip = 1118; continue _fun21628 }
  1446863: case 1115:
  1446864:                     r3 = r7;
  1446865: case 1118:
  1446866:                     _closure1_slot15 = r3;
  1446867:                     r29 = undefined;
  1446868:                     if(r1) { _fun21628_ip = 1152; continue _fun21628 }
  1446869: case 1127:
  1446870:                     r3 = r2().value;
  1446871:                     r2 = r0;
  1446872:                     r2 = r2 === r4;
  1446873:                     r29 = undefined;
  1446874:                     r1 = r2;
  1446875:                     if(r2) { _fun21628_ip = 1152; continue _fun21628 }
  1446876: case 1146:
  1446877:                     r29 = r3;
  1446878:                     r1 = r2;
  1446879: case 1152:
  1446880:                     _closure1_slot16 = r29;
  1446881:                     if(r1) { _fun21628_ip = 1162; continue _fun21628 }
  1446882: case 1159:
  1446883:                     r0.return();
  1446884: case 1162:
  1446885:                     r0 = r49.useState;
  1446886:                     r1 = r0.bind(r49)(r25);
  1446887:                     r3 = r1;
  1446888:                     r0 = r3[Symbol.iterator];
  1446889:                     r3 = r0().next;
  1446890:                     r1 = r3;
  1446891:                     r2 = r1().value;
  1446892:                     r1 = r0;
  1446893:                     r1 = r1 === r4;
  1446894:                     r13 = undefined;
  1446895:                     if(r1) { _fun21628_ip = 1200; continue _fun21628 }
  1446896: case 1197:
  1446897:                     r13 = r2;
  1446898: case 1200:
  1446899:                     r2 = undefined;
  1446900:                     if(r1) { _fun21628_ip = 1230; continue _fun21628 }
  1446901: case 1205:
  1446902:                     r7 = r3().value;
  1446903:                     r3 = r0;
  1446904:                     r3 = r3 === r4;
  1446905:                     r2 = undefined;
  1446906:                     r1 = r3;
  1446907:                     if(r3) { _fun21628_ip = 1230; continue _fun21628 }
  1446908: case 1224:
  1446909:                     r2 = r7;
  1446910:                     r1 = r3;
  1446911: case 1230:
  1446912:                     _closure1_slot17 = r2;
  1446913:                     if(r1) { _fun21628_ip = 1240; continue _fun21628 }
  1446914: case 1237:
  1446915:                     r0.return();
  1446916: case 1240:
  1446917:                     r0 = r49.useState;
  1446918:                     r27 = null;
  1446919:                     r1 = r0.bind(r49)(r27);
  1446920:                     r3 = r1;
  1446921:                     r0 = r3[Symbol.iterator];
  1446922:                     r3 = r0().next;
  1446923:                     r1 = r3;
  1446924:                     r2 = r1().value;
  1446925:                     r1 = r0;
  1446926:                     r1 = r1 === r4;
  1446927:                     r20 = undefined;
  1446928:                     if(r1) { _fun21628_ip = 1280; continue _fun21628 }
  1446929: case 1277:
  1446930:                     r20 = r2;
  1446931: case 1280:
  1446932:                     r2 = undefined;
  1446933:                     if(r1) { _fun21628_ip = 1310; continue _fun21628 }
  1446934: case 1285:
  1446935:                     r7 = r3().value;
  1446936:                     r3 = r0;
  1446937:                     r3 = r3 === r4;
  1446938:                     r2 = undefined;
  1446939:                     r1 = r3;
  1446940:                     if(r3) { _fun21628_ip = 1310; continue _fun21628 }
  1446941: case 1304:
  1446942:                     r2 = r7;
  1446943:                     r1 = r3;
  1446944: case 1310:
  1446945:                     _closure1_slot18 = r2;
  1446946:                     if(r1) { _fun21628_ip = 1320; continue _fun21628 }
  1446947: case 1317:
  1446948:                     r0.return();
  1446949: case 1320:
  1446950:                     r0 = r49.useState;
  1446951:                     r1 = r0.bind(r49)(r27);
  1446952:                     r3 = r1;
  1446953:                     r0 = r3[Symbol.iterator];
  1446954:                     r3 = r0().next;
  1446955:                     r1 = r3;
  1446956:                     r2 = r1().value;
  1446957:                     r1 = r0;
  1446958:                     r1 = r1 === r4;
  1446959:                     r21 = undefined;
  1446960:                     if(r1) { _fun21628_ip = 1358; continue _fun21628 }
  1446961: case 1355:
  1446962:                     r21 = r2;
  1446963: case 1358:
  1446964:                     r2 = undefined;
  1446965:                     if(r1) { _fun21628_ip = 1388; continue _fun21628 }
  1446966: case 1363:
  1446967:                     r7 = r3().value;
  1446968:                     r3 = r0;
  1446969:                     r3 = r3 === r4;
  1446970:                     r2 = undefined;
  1446971:                     r1 = r3;
  1446972:                     if(r3) { _fun21628_ip = 1388; continue _fun21628 }
  1446973: case 1382:
  1446974:                     r2 = r7;
  1446975:                     r1 = r3;
  1446976: case 1388:
  1446977:                     _closure1_slot19 = r2;
  1446978:                     if(r1) { _fun21628_ip = 1398; continue _fun21628 }
  1446979: case 1395:
  1446980:                     r0.return();
  1446981: case 1398:
  1446982:                     r0 = r49.useRef;
  1446983:                     r0 = r0.bind(r49)(r27);
  1446984:                     _closure1_slot20 = r0;
  1446985:                     r0 = _closure0_slot160;
  1446986:                     r1 = r0.bind(r25)();
  1446987:                     r3 = r1;
  1446988:                     r0 = r3[Symbol.iterator];
  1446989:                     r3 = r0().next;
  1446990:                     r1 = r3;
  1446991:                     r2 = r1().value;
  1446992:                     r1 = r0;
  1446993:                     r1 = r1 === r4;
  1446994:                     r14 = undefined;
  1446995:                     if(r1) { _fun21628_ip = 1448; continue _fun21628 }
  1446996: case 1445:
  1446997:                     r14 = r2;
  1446998: case 1448:
  1446999:                     _closure1_slot21 = r14;
  1447000:                     r2 = undefined;
  1447001:                     if(r1) { _fun21628_ip = 1482; continue _fun21628 }
  1447002: case 1457:
  1447003:                     r7 = r3().value;
  1447004:                     r3 = r0;
  1447005:                     r3 = r3 === r4;
  1447006:                     r2 = undefined;
  1447007:                     r1 = r3;
  1447008:                     if(r3) { _fun21628_ip = 1482; continue _fun21628 }
  1447009: case 1476:
  1447010:                     r2 = r7;
  1447011:                     r1 = r3;
  1447012: case 1482:
  1447013:                     _closure1_slot22 = r2;
  1447014:                     if(r1) { _fun21628_ip = 1492; continue _fun21628 }
  1447015: case 1489:
  1447016:                     r0.return();
  1447017: case 1492:
  1447018:                     r3 = _closure0_slot38;
  1447019:                     r0 = r3.useStore;
  1447020:                     r1 = r0.bind(r4)();
  1447021:                     r7 = r1;
  1447022:                     r0 = r7[Symbol.iterator];
  1447023:                     r7 = r0().next;
  1447024:                     r1 = r7;
  1447025:                     r9 = r1().value;
  1447026:                     r1 = r0;
  1447027:                     r1 = r1 === r4;
  1447028:                     r2 = undefined;
  1447029:                     if(r1) { _fun21628_ip = 1534; continue _fun21628 }
  1447030: case 1531:
  1447031:                     r2 = r9;
  1447032: case 1534:
  1447033:                     _closure1_slot23 = r2;
  1447034:                     r60 = undefined;
  1447035:                     if(r1) { _fun21628_ip = 1568; continue _fun21628 }
  1447036: case 1543:
  1447037:                     r9 = r7().value;
  1447038:                     r7 = r0;
  1447039:                     r7 = r7 === r4;
  1447040:                     r60 = undefined;
  1447041:                     r1 = r7;
  1447042:                     if(r7) { _fun21628_ip = 1568; continue _fun21628 }
  1447043: case 1562:
  1447044:                     r60 = r9;
  1447045:                     r1 = r7;
  1447046: case 1568:
  1447047:                     _closure1_slot24 = r60;
  1447048:                     if(r1) { _fun21628_ip = 1578; continue _fun21628 }
  1447049: case 1575:
  1447050:                     r0.return();
  1447051: case 1578:
  1447052:                     r0 = r3.getInlinePreview;
  1447053:                     r9 = r0.bind(r4)(r2);
  1447054:                     _closure1_slot25 = r9;
  1447055:                     r0 = r3.getInlinePreviewHistory;
  1447056:                     r0 = r0.bind(r4)(r2);
  1447057:                     _closure1_slot26 = r0;
  1447058:                     r1 = r49.useState;
  1447059:                     r7 = r1.bind(r49)(r25);
  1447060:                     r15 = r7;
  1447061:                     r1 = r15[Symbol.iterator];
  1447062:                     r15 = r1().next;
  1447063:                     r7 = r15;
  1447064:                     r7 = r7().value;
  1447065:                     r7 = r1;
  1447066:                     r7 = r7 === r4;
  1447067:                     r11 = undefined;
  1447068:                     if(r7) { _fun21628_ip = 1668; continue _fun21628 }
  1447069: case 1643:
  1447070:                     r17 = r15().value;
  1447071:                     r15 = r1;
  1447072:                     r15 = r15 === r4;
  1447073:                     r11 = undefined;
  1447074:                     r7 = r15;
  1447075:                     if(r15) { _fun21628_ip = 1668; continue _fun21628 }
  1447076: case 1662:
  1447077:                     r11 = r17;
  1447078:                     r7 = r15;
  1447079: case 1668:
  1447080:                     _closure1_slot27 = r11;
  1447081:                     if(r7) { _fun21628_ip = 1681; continue _fun21628 }
  1447082: case 1675:
  1447083:                     r7 = r1;
  1447084:                     r7.return();
  1447085: case 1681:
  1447086:                     r11 = r49.useEffect;
  1447087:                     r7 = new Array(1);
  1447088:                     r7[0] = r5;
  1447089:                     r5 = function() { // Environment: r22
  1447090:                         _fun30389: for(var _fun30389_ip = 0; ; ) switch(_fun30389_ip) {
  1447091: case 0:
  1447092:                             r2 = _closure1_slot10;
  1447093:                             r1 = undefined;
  1447094:                             if(r2) { _fun30389_ip = 14; continue _fun30389 }
  1447095: case 12:
  1447096:                             return r1;
  1447097: case 14:
  1447098:                             r4 = global;
  1447099:                             r4 = r4.setInterval;
  1447100:                             r0 = 1000;
  1447101:                             r3 = function() { // Environment: r3
  1447102:                                 r2 = _closure1_slot27;
  1447103:                                 r0 = undefined;
  1447104:                                 r1 = function(a0) {
  1447105:                                     r0 = 1;
  1447106:                                     r1 = a0;
  1447107:                                     r1 = r1 + r0;
  1447108:                                     return r1;
  1447109:                                 };
  1447110:                                 r1 = r2.bind(r0)(r1);
  1447111:                                 return r0;
  1447112:                             };
  1447113:                             r3 = r4.bind(r1)(r3, r0);
  1447114:                             var _closure2_slot0 = r3;
  1447115:                             r2 = function() { // Environment: r2
  1447116:                                 r1 = global;
  1447117:                                 r2 = r1.clearInterval;
  1447118:                                 r1 = _closure2_slot0;
  1447119:                                 r0 = undefined;
  1447120:                                 r1 = r2.bind(r0)(r1);
  1447121:                                 return r1;
  1447122:                             };
  1447123:                             return r2;
  1447124:                         }
  1447125:                     };
  1447126:                     r5 = r11.bind(r49)(r5, r7);
  1447127:                     r11 = r49.useEffect;
  1447128:                     r7 = new Array(1);
  1447129:                     r7[0] = r9;
  1447130:                     r5 = function() { // Environment: r22
  1447131:                         _fun30390: for(var _fun30390_ip = 0; ; ) switch(_fun30390_ip) {
  1447132: case 0:
  1447133:                             r3 = _closure1_slot25;
  1447134:                             _closure0_slot107 = r3;
  1447135:                             if(r3) { _fun30390_ip = 66; continue _fun30390 }
  1447136: case 17:
  1447137:                             r3 = global;
  1447138:                             r5 = r3.Object;
  1447139:                             r4 = r5.keys;
  1447140:                             r3 = _closure0_slot105;
  1447141:                             r5 = r4.bind(r5)(r3);
  1447142:                             r4 = r5.forEach;
  1447143:                             r3 = /* fn#30347 already emitted */;
  1447144:                             r3 = r4.bind(r5)(r3);
  1447145:                             r2 = _closure0_slot106;
  1447146:                             r0 = 0;
  1447147:                             r2['global'] = r0;
  1447148: case 66:
  1447149:                             r1 = undefined;
  1447150:                             return r1;
  1447151:                         }
  1447152:                     };
  1447153:                     r5 = r11.bind(r49)(r5, r7);
  1447154:                     r7 = r49.useEffect;
  1447155:                     r5 = new Array(1);
  1447156:                     r5[0] = r0;
  1447157:                     r0 = function() { // Environment: r22
  1447158:                         r3 = _closure1_slot26;
  1447159:                         _closure0_slot108 = r3;
  1447160:                         r3 = global;
  1447161:                         r4 = r3.Object;
  1447162:                         r3 = r4.keys;
  1447163:                         r2 = _closure0_slot105;
  1447164:                         r3 = r3.bind(r4)(r2);
  1447165:                         r2 = r3.forEach;
  1447166:                         r1 = function(a0) { // Environment: r1
  1447167:                             _fun35921: for(var _fun35921_ip = 0; ; ) switch(_fun35921_ip) {
  1447168: case 0:
  1447169:                                 r3 = a0;
  1447170:                                 r2 = _closure0_slot105;
  1447171:                                 r1 = r2[r3];
  1447172:                                 r4 = r1.length;
  1447173:                                 r1 = _closure1_slot26;
  1447174:                                 if(!(r4 > r1)) { _fun35921_ip = 51; continue _fun35921 }
  1447175: case 30:
  1447176:                                 r5 = r2[r3];
  1447177:                                 r4 = r5.slice;
  1447178:                                 r1 = -r1;
  1447179:                                 r1 = r4.bind(r5)(r1);
  1447180:                                 r2[r3] = r1;
  1447181: case 51:
  1447182:                                 r0 = undefined;
  1447183:                                 return r0;
  1447184:                             }
  1447185:                         };
  1447186:                         r1 = r2.bind(r3)(r1);
  1447187:                         r0 = undefined;
  1447188:                         return r0;
  1447189:                     };
  1447190:                     r0 = r7.bind(r49)(r0, r5);
  1447191:                     r0 = r3.getConfirmEnding;
  1447192:                     r0 = r0.bind(r4)(r2);
  1447193:                     _closure1_slot28 = r0;
  1447194:                     r0 = r3.getAccentColor;
  1447195:                     r28 = r0.bind(r4)(r2);
  1447196:                     _closure1_slot29 = r28;
  1447197:                     r0 = r3.getHttpPush;
  1447198:                     r55 = r0.bind(r4)(r2);
  1447199:                     _closure1_slot30 = r55;
  1447200:                     r0 = r3.getMqtt;
  1447201:                     r53 = r0.bind(r4)(r2);
  1447202:                     _closure1_slot31 = r53;
  1447203:                     r0 = r3.getStream;
  1447204:                     r54 = r0.bind(r4)(r2);
  1447205:                     _closure1_slot32 = r54;
  1447206:                     r0 = r3.getNtp;
  1447207:                     r18 = r0.bind(r4)(r2);
  1447208:                     _closure1_slot33 = r18;
  1447209:                     r0 = r49.useRef;
  1447210:                     r0 = r0.bind(r49)(r27);
  1447211:                     _closure1_slot34 = r0;
  1447212:                     r0 = _closure0_slot21;
  1447213:                     r0 = r0.useSharedValue;
  1447214:                     r59 = r0.bind(r4)(r25);
  1447215:                     _closure1_slot35 = r59;
  1447216:                     r0 = r3.getImageQuality;
  1447217:                     r63 = r0.bind(r4)(r2);
  1447218:                     _closure1_slot36 = r63;
  1447219:                     r0 = r3.getActiveStudy;
  1447220:                     r48 = r0.bind(r4)(r2);
  1447221:                     _closure1_slot37 = r48;
  1447222:                     r0 = r3.getKeepAwake;
  1447223:                     r0 = r0.bind(r4)(r2);
  1447224:                     _closure1_slot38 = r0;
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
  1447581:                     r56 = r64[Symbol.iterator];
  1447582:                     r64 = r56().next;
  1447583:                     r51 = r64;
  1447584:                     r62 = r51().value;
  1447585:                     r51 = r56;
  1447586:                     r57 = r51 === r4;
  1447587:                     r51 = undefined;
  1447588:                     if(r57) { _fun21628_ip = 2239; continue _fun21628 }
  1447589: case 2236:
  1447590:                     r51 = r62;
  1447591: case 2239:
  1447592:                     r62 = undefined;
  1447593:                     if(r57) { _fun21628_ip = 2269; continue _fun21628 }
  1447594: case 2244:
  1447595:                     r65 = r64().value;
  1447596:                     r64 = r56;
  1447597:                     r64 = r64 === r4;
  1447598:                     r62 = undefined;
  1447599:                     r57 = r64;
  1447600:                     if(r64) { _fun21628_ip = 2269; continue _fun21628 }
  1447601: case 2263:
  1447602:                     r62 = r65;
  1447603:                     r57 = r64;
  1447604: case 2269:
  1447605:                     _closure1_slot47 = r62;
  1447606:                     if(r57) { _fun21628_ip = 2279; continue _fun21628 }
  1447607: case 2276:
  1447608:                     r56.return();
  1447609: case 2279:
  1447610:                     r62 = r49.useEffect;
  1447611:                     r57 = new Array(0);
  1447612:                     r56 = function() { // Environment: r22
  1447613:                         r2 = _closure0_slot135;
  1447614:                         r1 = _closure1_slot47;
  1447615:                         r2['fn'] = r1;
  1447616:                         r0 = function() { // Environment: r0
  1447617:                             r1 = _closure0_slot135;
  1447618:                             r0 = null;
  1447619:                             r1['fn'] = r0;
  1447620:                             r0 = undefined;
  1447621:                             return r0;
  1447622:                         };
  1447623:                         return r0;
  1447624:                     };
  1447625:                     r56 = r62.bind(r49)(r56, r57);
  1447626:                     r62 = r49.useEffect;
  1447627:                     r57 = new Array(0);
  1447628:                     r56 = function() { // Environment: r22
  1447629:                         r1 = _closure0_slot51;
  1447630:                         r2 = r1.tickerBannerCallback;
  1447631:                         r1 = function(a0) { // Environment: r0
  1447632:                             _fun35925: for(var _fun35925_ip = 0; ; ) switch(_fun35925_ip) {
  1447633: case 0:
  1447634:                                 r4 = _closure1_slot18;
  1447635:                                 r1 = undefined;
  1447636:                                 r3 = a0;
  1447637:                                 r3 = r4.bind(r1)(r3);
  1447638:                                 r3 = _closure1_slot20;
  1447639:                                 r4 = r3.current;
  1447640:                                 if(!r4) { _fun35925_ip = 47; continue _fun35925 }
  1447641: case 29:
  1447642:                                 r4 = global;
  1447643:                                 r5 = r4.clearTimeout;
  1447644:                                 r4 = r3.current;
  1447645:                                 r4 = r5.bind(r1)(r4);
  1447646: case 47:
  1447647:                                 r4 = global;
  1447648:                                 r4 = r4.setTimeout;
  1447649:                                 r0 = 2000;
  1447650:                                 r2 = function() { // Environment: r2
  1447651:                                     r2 = _closure1_slot18;
  1447652:                                     r0 = null;
  1447653:                                     r1 = undefined;
  1447654:                                     r2 = r2.bind(r1)(r0);
  1447655:                                     return r2;
  1447656:                                 };
  1447657:                                 r2 = r4.bind(r1)(r2, r0);
  1447658:                                 r3['current'] = r2;
  1447659:                                 return r1;
  1447660:                             }
  1447661:                         };
  1447662:                         r2['fn'] = r1;
  1447663:                         r0 = function() { // Environment: r0
  1447664:                             _fun35926: for(var _fun35926_ip = 0; ; ) switch(_fun35926_ip) {
  1447665: case 0:
  1447666:                                 r1 = _closure1_slot20;
  1447667:                                 r2 = r1.current;
  1447668:                                 if(!r2) { _fun35926_ip = 35; continue _fun35926 }
  1447669: case 15:
  1447670:                                 r2 = global;
  1447671:                                 r2 = r2.clearTimeout;
  1447672:                                 r1 = r1.current;
  1447673:                                 r0 = undefined;
  1447674:                                 r1 = r2.bind(r0)(r1);
  1447675: case 35:
  1447676:                                 r1 = _closure0_slot51;
  1447677:                                 r1 = r1.tickerBannerCallback;
  1447678:                                 r0 = null;
  1447679:                                 r1['fn'] = r0;
  1447680:                                 r0 = undefined;
  1447681:                                 return r0;
  1447682:                             }
  1447683:                         };
  1447684:                         return r0;
  1447685:                     };
  1447686:                     r56 = r62.bind(r49)(r56, r57);
  1447687:                     r62 = r49.useEffect;
  1447688:                     r57 = new Array(0);
  1447689:                     r56 = function() { // Environment: r22
  1447690:                         r1 = _closure0_slot51;
  1447691:                         r2 = r1.annotationPromptCallback;
  1447692:                         r1 = function(a0) { // Environment: r1
  1447693:                             r2 = _closure1_slot5;
  1447694:                             r1 = {'time': null, 'duration': 0};
  1447695:                             r3 = a0;
  1447696:                             r1[0] = r3;
  1447697:                             r0 = undefined;
  1447698:                             r1 = r2.bind(r0)(r1);
  1447699:                             return r1;
  1447700:                         };
  1447701:                         r2['fn'] = r1;
  1447702:                         r0 = function() { // Environment: r0
  1447703:                             r1 = _closure0_slot51;
  1447704:                             r1 = r1.annotationPromptCallback;
  1447705:                             r0 = null;
  1447706:                             r1['fn'] = r0;
  1447707:                             r0 = undefined;
  1447708:                             return r0;
  1447709:                         };
  1447710:                         return r0;
  1447711:                     };
  1447712:                     r56 = r62.bind(r49)(r56, r57);
  1447713:                     r56 = r31.useFocusEffect;
  1447714:                     r62 = r49.useCallback;
  1447715:                     r57 = new Array(3);
  1447716:                     r57[0] = r45;
  1447717:                     r45 = r2.userRefreshTime;
  1447718:                     r57[1] = r45;
  1447719:                     r57[2] = r60;
  1447720:                     r45 = function() { // Environment: r22
  1447721:                         r3 = _closure0_slot60;
  1447722:                         r5 = r3.refreshUserInfo;
  1447723:                         r9 = _closure1_slot42;
  1447724:                         r3 = _closure1_slot23;
  1447725:                         r8 = r3.userRefreshTime;
  1447726:                         r7 = _closure1_slot24;
  1447727:                         r6 = 86400000;
  1447728:                         r1 = undefined;
  1447729:                         r10 = undefined;
  1447730:                         r2 = r11[r5](r10, r9, r8, r7, r6);
  1447731:                         return r1;
  1447732:                     };
  1447733:                     r45 = r62.bind(r49)(r45, r57);
  1447734:                     r45 = r56.bind(r4)(r45);
  1447735:                     r45 = _closure0_slot39;
  1447736:                     r45 = r45.useCustomerInfoSync;
  1447737:                     r45 = r45.bind(r4)(r60);
  1447738:                     r57 = r49.useEffect;
  1447739:                     r56 = new Array(0);
  1447740:                     r45 = function() { // Environment: r22
  1447741:                         _fun30397: for(var _fun30397_ip = 0; ; ) switch(_fun30397_ip) {
  1447742: case 0:
  1447743:                             r5 = global;
  1447744:                             r7 = r5.setTimeout;
  1447745:                             r0 = 3000;
  1447746:                             r1 = undefined;
  1447747:                             r6 = function() { // Environment: r4
  1447748:                                 r1 = _closure0_slot39;
  1447749:                                 r2 = r1.reloadRevenueCat;
  1447750:                                 r1 = _closure1_slot24;
  1447751:                                 r0 = undefined;
  1447752:                                 r1 = r2.bind(r0)(r1);
  1447753:                                 return r1;
  1447754:                             };
  1447755:                             r6 = r7.bind(r1)(r6, r0);
  1447756:                             r7 = _closure0_slot61;
  1447757:                             r7 = r7.showWhatsNewScreen;
  1447758:                             r10 = _closure1_slot0;
  1447759:                             r8 = _closure1_slot23;
  1447760:                             r9 = _closure1_slot24;
  1447761:                             r7 = r7.bind(r1)(r10, r8, r9);
  1447762:                             r11 = _closure0_slot18;
  1447763:                             r7 = r11.getIsWatchAppInstalled;
  1447764:                             r2 = null;
  1447765:                             if(!(r7 != r2)) { _fun30397_ip = 97; continue _fun30397 }
  1447766: case 78:
  1447767:                             r12 = r7.bind(r11)();
  1447768:                             r11 = r12.then;
  1447769:                             r7 = function(a0) { // Environment: r6
  1447770:                                 r2 = a0;
  1447771:                                 _closure0_slot73 = r2;
  1447772:                                 r0 = undefined;
  1447773:                                 return r0;
  1447774:                             };
  1447775:                             r7 = r11.bind(r12)(r7);
  1447776: case 97:
  1447777:                             r7 = _closure0_slot163;
  1447778:                             r7 = r7.bind(r1)(r8, r9);
  1447779:                             r7 = _closure0_slot50;
  1447780:                             r7 = r7.checkUpdate;
  1447781:                             r7 = r7.bind(r1)(r8, r9, r10);
  1447782:                             r7 = _closure0_slot44;
  1447783:                             r7 = r7.getRecoveredStudyRecording;
  1447784:                             r7 = r7.bind(r1)();
  1447785:                             if(!(r7 != r2)) { _fun30397_ip = 279; continue _fun30397 }
  1447786: case 145:
  1447787:                             r3 = _closure1_slot43;
  1447788:                             if(!r3) { _fun30397_ip = 279; continue _fun30397 }
  1447789: case 155:
  1447790:                             r9 = _closure0_slot38;
  1447791:                             r10 = r9.getRecording;
  1447792:                             r9 = r7.path;
  1447793:                             r10 = r10.bind(r1)(r8, r9);
  1447794:                             if(r10) { _fun30397_ip = 182; continue _fun30397 }
  1447795: case 179:
  1447796:                             r10 = r7;
  1447797: case 182:
  1447798:                             r7 = _closure1_slot37;
  1447799:                             r2 = r7 == r2;
  1447800:                             r4 = undefined;
  1447801:                             if(r2) { _fun30397_ip = 201; continue _fun30397 }
  1447802: case 195:
  1447803:                             r4 = r7.promptToRename;
  1447804: case 201:
  1447805:                             r2 = false;
  1447806:                             r9 = r10;
  1447807:                             if(!(r4 === r2)) { _fun30397_ip = 233; continue _fun30397 }
  1447808: case 210:
  1447809:                             r4 = {};
  1447810:                             r15 = r4;
  1447811:                             r14 = r10;
  1447812:                             r10 = copyDataProperties(r16, r15);
  1447813:                             r2 = true;
  1447814:                             r4['autoSubmit'] = r2;
  1447815:                             r9 = r4;
  1447816: case 233:
  1447817:                             var _closure2_slot0 = r9;
  1447818:                             r6 = _closure0_slot47;
  1447819:                             r6 = r6.setupUploadReminder;
  1447820:                             r6 = r6.bind(r1)(r8, r7);
  1447821:                             r5 = r5.setTimeout;
  1447822:                             r0 = 500;
  1447823:                             r4 = function() { // Environment: r4
  1447824:                                 r2 = _closure0_slot13;
  1447825:                                 r6 = r2.Alert;
  1447826:                                 r5 = r6.alert;
  1447827:                                 r2 = _closure0_slot29;
  1447828:                                 r4 = r2.i18n;
  1447829:                                 r3 = r4.t;
  1447830:                                 r1 = 'logger.recoveredStudyTitle';
  1447831:                                 r4 = r3.bind(r4)(r1);
  1447832:                                 r7 = r2.i18n;
  1447833:                                 r3 = r7.t;
  1447834:                                 r1 = 'logger.recoveredStudyMessage';
  1447835:                                 r11 = r3.bind(r7)(r1);
  1447836:                                 r1 = {'text': null, 'onPress': null};
  1447837:                                 r8 = r2.i18n;
  1447838:                                 r7 = r8.t;
  1447839:                                 r2 = 'common.continue';
  1447840:                                 r2 = r7.bind(r8)(r2);
  1447841:                                 r1[0] = r2;
  1447842:                                 r2 = function() { // Original name: onPress, environment: r2
  1447843:                                     r2 = _closure1_slot7;
  1447844:                                     r1 = _closure2_slot0;
  1447845:                                     r0 = undefined;
  1447846:                                     r1 = r2.bind(r0)(r1);
  1447847:                                     return r0;
  1447848:                                 };
  1447849:                                 r1[1] = r2;
  1447850:                                 r2 = new Array(1);
  1447851:                                 r2[0] = r1;
  1447852:                                 r9 = {'cancelable': false};
  1447853:                                 r13 = r6;
  1447854:                                 r12 = r4;
  1447855:                                 r10 = r2;
  1447856:                                 r1 = r14[r5](r13, r12, r11, r10, r9);
  1447857:                                 r0 = undefined;
  1447858:                                 return r0;
  1447859:                             };
  1447860:                             r4 = r5.bind(r1)(r4, r0);
  1447861: case 279:
  1447862:                             return r1;
  1447863:                         }
  1447864:                     };
  1447865:                     r45 = r57.bind(r49)(r45, r56);
  1447866:                     r57 = r49.useEffect;
  1447867:                     r56 = new Array(1);
  1447868:                     r56[0] = r18;
  1447869:                     r45 = function() { // Environment: r22
  1447870:                         _fun30398: for(var _fun30398_ip = 0; ; ) switch(_fun30398_ip) {
  1447871: case 0:
  1447872:                             r6 = _closure1_slot33;
  1447873:                             r2 = null;
  1447874:                             r3 = r6 == r2;
  1447875:                             r1 = undefined;
  1447876:                             r4 = undefined;
  1447877:                             if(r3) { _fun30398_ip = 25; continue _fun30398 }
  1447878: case 20:
  1447879:                             r4 = r6.enabled;
  1447880: case 25:
  1447881:                             if(r4) { _fun30398_ip = 30; continue _fun30398 }
  1447882: case 28:
  1447883:                             return r1;
  1447884: case 30:
  1447885:                             r7 = _closure0_slot68;
  1447886:                             r7 = r7.lastUpdated;
  1447887:                             if(!(r7 == r2)) { _fun30398_ip = 56; continue _fun30398 }
  1447888: case 47:
  1447889:                             r4 = _closure0_slot69;
  1447890:                             r4 = r4.bind(r1)(r6);
  1447891: case 56:
  1447892:                             r6 = global;
  1447893:                             r6 = r6.setInterval;
  1447894:                             r0 = 10800000;
  1447895:                             r5 = function() { // Environment: r5
  1447896:                                 r2 = _closure0_slot69;
  1447897:                                 r1 = _closure1_slot33;
  1447898:                                 r0 = undefined;
  1447899:                                 r1 = r2.bind(r0)(r1);
  1447900:                                 return r0;
  1447901:                             };
  1447902:                             r5 = r6.bind(r1)(r5, r0);
  1447903:                             var _closure2_slot0 = r5;
  1447904:                             r4 = function() { // Environment: r4
  1447905:                                 r1 = global;
  1447906:                                 r2 = r1.clearInterval;
  1447907:                                 r1 = _closure2_slot0;
  1447908:                                 r0 = undefined;
  1447909:                                 r1 = r2.bind(r0)(r1);
  1447910:                                 return r1;
  1447911:                             };
  1447912:                             return r4;
  1447913:                         }
  1447914:                     };
  1447915:                     r45 = r57.bind(r49)(r45, r56);
  1447916:                     r45 = r3.getFlash;
  1447917:                     r45 = r45.bind(r4)(r2);
  1447918:                     _closure1_slot48 = r45;
  1447919:                     r57 = r49.useCallback;
  1447920:                     r56 = new Array(3);
  1447921:                     r56[0] = r55;
  1447922:                     r56[1] = r53;
  1447923:                     r54 = r54.sendPhotos;
  1447924:                     r56[2] = r54;
  1447925:                     r54 = async function(a0) { // Environment: r22
  1447926:                         r0 = undefined;
  1447927:                         r1 = undefined;
  1447928:                         r1 = arguments;
  1447929:                         r4 = r1;
  1447930:                         r3 = makeAsyncIterator;
  1447931:                         r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1447932:                             r2 = a0;
  1447933:                             var _closure2_slot0 = r2;
  1447934:                             r0 = 0;
  1447935:                             var _closure2_slot3 = r0;
  1447936:                             var _closure2_slot4 = r0;
  1447937:                             r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1447938:                                 _fun38127: for(var _fun38127_ip = 0; ; ) switch(_fun38127_ip) {
  1447939: case 0:
  1447940:                                     r0 = _closure2_slot4;
  1447941:                                     r2 = r0;
  1447942:                                     r4 = 2;
  1447943:                                     if(!(r0 !== r4)) { _fun38127_ip = 663; continue _fun38127 }
  1447944: case 20:
  1447945:                                     r0 = arguments[1];
  1447946:                                     r3 = a0;
  1447947:                                     r5 = r2;
  1447948:                                     r6 = 3;
  1447949:                                     if(!(r5 !== r6)) { _fun38127_ip = 630; continue _fun38127 }
  1447950: case 39: // try_start_0
  1447951:                                     r2 = r4;
  1447952:                                     _closure2_slot4 = r4;
  1447953:                                     r7 = _closure2_slot3;
  1447954:                                     r13 = 0;
  1447955:                                     if(!(r13 !== r7)) { _fun38127_ip = 144; continue _fun38127 }
  1447956: case 56:
  1447957:                                     r5 = 1;
  1447958:                                     if(!(r5 !== r7)) { _fun38127_ip = 102; continue _fun38127 }
  1447959: case 63:
  1447960:                                     if(!(r3 !== r5)) { _fun38127_ip = 93; continue _fun38127 }
  1447961: case 67:
  1447962:                                     if(!(r3 === r4)) { _fun38127_ip = 454; continue _fun38127 }
  1447963: case 74:
  1447964:                                     r2 = r6;
  1447965:                                     _closure2_slot4 = r6;
  1447966: case 81: // try_end0
  1447967:                                     r7 = {'value': null, 'done': true};
  1447968:                                     r7[0] = r0;
  1447969:                                     return r7;
  1447970: case 93: // try_start_1
  1447971:                                     r2 = r6;
  1447972:                                     _closure2_slot4 = r6;
  1447973:                                     throw r0;
  1447974: case 102:
  1447975:                                     if(!(r3 !== r5)) { _fun38127_ip = 135; continue _fun38127 }
  1447976: case 106:
  1447977:                                     r8 = r0;
  1447978:                                     if(!(r3 === r4)) { _fun38127_ip = 342; continue _fun38127 }
  1447979: case 116:
  1447980:                                     r2 = r6;
  1447981:                                     _closure2_slot4 = r6;
  1447982: case 123: // try_end1
  1447983:                                     r5 = {'value': null, 'done': true};
  1447984:                                     r5[0] = r0;
  1447985:                                     return r5;
  1447986: case 135: // try_start_2
  1447987:                                     r2 = r6;
  1447988:                                     _closure2_slot4 = r6;
  1447989:                                     throw r0;
  1447990: case 144:
  1447991:                                     var _closure2_slot2 = r5;
  1447992:                                     var _closure2_slot1 = r11;
  1447993:                                     r7 = _closure2_slot0;
  1447994:                                     var _closure3_slot0 = r7;
  1447995:                                     r9 = undefined;
  1447996:                                     var _closure3_slot1 = r9;
  1447997:                                     var _closure3_slot2 = r9;
  1447998:                                     var _closure3_slot3 = r9;
  1447999:                                     r12 = r7.path;
  1448000:                                     r10 = r12.replace;
  1448001:                                     r9 = '';
  1448002:                                     r7 = 'file://';
  1448003:                                     r9 = r10.bind(r12)(r7, r9);
  1448004:                                     _closure3_slot1 = r9;
  1448005:                                     r12 = _closure1_slot30;
  1448006:                                     r7 = r12.sendPhotos;
  1448007:                                     if(r7) { _fun38127_ip = 234; continue _fun38127 }
  1448008: case 224:
  1448009:                                     r10 = _closure1_slot31;
  1448010:                                     r7 = r10.sendPhotos;
  1448011: case 234:
  1448012:                                     if(r7) { _fun38127_ip = 267; continue _fun38127 }
  1448013: case 237:
  1448014:                                     r14 = _closure1_slot134;
  1448015:                                     r10 = null;
  1448016:                                     r10 = r14 != r10;
  1448017:                                     if(!r10) { _fun38127_ip = 264; continue _fun38127 }
  1448018: case 254:
  1448019:                                     r14 = _closure1_slot32;
  1448020:                                     r10 = r14.sendPhotos;
  1448021: case 264:
  1448022:                                     r7 = r10;
  1448023: case 267:
  1448024:                                     r10 = r12.enabled;
  1448025:                                     if(!r10) { _fun38127_ip = 281; continue _fun38127 }
  1448026: case 275:
  1448027:                                     r10 = r12.skip;
  1448028: case 281:
  1448029:                                     if(!r10) { _fun38127_ip = 290; continue _fun38127 }
  1448030: case 284:
  1448031:                                     r10 = r12.sendPhotos;
  1448032: case 290:
  1448033:                                     if(r10) { _fun38127_ip = 330; continue _fun38127 }
  1448034: case 293:
  1448035:                                     r12 = _closure1_slot129;
  1448036:                                     if(!r12) { _fun38127_ip = 314; continue _fun38127 }
  1448037: case 304:
  1448038:                                     r14 = _closure1_slot31;
  1448039:                                     r12 = r14.skip;
  1448040: case 314:
  1448041:                                     if(!r12) { _fun38127_ip = 327; continue _fun38127 }
  1448042: case 317:
  1448043:                                     r14 = _closure1_slot31;
  1448044:                                     r12 = r14.sendPhotos;
  1448045: case 327:
  1448046:                                     r10 = r12;
  1448047: case 330:
  1448048:                                     _closure3_slot2 = r10;
  1448049:                                     r8 = null;
  1448050:                                     if(r7) { _fun38127_ip = 558; continue _fun38127 }
  1448051: case 342:
  1448052:                                     r7 = _closure2_slot1;
  1448053:                                     _env_r7_slot3 = r8;
  1448054:                                     r11 = _env_r7_slot2;
  1448055:                                     r8 = _closure2_slot2;
  1448056:                                     r10 = _closure1_slot19;
  1448057:                                     r10 = r10.default;
  1448058:                                     r10 = r10.fs;
  1448059:                                     if(r11) { _fun38127_ip = 517; continue _fun38127 }
  1448060: case 383:
  1448061:                                     r12 = r10.mv;
  1448062:                                     r11 = _env_r7_slot1;
  1448063:                                     r25 = _closure1_slot71;
  1448064:                                     r14 = _closure1_slot15;
  1448065:                                     r23 = r14.curFileDir;
  1448066:                                     r8 = _closure1_slot70;
  1448067:                                     r21 = r8.bind(r13)();
  1448068:                                     r8 = global;
  1448069:                                     r8 = r8.HermesInternal;
  1448070:                                     r16 = r8.concat;
  1448071:                                     r20 = '.jpg';
  1448072:                                     r22 = '/Camera/';
  1448073:                                     r24 = '/';
  1448074:                                     r26 = '';
  1448075:                                     r8 = r27[r16](r26, r25, r24, r23, r22, r21, r20);
  1448076:                                     r8 = r12.bind(r10)(r11, r8);
  1448077: case 454:
  1448078:                                     r8 = _closure2_slot1;
  1448079:                                     r11 = {'base64': null, 'width': null, 'height': null};
  1448080:                                     r12 = _closure1_slot3;
  1448081:                                     r11[0] = r12;
  1448082:                                     r12 = _closure1_slot0;
  1448083:                                     r12 = r12.width;
  1448084:                                     r11[1] = r12;
  1448085:                                     r8 = _closure1_slot0;
  1448086:                                     r8 = r8.height;
  1448087:                                     r11[2] = r8;
  1448088:                                     r2 = r6;
  1448089:                                     _closure2_slot4 = r6;
  1448090: case 505: // try_end2
  1448091:                                     r8 = {'value': null, 'done': true};
  1448092:                                     r8[0] = r11;
  1448093:                                     return r8;
  1448094: case 517: // try_start_3
  1448095:                                     r8 = r10.unlink;
  1448096:                                     r7 = _env_r7_slot1;
  1448097:                                     r8 = r8.bind(r10)(r7);
  1448098:                                     _closure2_slot3 = r4;
  1448099:                                     r7 = 1;
  1448100:                                     r2 = r7;
  1448101:                                     _closure2_slot4 = r7;
  1448102: case 546: // try_end3
  1448103:                                     r7 = {'value': null, 'done': false};
  1448104:                                     r7[0] = r8;
  1448105:                                     return r7;
  1448106: case 558: // try_start_4
  1448107:                                     r5 = _closure1_slot19;
  1448108:                                     r5 = r5.default;
  1448109:                                     r8 = r5.fs;
  1448110:                                     r7 = r8.readFile;
  1448111:                                     r5 = 'base64';
  1448112:                                     r7 = r7.bind(r8)(r9, r5);
  1448113:                                     r5 = 1;
  1448114:                                     _closure2_slot3 = r5;
  1448115:                                     r2 = r5;
  1448116:                                     _closure2_slot4 = r5;
  1448117: case 607: // try_end4
  1448118:                                     r5 = {'value': null, 'done': false};
  1448119:                                     r5[0] = r7;
  1448120:                                     return r5;
  1448121: case 619: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  1448122:                                     CatchBlockStart(arg_register=5);
  1448123:                                     r2 = r6;
  1448124:                                     _closure2_slot4 = r6;
  1448125:                                     throw r5;
  1448126: case 630:
  1448127:                                     r5 = 1;
  1448128:                                     if(!(r3 !== r5)) { _fun38127_ip = 661; continue _fun38127 }
  1448129: case 637:
  1448130:                                     if(!(r3 !== r4)) { _fun38127_ip = 649; continue _fun38127 }
  1448131: case 641:
  1448132:                                     r3 = {'value': undefined, 'done': true};
  1448133:                                     return r3;
  1448134: case 649:
  1448135:                                     r3 = {'value': null, 'done': true};
  1448136:                                     r3[0] = r0;
  1448137:                                     return r3;
  1448138: case 661:
  1448139:                                     throw r0;
  1448140: case 663:
  1448141:                                     r0 = 3;
  1448142:                                     r2 = r0;
  1448143:                                     _closure2_slot4 = r0;
  1448144:                                     r25 = 'Generator functions may not be called on executing generators';
  1448145:                                     r0 = throwTypeError(r26);
  1448146:                                 }
  1448147:                             };
  1448148:                             return r1;
  1448149:                         };
  1448150:                         r1 = this;
  1448151:                         r1 = r3.bind(r0)(r2, r1, r4);
  1448152:                         return r1;
  1448153:                     };
  1448154:                     r54 = r57.bind(r49)(r54, r56);
  1448155:                     _closure1_slot49 = r54;
  1448156:                     r62 = r49.useCallback;
  1448157:                     r57 = new Array(3);
  1448158:                     r57[0] = r63;
  1448159:                     r57[1] = r45;
  1448160:                     r57[2] = r54;
  1448161:                     r56 = async function() { // Environment: r22
  1448162:                         r0 = undefined;
  1448163:                         r1 = undefined;
  1448164:                         r1 = arguments;
  1448165:                         r4 = r1;
  1448166:                         r3 = makeAsyncIterator;
  1448167:                         r2 = function* () { // Original name: ?anon_0_, environment: r1
  1448168:                             r0 = 0;
  1448169:                             var _closure2_slot2 = r0;
  1448170:                             var _closure2_slot3 = r0;
  1448171:                             r1 = function* () { // Original name: ?anon_0_, environment: r1
  1448172:                                 _fun38128: for(var _fun38128_ip = 0; ; ) switch(_fun38128_ip) {
  1448173: case 0:
  1448174:                                     r0 = _closure2_slot3;
  1448175:                                     r2 = r0;
  1448176:                                     r4 = 2;
  1448177:                                     if(!(r0 !== r4)) { _fun38128_ip = 341; continue _fun38128 }
  1448178: case 20:
  1448179:                                     r0 = arguments[1];
  1448180:                                     r3 = arguments[0];
  1448181:                                     r5 = r2;
  1448182:                                     r6 = 3;
  1448183:                                     if(!(r5 !== r6)) { _fun38128_ip = 308; continue _fun38128 }
  1448184: case 39: // try_start_0
  1448185:                                     r2 = r4;
  1448186:                                     _closure2_slot3 = r4;
  1448187:                                     r7 = _closure2_slot2;
  1448188:                                     r5 = 0;
  1448189:                                     if(!(r5 !== r7)) { _fun38128_ip = 141; continue _fun38128 }
  1448190: case 56:
  1448191:                                     r5 = 1;
  1448192:                                     if(!(r3 !== r5)) { _fun38128_ip = 132; continue _fun38128 }
  1448193: case 63:
  1448194:                                     if(!(r3 !== r4)) { _fun38128_ip = 113; continue _fun38128 }
  1448195: case 67:
  1448196:                                     r5 = _closure2_slot0;
  1448197:                                     r7 = _closure2_slot1;
  1448198:                                     _env_r5_slot0 = r0;
  1448199:                                     r8 = _env_r7_slot49;
  1448200:                                     r7 = _env_r5_slot0;
  1448201:                                     r5 = undefined;
  1448202:                                     r7 = r8.bind(r5)(r7);
  1448203:                                     r2 = r6;
  1448204:                                     _closure2_slot3 = r6;
  1448205: case 101: // try_end0
  1448206:                                     r5 = {'value': null, 'done': true};
  1448207:                                     r5[0] = r7;
  1448208:                                     return r5;
  1448209: case 113: // try_start_1
  1448210:                                     r2 = r6;
  1448211:                                     _closure2_slot3 = r6;
  1448212: case 120: // try_end1
  1448213:                                     r5 = {'value': null, 'done': true};
  1448214:                                     r5[0] = r0;
  1448215:                                     return r5;
  1448216: case 132: // try_start_2
  1448217:                                     r2 = r6;
  1448218:                                     _closure2_slot3 = r6;
  1448219:                                     throw r0;
  1448220: case 141:
  1448221:                                     var _closure2_slot1 = r9;
  1448222:                                     var _closure2_slot0 = r7;
  1448223:                                     r5 = undefined;
  1448224:                                     var _closure3_slot0 = r5;
  1448225:                                     r5 = _closure1_slot34;
  1448226:                                     r8 = r5.current;
  1448227:                                     r7 = null;
  1448228:                                     if(!(r8 != r7)) { _fun38128_ip = 282; continue _fun38128 }
  1448229: case 179:
  1448230:                                     r7 = _closure1_slot87;
  1448231:                                     r7 = r7.ready;
  1448232:                                     if(!r7) { _fun38128_ip = 282; continue _fun38128 }
  1448233: case 196:
  1448234:                                     r8 = r5.current;
  1448235:                                     r7 = r8.takePhoto;
  1448236:                                     r5 = {'flash': null, 'quality': null};
  1448237:                                     r12 = _closure1_slot48;
  1448238:                                     r11 = {'Off': 'off', 'On': 'on', 'Auto': 'auto'};
  1448239:                                     r11 = r11[r12];
  1448240:                                     r5[0] = r11;
  1448241:                                     r10 = _closure1_slot162;
  1448242:                                     r9 = _closure1_slot36;
  1448243:                                     r9 = r10[r9];
  1448244:                                     r5[1] = r9;
  1448245:                                     r7 = r7.bind(r8)(r5);
  1448246:                                     r5 = 1;
  1448247:                                     _closure2_slot2 = r5;
  1448248:                                     r2 = r5;
  1448249:                                     _closure2_slot3 = r5;
  1448250: case 270: // try_end2
  1448251:                                     r5 = {'value': null, 'done': false};
  1448252:                                     r5[0] = r7;
  1448253:                                     return r5;
  1448254: case 282: // try_start_3
  1448255:                                     r2 = r6;
  1448256:                                     _closure2_slot3 = r6;
  1448257: case 289: // try_end3
  1448258:                                     r5 = {'value': null, 'done': true};
  1448259:                                     return r5;
  1448260: case 297: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1448261:                                     CatchBlockStart(arg_register=5);
  1448262:                                     r2 = r6;
  1448263:                                     _closure2_slot3 = r6;
  1448264:                                     throw r5;
  1448265: case 308:
  1448266:                                     r5 = 1;
  1448267:                                     if(!(r3 !== r5)) { _fun38128_ip = 339; continue _fun38128 }
  1448268: case 315:
  1448269:                                     if(!(r3 !== r4)) { _fun38128_ip = 327; continue _fun38128 }
  1448270: case 319:
  1448271:                                     r3 = {'value': undefined, 'done': true};
  1448272:                                     return r3;
  1448273: case 327:
  1448274:                                     r3 = {'value': null, 'done': true};
  1448275:                                     r3[0] = r0;
  1448276:                                     return r3;
  1448277: case 339:
  1448278:                                     throw r0;
  1448279: case 341:
  1448280:                                     r0 = 3;
  1448281:                                     r2 = r0;
  1448282:                                     _closure2_slot3 = r0;
  1448283:                                     r13 = 'Generator functions may not be called on executing generators';
  1448284:                                     r0 = throwTypeError(r14);
  1448285:                                 }
  1448286:                             };
  1448287:                             return r1;
  1448288:                         };
  1448289:                         r1 = this;
  1448290:                         r1 = r3.bind(r0)(r2, r1, r4);
  1448291:                         return r1;
  1448292:                     };
  1448293:                     r57 = r62.bind(r49)(r56, r57);
  1448294:                     _closure1_slot50 = r57;
  1448295:                     r62 = r49.useCallback;
  1448296:                     r56 = new Array(2);
  1448297:                     r56[0] = r63;
  1448298:                     r56[1] = r54;
  1448299:                     r54 = async function() { // Environment: r22
  1448300:                         r0 = undefined;
  1448301:                         r1 = undefined;
  1448302:                         r1 = arguments;
  1448303:                         r4 = r1;
  1448304:                         r3 = makeAsyncIterator;
  1448305:                         r2 = function* () { // Original name: ?anon_0_, environment: r1
  1448306:                             r0 = 0;
  1448307:                             var _closure2_slot2 = r0;
  1448308:                             var _closure2_slot3 = r0;
  1448309:                             r1 = function* () { // Original name: ?anon_0_, environment: r1
  1448310:                                 _fun38129: for(var _fun38129_ip = 0; ; ) switch(_fun38129_ip) {
  1448311: case 0:
  1448312:                                     r0 = _closure2_slot3;
  1448313:                                     r2 = r0;
  1448314:                                     r4 = 2;
  1448315:                                     if(!(r0 !== r4)) { _fun38129_ip = 326; continue _fun38129 }
  1448316: case 20:
  1448317:                                     r0 = arguments[1];
  1448318:                                     r3 = arguments[0];
  1448319:                                     r5 = r2;
  1448320:                                     r6 = 3;
  1448321:                                     if(!(r5 !== r6)) { _fun38129_ip = 293; continue _fun38129 }
  1448322: case 39: // try_start_0
  1448323:                                     r2 = r4;
  1448324:                                     _closure2_slot3 = r4;
  1448325:                                     r7 = _closure2_slot2;
  1448326:                                     r5 = 0;
  1448327:                                     if(!(r5 !== r7)) { _fun38129_ip = 141; continue _fun38129 }
  1448328: case 56:
  1448329:                                     r5 = 1;
  1448330:                                     if(!(r3 !== r5)) { _fun38129_ip = 132; continue _fun38129 }
  1448331: case 63:
  1448332:                                     if(!(r3 !== r4)) { _fun38129_ip = 113; continue _fun38129 }
  1448333: case 67:
  1448334:                                     r5 = _closure2_slot0;
  1448335:                                     r7 = _closure2_slot1;
  1448336:                                     _env_r5_slot0 = r0;
  1448337:                                     r8 = _env_r7_slot49;
  1448338:                                     r7 = _env_r5_slot0;
  1448339:                                     r5 = undefined;
  1448340:                                     r7 = r8.bind(r5)(r7);
  1448341:                                     r2 = r6;
  1448342:                                     _closure2_slot3 = r6;
  1448343: case 101: // try_end0
  1448344:                                     r5 = {'value': null, 'done': true};
  1448345:                                     r5[0] = r7;
  1448346:                                     return r5;
  1448347: case 113: // try_start_1
  1448348:                                     r2 = r6;
  1448349:                                     _closure2_slot3 = r6;
  1448350: case 120: // try_end1
  1448351:                                     r5 = {'value': null, 'done': true};
  1448352:                                     r5[0] = r0;
  1448353:                                     return r5;
  1448354: case 132: // try_start_2
  1448355:                                     r2 = r6;
  1448356:                                     _closure2_slot3 = r6;
  1448357:                                     throw r0;
  1448358: case 141:
  1448359:                                     var _closure2_slot1 = r9;
  1448360:                                     var _closure2_slot0 = r7;
  1448361:                                     r5 = undefined;
  1448362:                                     var _closure3_slot0 = r5;
  1448363:                                     r5 = _closure1_slot34;
  1448364:                                     r8 = r5.current;
  1448365:                                     r7 = null;
  1448366:                                     if(!(r8 != r7)) { _fun38129_ip = 267; continue _fun38129 }
  1448367: case 179:
  1448368:                                     r7 = _closure1_slot87;
  1448369:                                     r7 = r7.ready;
  1448370:                                     if(!r7) { _fun38129_ip = 267; continue _fun38129 }
  1448371: case 196:
  1448372:                                     r8 = r5.current;
  1448373:                                     r7 = r8.takeSnapshot;
  1448374:                                     r5 = {'quality': null};
  1448375:                                     r10 = _closure1_slot162;
  1448376:                                     r9 = _closure1_slot36;
  1448377:                                     r10 = r10[r9];
  1448378:                                     r9 = 100;
  1448379:                                     r9 = r10 * r9;
  1448380:                                     r5[0] = r9;
  1448381:                                     r7 = r7.bind(r8)(r5);
  1448382:                                     r5 = 1;
  1448383:                                     _closure2_slot2 = r5;
  1448384:                                     r2 = r5;
  1448385:                                     _closure2_slot3 = r5;
  1448386: case 255: // try_end2
  1448387:                                     r5 = {'value': null, 'done': false};
  1448388:                                     r5[0] = r7;
  1448389:                                     return r5;
  1448390: case 267: // try_start_3
  1448391:                                     r2 = r6;
  1448392:                                     _closure2_slot3 = r6;
  1448393: case 274: // try_end3
  1448394:                                     r5 = {'value': null, 'done': true};
  1448395:                                     return r5;
  1448396: case 282: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1448397:                                     CatchBlockStart(arg_register=5);
  1448398:                                     r2 = r6;
  1448399:                                     _closure2_slot3 = r6;
  1448400:                                     throw r5;
  1448401: case 293:
  1448402:                                     r5 = 1;
  1448403:                                     if(!(r3 !== r5)) { _fun38129_ip = 324; continue _fun38129 }
  1448404: case 300:
  1448405:                                     if(!(r3 !== r4)) { _fun38129_ip = 312; continue _fun38129 }
  1448406: case 304:
  1448407:                                     r3 = {'value': undefined, 'done': true};
  1448408:                                     return r3;
  1448409: case 312:
  1448410:                                     r3 = {'value': null, 'done': true};
  1448411:                                     r3[0] = r0;
  1448412:                                     return r3;
  1448413: case 324:
  1448414:                                     throw r0;
  1448415: case 326:
  1448416:                                     r0 = 3;
  1448417:                                     r2 = r0;
  1448418:                                     _closure2_slot3 = r0;
  1448419:                                     r11 = 'Generator functions may not be called on executing generators';
  1448420:                                     r0 = throwTypeError(r12);
  1448421:                                 }
  1448422:                             };
  1448423:                             return r1;
  1448424:                         };
  1448425:                         r1 = this;
  1448426:                         r1 = r3.bind(r0)(r2, r1, r4);
  1448427:                         return r1;
  1448428:                     };
  1448429:                     r56 = r62.bind(r49)(r54, r56);
  1448430:                     _closure1_slot51 = r56;
  1448431:                     r62 = r49.useCallback;
  1448432:                     r54 = new Array(1);
  1448433:                     r54[0] = r45;
  1448434:                     r45 = async function() { // Environment: r22
  1448435:                         r0 = undefined;
  1448436:                         r1 = undefined;
  1448437:                         r1 = arguments;
  1448438:                         r4 = r1;
  1448439:                         r3 = makeAsyncIterator;
  1448440:                         r2 = function* () { // Original name: ?anon_0_, environment: r1
  1448441:                             r0 = 0;
  1448442:                             var _closure2_slot0 = r0;
  1448443:                             r1 = function* () { // Original name: ?anon_0_, environment: r1
  1448444:                                 _fun38130: for(var _fun38130_ip = 0; ; ) switch(_fun38130_ip) {
  1448445: case 0:
  1448446:                                     r0 = _closure2_slot0;
  1448447:                                     r2 = r0;
  1448448:                                     r4 = 2;
  1448449:                                     if(!(r0 !== r4)) { _fun38130_ip = 210; continue _fun38130 }
  1448450: case 20:
  1448451:                                     r0 = r2;
  1448452:                                     r3 = 3;
  1448453:                                     if(!(r0 !== r3)) { _fun38130_ip = 171; continue _fun38130 }
  1448454: case 33: // try_start_0
  1448455:                                     r2 = r4;
  1448456:                                     _closure2_slot0 = r4;
  1448457:                                     r0 = _closure1_slot34;
  1448458:                                     r6 = r0.current;
  1448459:                                     r5 = null;
  1448460:                                     if(!(r6 != r5)) { _fun38130_ip = 145; continue _fun38130 }
  1448461: case 58:
  1448462:                                     r6 = r0.current;
  1448463:                                     r5 = r6.startRecording;
  1448464:                                     r10 = _closure1_slot48;
  1448465:                                     r7 = undefined;
  1448466:                                     r0 = 'On';
  1448467:                                     r9 = undefined;
  1448468:                                     if(!(r10 === r0)) { _fun38130_ip = 89; continue _fun38130 }
  1448469: case 85:
  1448470:                                     r9 = 'on';
  1448471: case 89:
  1448472:                                     r0 = {'flash': null, 'fileType': 'mp4', 'onRecordingFinished': null, 'onRecordingError': null};
  1448473:                                     r0[0] = r9;
  1448474:                                     r8 = function(a0) { // Original name: onRecordingFinished, environment: r8
  1448475:                                         _fun39144: for(var _fun39144_ip = 0; ; ) switch(_fun39144_ip) {
  1448476: case 0:
  1448477:                                             r3 = a0;
  1448478:                                             r4 = r3.firstFrameTimestampMs;
  1448479:                                             if(r4) { _fun39144_ip = 26; continue _fun39144 }
  1448480: case 15:
  1448481:                                             r4 = _closure1_slot15;
  1448482:                                             r8 = r4.start;
  1448483:                                             _fun39144_ip = 55; continue _fun39144;
  1448484: case 26:
  1448485:                                             r4 = global;
  1448486:                                             r6 = r4.Date;
  1448487:                                             r19 = r3.firstFrameTimestampMs;
  1448488:                                             r5 = Object.create(r6.prototype);
  1448489:                                             r20 = r5;
  1448490:                                             r4 = new r21[r6](r20, r19);
  1448491:                                             r8 = r4 instanceof Object ? r4 : r5;
  1448492: case 55:
  1448493:                                             r9 = r3.path;
  1448494:                                             r3 = _closure1_slot19;
  1448495:                                             r3 = r3.default;
  1448496:                                             r6 = r3.fs;
  1448497:                                             r5 = r6.mv;
  1448498:                                             r4 = r9.replace;
  1448499:                                             r13 = '';
  1448500:                                             r3 = 'file://';
  1448501:                                             r4 = r4.bind(r9)(r3, r13);
  1448502:                                             r12 = _closure1_slot71;
  1448503:                                             r3 = _closure1_slot15;
  1448504:                                             r11 = r3.curFileDir;
  1448505:                                             r2 = undefined;
  1448506:                                             if(!(r8 === r2)) { _fun39144_ip = 143; continue _fun39144 }
  1448507: case 120:
  1448508:                                             r3 = global;
  1448509:                                             r3 = r3.Date;
  1448510:                                             r9 = Object.create(r3.prototype);
  1448511:                                             r20 = r9;
  1448512:                                             r3 = new r21[r3](r20);
  1448513:                                             r8 = r3 instanceof Object ? r3 : r9;
  1448514: case 143:
  1448515:                                             r3 = r8.getTime;
  1448516:                                             r3 = r3.bind(r8)();
  1448517:                                             r7 = _closure1_slot68;
  1448518:                                             r8 = r7.offsetNs;
  1448519:                                             r1 = null;
  1448520:                                             r10 = r3;
  1448521:                                             if(!(r8 !== r1)) { _fun39144_ip = 192; continue _fun39144 }
  1448522: case 172:
  1448523:                                             r7 = r7.offsetNs;
  1448524:                                             r0 = 1000000;
  1448525:                                             r0 = r7 / r0;
  1448526:                                             r10 = r3 + r0;
  1448527: case 192:
  1448528:                                             r3 = global;
  1448529:                                             r3 = r3.HermesInternal;
  1448530:                                             r9 = r3.concat;
  1448531:                                             r14 = '.mp4';
  1448532:                                             r16 = '/Camera/';
  1448533:                                             r18 = '/';
  1448534:                                             r20 = r13;
  1448535:                                             r19 = r12;
  1448536:                                             r17 = r11;
  1448537:                                             r15 = r10;
  1448538:                                             r3 = r21[r9](r20, r19, r18, r17, r16, r15, r14);
  1448539:                                             r3 = r5.bind(r6)(r4, r3);
  1448540:                                             return r2;
  1448541:                                         }
  1448542:                                     };
  1448543:                                     r0[2] = r8;
  1448544:                                     r7 = function(a0) { // Original name: onRecordingError
  1448545:                                         r0 = global;
  1448546:                                         r2 = r0.console;
  1448547:                                         r1 = r2.error;
  1448548:                                         r0 = a0;
  1448549:                                         r0 = r1.bind(r2)(r0);
  1448550:                                         return r0;
  1448551:                                     };
  1448552:                                     r0[3] = r7;
  1448553:                                     r0 = r5.bind(r6)(r0);
  1448554:                                     r2 = r3;
  1448555:                                     _closure2_slot0 = r3;
  1448556: case 137: // try_end0
  1448557:                                     r0 = {'value': undefined, 'done': true};
  1448558:                                     return r0;
  1448559: case 145: // try_start_1
  1448560:                                     r2 = r3;
  1448561:                                     _closure2_slot0 = r3;
  1448562: case 152: // try_end1
  1448563:                                     r0 = {'value': undefined, 'done': true};
  1448564:                                     return r0;
  1448565: case 160: // catch_target0 // catch_target1
  1448566:                                     CatchBlockStart(arg_register=0);
  1448567:                                     r2 = r3;
  1448568:                                     _closure2_slot0 = r3;
  1448569:                                     throw r0;
  1448570: case 171:
  1448571:                                     r0 = arguments[1];
  1448572:                                     r3 = arguments[0];
  1448573:                                     r5 = 1;
  1448574:                                     if(!(r3 !== r5)) { _fun38130_ip = 208; continue _fun38130 }
  1448575: case 184:
  1448576:                                     if(!(r3 !== r4)) { _fun38130_ip = 196; continue _fun38130 }
  1448577: case 188:
  1448578:                                     r3 = {'value': undefined, 'done': true};
  1448579:                                     return r3;
  1448580: case 196:
  1448581:                                     r3 = {'value': null, 'done': true};
  1448582:                                     r3[0] = r0;
  1448583:                                     return r3;
  1448584: case 208:
  1448585:                                     throw r0;
  1448586: case 210:
  1448587:                                     r0 = 3;
  1448588:                                     r2 = r0;
  1448589:                                     _closure2_slot0 = r0;
  1448590:                                     r11 = 'Generator functions may not be called on executing generators';
  1448591:                                     r0 = throwTypeError(r12);
  1448592:                                 }
  1448593:                             };
  1448594:                             return r1;
  1448595:                         };
  1448596:                         r1 = this;
  1448597:                         r1 = r3.bind(r0)(r2, r1, r4);
  1448598:                         return r1;
  1448599:                     };
  1448600:                     r54 = r62.bind(r49)(r45, r54);
  1448601:                     _closure1_slot52 = r54;
  1448602:                     r45 = async function() { // Original name: stopVideo, environment: r22
  1448603:                         r0 = undefined;
  1448604:                         r1 = undefined;
  1448605:                         r1 = arguments;
  1448606:                         r4 = r1;
  1448607:                         r3 = makeAsyncIterator;
  1448608:                         r2 = function* () { // Original name: ?anon_0_stopVideo, environment: r1
  1448609:                             r0 = 0;
  1448610:                             var _closure2_slot1 = r0;
  1448611:                             var _closure2_slot0 = r0;
  1448612:                             r1 = function* () { // Original name: ?anon_0_stopVideo, environment: r1
  1448613:                                 _fun38131: for(var _fun38131_ip = 0; ; ) switch(_fun38131_ip) {
  1448614: case 0:
  1448615:                                     r0 = _closure2_slot0;
  1448616:                                     r2 = r0;
  1448617:                                     r4 = 2;
  1448618:                                     if(!(r0 !== r4)) { _fun38131_ip = 228; continue _fun38131 }
  1448619: case 20:
  1448620:                                     r0 = arguments[1];
  1448621:                                     r3 = arguments[0];
  1448622:                                     r5 = r2;
  1448623:                                     r6 = 3;
  1448624:                                     if(!(r5 !== r6)) { _fun38131_ip = 195; continue _fun38131 }
  1448625: case 39: // try_start_0
  1448626:                                     r2 = r4;
  1448627:                                     _closure2_slot0 = r4;
  1448628:                                     r7 = _closure2_slot1;
  1448629:                                     r5 = 0;
  1448630:                                     if(!(r5 !== r7)) { _fun38131_ip = 110; continue _fun38131 }
  1448631: case 56:
  1448632:                                     r5 = 1;
  1448633:                                     if(!(r3 !== r5)) { _fun38131_ip = 101; continue _fun38131 }
  1448634: case 63:
  1448635:                                     if(!(r3 !== r4)) { _fun38131_ip = 82; continue _fun38131 }
  1448636: case 67:
  1448637:                                     r2 = r6;
  1448638:                                     _closure2_slot0 = r6;
  1448639: case 74: // try_end0
  1448640:                                     r5 = {'value': undefined, 'done': true};
  1448641:                                     return r5;
  1448642: case 82: // try_start_1
  1448643:                                     r2 = r6;
  1448644:                                     _closure2_slot0 = r6;
  1448645: case 89: // try_end1
  1448646:                                     r5 = {'value': null, 'done': true};
  1448647:                                     r5[0] = r0;
  1448648:                                     return r5;
  1448649: case 101: // try_start_2
  1448650:                                     r2 = r6;
  1448651:                                     _closure2_slot0 = r6;
  1448652:                                     throw r0;
  1448653: case 110:
  1448654:                                     r5 = _closure1_slot34;
  1448655:                                     r8 = r5.current;
  1448656:                                     r7 = null;
  1448657:                                     if(!(r8 != r7)) { _fun38131_ip = 169; continue _fun38131 }
  1448658: case 128:
  1448659:                                     r7 = r5.current;
  1448660:                                     r5 = r7.stopRecording;
  1448661:                                     r7 = r5.bind(r7)();
  1448662:                                     r5 = 1;
  1448663:                                     _closure2_slot1 = r5;
  1448664:                                     r2 = r5;
  1448665:                                     _closure2_slot0 = r5;
  1448666: case 157: // try_end2
  1448667:                                     r5 = {'value': null, 'done': false};
  1448668:                                     r5[0] = r7;
  1448669:                                     return r5;
  1448670: case 169: // try_start_3
  1448671:                                     r2 = r6;
  1448672:                                     _closure2_slot0 = r6;
  1448673: case 176: // try_end3
  1448674:                                     r5 = {'value': undefined, 'done': true};
  1448675:                                     return r5;
  1448676: case 184: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1448677:                                     CatchBlockStart(arg_register=5);
  1448678:                                     r2 = r6;
  1448679:                                     _closure2_slot0 = r6;
  1448680:                                     throw r5;
  1448681: case 195:
  1448682:                                     r5 = 1;
  1448683:                                     if(!(r3 !== r5)) { _fun38131_ip = 226; continue _fun38131 }
  1448684: case 202:
  1448685:                                     if(!(r3 !== r4)) { _fun38131_ip = 214; continue _fun38131 }
  1448686: case 206:
  1448687:                                     r3 = {'value': undefined, 'done': true};
  1448688:                                     return r3;
  1448689: case 214:
  1448690:                                     r3 = {'value': null, 'done': true};
  1448691:                                     r3[0] = r0;
  1448692:                                     return r3;
  1448693: case 226:
  1448694:                                     throw r0;
  1448695: case 228:
  1448696:                                     r0 = 3;
  1448697:                                     r2 = r0;
  1448698:                                     _closure2_slot0 = r0;
  1448699:                                     r9 = 'Generator functions may not be called on executing generators';
  1448700:                                     r0 = throwTypeError(r10);
  1448701:                                 }
  1448702:                             };
  1448703:                             return r1;
  1448704:                         };
  1448705:                         r1 = this;
  1448706:                         r1 = r3.bind(r0)(r2, r1, r4);
  1448707:                         return r1;
  1448708:                     };
  1448709:                     _closure1_slot53 = r45;
  1448710:                     r31 = r31.useFocusEffect;
  1448711:                     r63 = r49.useCallback;
  1448712:                     r62 = new Array(5);
  1448713:                     r62[0] = r26;
  1448714:                     r62[1] = r52;
  1448715:                     r62[2] = r28;
  1448716:                     r62[3] = r60;
  1448717:                     r62[4] = r9;
  1448718:                     r9 = function() { // Environment: r22
  1448719:                         r3 = _closure1_slot0;
  1448720:                         r6 = _closure1_slot24;
  1448721:                         r5 = _closure1_slot29;
  1448722:                         r2 = _closure1_slot1;
  1448723:                         r1 = _closure1_slot25;
  1448724:                         var _closure1_slot0 = r6;
  1448725:                         var _closure1_slot1 = r5;
  1448726:                         var _closure1_slot2 = r2;
  1448727:                         var _closure1_slot3 = r1;
  1448728:                         r2 = r3.setOptions;
  1448729:                         r1 = {'headerRight': null};
  1448730:                         r4 = function() { // Original name: headerRight, environment: r4
  1448731:                             _fun30374: for(var _fun30374_ip = 0; ; ) switch(_fun30374_ip) {
  1448732: case 0:
  1448733:                                 r2 = _closure1_slot2;
  1448734:                                 r1 = null;
  1448735:                                 if(!r2) { _fun30374_ip = 153; continue _fun30374 }
  1448736: case 15:
  1448737:                                 r5 = _closure0_slot64;
  1448738:                                 r4 = r5.jsx;
  1448739:                                 r2 = _closure0_slot13;
  1448740:                                 r3 = r2.TouchableOpacity;
  1448741:                                 r2 = {'style': null, 'onPress': null, 'children': null};
  1448742:                                 r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center', 'marginRight': 18};
  1448743:                                 r2[0] = r6;
  1448744:                                 r6 = function() { // Original name: onPress, environment: r9
  1448745:                                     r2 = _closure0_slot38;
  1448746:                                     r3 = r2.setInlinePreview;
  1448747:                                     r2 = _closure1_slot0;
  1448748:                                     r4 = _closure1_slot3;
  1448749:                                     r0 = !r4;
  1448750:                                     r1 = undefined;
  1448751:                                     r2 = r3.bind(r1)(r2, r0);
  1448752:                                     return r1;
  1448753:                                 };
  1448754:                                 r2[1] = r6;
  1448755:                                 r7 = r5.jsx;
  1448756:                                 r5 = _closure0_slot2;
  1448757:                                 r6 = r5.default;
  1448758:                                 r10 = _closure1_slot3;
  1448759:                                 r11 = 'eye-off';
  1448760:                                 if(!r10) { _fun30374_ip = 94; continue _fun30374 }
  1448761: case 90:
  1448762:                                 r11 = 'eye';
  1448763: case 94:
  1448764:                                 r5 = {'name': null, 'size': 24, 'color': null};
  1448765:                                 r5[0] = r11;
  1448766:                                 if(r10) { _fun30374_ip = 127; continue _fun30374 }
  1448767: case 111:
  1448768:                                 r8 = _closure0_slot33;
  1448769:                                 r8 = r8.default;
  1448770:                                 r8 = r8.grey3;
  1448771:                                 _fun30374_ip = 131; continue _fun30374;
  1448772: case 127:
  1448773:                                 r8 = _closure1_slot1;
  1448774: case 131:
  1448775:                                 r5[2] = r8;
  1448776:                                 r0 = undefined;
  1448777:                                 r5 = r7.bind(r0)(r6, r5);
  1448778:                                 r2[2] = r5;
  1448779:                                 r1 = r4.bind(r0)(r3, r2);
  1448780: case 153:
  1448781:                                 return r1;
  1448782:                             }
  1448783:                         };
  1448784:                         r1[0] = r4;
  1448785:                         r1 = r2.bind(r3)(r1);
  1448786:                         r0 = function() { // Environment: r0
  1448787:                             r3 = _closure1_slot0;
  1448788:                             r2 = r3.setOptions;
  1448789:                             r1 = {'headerRight': undefined};
  1448790:                             r1 = r2.bind(r3)(r1);
  1448791:                             r0 = undefined;
  1448792:                             return r0;
  1448793:                         };
  1448794:                         return r0;
  1448795:                     };
  1448796:                     r9 = r63.bind(r49)(r9, r62);
  1448797:                     r9 = r31.bind(r4)(r9);
  1448798:                     r9 = r7.autoStart;
  1448799:                     r9 = r9.action;
  1448800:                     if(!(r9 != r27)) { _fun21628_ip = 2789; continue _fun21628 }
  1448801: case 2676:
  1448802:                     r9 = r7.autoStart;
  1448803:                     r31 = r9.action;
  1448804:                     r7 = r7.autoStart;
  1448805:                     r7['action'] = r27;
  1448806:                     r7 = 'start';
  1448807:                     r7 = r31 === r7;
  1448808:                     if(!r7) { _fun21628_ip = 2714; continue _fun21628 }
  1448809: case 2711:
  1448810:                     r7 = r26;
  1448811: case 2714:
  1448812:                     if(r7) { _fun21628_ip = 2734; continue _fun21628 }
  1448813: case 2717:
  1448814:                     r9 = 'stop';
  1448815:                     r9 = r31 === r9;
  1448816:                     if(!r9) { _fun21628_ip = 2731; continue _fun21628 }
  1448817: case 2728:
  1448818:                     r9 = !r26;
  1448819: case 2731:
  1448820:                     r7 = r9;
  1448821: case 2734:
  1448822:                     if(r7) { _fun21628_ip = 2789; continue _fun21628 }
  1448823: case 2737:
  1448824:                     r31 = _closure0_slot146;
  1448825:                     r69 = true;
  1448826:                     r74 = function() {
  1448827:                         r0 = undefined;
  1448828:                         return r0;
  1448829:                     };
  1448830:                     r80 = undefined;
  1448831:                     r79 = r26;
  1448832:                     r78 = r61;
  1448833:                     r77 = r2;
  1448834:                     r76 = r60;
  1448835:                     r75 = false;
  1448836:                     r73 = r57;
  1448837:                     r72 = r56;
  1448838:                     r71 = r54;
  1448839:                     r70 = r45;
  1448840:                     r68 = r52;
  1448841:                     r67 = r37;
  1448842:                     r66 = r59;
  1448843:                     r7 = r81[r31](r80, r79, r78, r77, r76, r75, r74, r73, r72, r71, r70, r69, r68, r67, r66);
  1448844: case 2789:
  1448845:                     r31 = r49.useEffect;
  1448846:                     r9 = new Array(2);
  1448847:                     r9[0] = r26;
  1448848:                     r9[1] = r2;
  1448849:                     r7 = function() { // Environment: r22
  1448850:                         _fun30407: for(var _fun30407_ip = 0; ; ) switch(_fun30407_ip) {
  1448851: case 0:
  1448852:                             r9 = async function(a0) { // Original name: processFiles, environment: r3
  1448853:                                 r0 = undefined;
  1448854:                                 r1 = undefined;
  1448855:                                 r1 = arguments;
  1448856:                                 r4 = r1;
  1448857:                                 r3 = makeAsyncIterator;
  1448858:                                 r2 = function* (a0) { // Original name: ?anon_0_processFiles, environment: r1
  1448859:                                     r2 = a0;
  1448860:                                     var _closure3_slot0 = r2;
  1448861:                                     r0 = 0;
  1448862:                                     var _closure3_slot5 = r0;
  1448863:                                     var _closure3_slot6 = r0;
  1448864:                                     var _closure3_slot4 = r0;
  1448865:                                     r1 = function* (a0) { // Original name: ?anon_0_processFiles, environment: r1
  1448866:                                         _fun39146: for(var _fun39146_ip = 0; ; ) switch(_fun39146_ip) {
  1448867: case 0:
  1448868:                                             r0 = _closure3_slot6;
  1448869:                                             r2 = r0;
  1448870:                                             r4 = 2;
  1448871:                                             if(!(r0 !== r4)) { _fun39146_ip = 796; continue _fun39146 }
  1448872: case 20:
  1448873:                                             r0 = arguments[1];
  1448874:                                             r3 = a0;
  1448875:                                             r15 = r2;
  1448876:                                             r7 = 3;
  1448877:                                             r14 = 0;
  1448878:                                             r13 = global;
  1448879:                                             r5 = 1;
  1448880:                                             r10 = undefined;
  1448881:                                             r9 = 'Failed cleanup:';
  1448882:                                             r8 = 4;
  1448883:                                             if(!(r15 !== r7)) { _fun39146_ip = 766; continue _fun39146 }
  1448884: case 62: // try_start_0
  1448885:                                             r2 = r4;
  1448886:                                             _closure3_slot6 = r4;
  1448887:                                             r15 = _closure3_slot5;
  1448888:                                             if(!(r14 !== r15)) { _fun39146_ip = 614; continue _fun39146 }
  1448889: case 80:
  1448890:                                             if(!(r5 !== r15)) { _fun39146_ip = 339; continue _fun39146 }
  1448891: case 87:
  1448892:                                             if(!(r4 !== r15)) { _fun39146_ip = 284; continue _fun39146 }
  1448893: case 94:
  1448894:                                             if(!(r7 !== r15)) { _fun39146_ip = 147; continue _fun39146 }
  1448895: case 98:
  1448896:                                             if(!(r3 !== r5)) { _fun39146_ip = 138; continue _fun39146 }
  1448897: case 102:
  1448898:                                             if(!(r3 !== r4)) { _fun39146_ip = 115; continue _fun39146 }
  1448899: case 106:
  1448900:                                             _closure3_slot4 = r14;
  1448901:                                             _fun39146_ip = 324; continue _fun39146;
  1448902: case 115:
  1448903:                                             _closure3_slot4 = r14;
  1448904:                                             r2 = r7;
  1448905:                                             _closure3_slot6 = r7;
  1448906: case 126: // try_end0
  1448907:                                             r15 = {'value': null, 'done': true};
  1448908:                                             r15[0] = r0;
  1448909:                                             return r15;
  1448910: case 138: // try_start_1
  1448911:                                             r2 = r7;
  1448912:                                             _closure3_slot6 = r7;
  1448913:                                             throw r0;
  1448914: case 147:
  1448915:                                             if(!(r3 !== r5)) { _fun39146_ip = 275; continue _fun39146 }
  1448916: case 154:
  1448917:                                             if(!(r3 !== r4)) { _fun39146_ip = 252; continue _fun39146 }
  1448918: case 158:
  1448919:                                             r15 = _closure3_slot1;
  1448920:                                             _env_r15_slot2 = r0;
  1448921:                                             r18 = _env_r15_slot2;
  1448922:                                             r17 = r18.filter;
  1448923:                                             r16 = function(a0) { // Environment: r15
  1448924:                                                 r2 = _env_r0_slot1;
  1448925:                                                 r1 = r2.has;
  1448926:                                                 r0 = a0;
  1448927:                                                 r0 = r0.fileName;
  1448928:                                                 r0 = r1.bind(r2)(r0);
  1448929:                                                 return r0;
  1448930:                                             };
  1448931:                                             r16 = r17.bind(r18)(r16);
  1448932:                                             _env_r15_slot3 = r16;
  1448933:                                             r17 = r13.Promise;
  1448934:                                             r16 = r17.all;
  1448935:                                             r19 = _env_r15_slot3;
  1448936:                                             r18 = r19.map;
  1448937:                                             r15 = function(a0) { // Environment: r15
  1448938:                                                 r1 = _closure2_slot25;
  1448939:                                                 r2 = r1.deleteFileTransfer;
  1448940:                                                 r1 = a0;
  1448941:                                                 r1 = r1.uri;
  1448942:                                                 r0 = undefined;
  1448943:                                                 r3 = r2.bind(r0)(r1);
  1448944:                                                 r2 = r3.catch;
  1448945:                                                 r1 = function(a0) {
  1448946:                                                     _fun39870: for(var _fun39870_ip = 0; ; ) switch(_fun39870_ip) {
  1448947: case 0:
  1448948:                                                         r1 = a0;
  1448949:                                                         r4 = r1.message;
  1448950:                                                         r3 = r4.includes;
  1448951:                                                         r2 = 'File not found';
  1448952:                                                         r2 = r3.bind(r4)(r2);
  1448953:                                                         if(r2) { _fun39870_ip = 27; continue _fun39870 }
  1448954: case 25:
  1448955:                                                         throw r1;
  1448956: case 27:
  1448957:                                                         r0 = undefined;
  1448958:                                                         return r0;
  1448959:                                                     }
  1448960:                                                 };
  1448961:                                                 r1 = r2.bind(r3)(r1);
  1448962:                                                 return r1;
  1448963:                                             };
  1448964:                                             r15 = r18.bind(r19)(r15);
  1448965:                                             r16 = r16.bind(r17)(r15);
  1448966:                                             _closure3_slot5 = r8;
  1448967:                                             r2 = r5;
  1448968:                                             _closure3_slot6 = r5;
  1448969: case 240: // try_end1
  1448970:                                             r15 = {'value': null, 'done': false};
  1448971:                                             r15[0] = r16;
  1448972:                                             return r15;
  1448973: case 252: // try_start_2
  1448974:                                             _closure3_slot4 = r14;
  1448975:                                             r2 = r7;
  1448976:                                             _closure3_slot6 = r7;
  1448977: case 263: // try_end2
  1448978:                                             r15 = {'value': null, 'done': true};
  1448979:                                             r15[0] = r0;
  1448980:                                             return r15;
  1448981: case 275: // try_start_3
  1448982:                                             r2 = r7;
  1448983:                                             _closure3_slot6 = r7;
  1448984:                                             throw r0;
  1448985: case 284:
  1448986:                                             r15 = _closure3_slot1;
  1448987:                                             r16 = _closure3_slot3;
  1448988:                                             r6 = r16;
  1448989:                                             _closure3_slot4 = r14;
  1448990:                                             var _closure2_slot4 = r16;
  1448991:                                             r17 = r13.console;
  1448992:                                             r16 = r17.error;
  1448993:                                             r15 = _closure2_slot4;
  1448994:                                             r15 = r16.bind(r17)(r9, r15);
  1448995: case 324:
  1448996:                                             r2 = r7;
  1448997:                                             _closure3_slot6 = r7;
  1448998: case 331: // try_end3
  1448999:                                             r15 = {'value': undefined, 'done': true};
  1449000:                                             return r15;
  1449001: case 339: // try_start_4
  1449002:                                             if(!(r3 !== r5)) { _fun39146_ip = 605; continue _fun39146 }
  1449003: case 346:
  1449004:                                             if(!(r3 !== r4)) { _fun39146_ip = 586; continue _fun39146 }
  1449005: case 353:
  1449006:                                             r15 = _closure3_slot1;
  1449007:                                             r17 = r0.filter;
  1449008:                                             r16 = r13.Boolean;
  1449009:                                             r16 = r17.bind(r0)(r16);
  1449010:                                             _closure2_slot0 = r16;
  1449011:                                             r15 = _closure2_slot0;
  1449012:                                             r15 = r15.length;
  1449013:                                             if(!(r15 !== r14)) { _fun39146_ip = 571; continue _fun39146 }
  1449014: case 393:
  1449015:                                             r15 = _closure3_slot1;
  1449016:                                             r16 = _closure3_slot2;
  1449017:                                             r17 = _closure1_slot51;
  1449018:                                             r18 = r17.gotWatchFiles;
  1449019:                                             r17 = r13.Set;
  1449020:                                             r20 = _closure2_slot0;
  1449021:                                             r19 = r20.map;
  1449022:                                             r15 = function(a0) {
  1449023:                                                 r0 = a0;
  1449024:                                                 r3 = r0.url;
  1449025:                                                 r2 = r3.replace;
  1449026:                                                 r1 = '';
  1449027:                                                 r0 = 'file://';
  1449028:                                                 r0 = r2.bind(r3)(r0, r1);
  1449029:                                                 return r0;
  1449030:                                             };
  1449031:                                             r23 = r19.bind(r20)(r15);
  1449032:                                             r19 = Object.create(r17.prototype);
  1449033:                                             r24 = r19;
  1449034:                                             r15 = new r25[r17](r24, r23);
  1449035:                                             r17 = _closure2_slot23;
  1449036:                                             r16 = _closure2_slot24;
  1449037:                                             r15 = r15 instanceof Object ? r15 : r19;
  1449038:                                             r15 = r18.bind(r10)(r15, r17, r16);
  1449039:                                             r17 = _closure3_slot1;
  1449040:                                             r15 = _closure3_slot2;
  1449041:                                             _closure3_slot4 = r5;
  1449042:                                             r19 = r13.Set;
  1449043:                                             r20 = _closure1_slot0;
  1449044:                                             r18 = r20.map;
  1449045:                                             r16 = function(a0) {
  1449046:                                                 r0 = a0;
  1449047:                                                 r0 = r0.id;
  1449048:                                                 return r0;
  1449049:                                             };
  1449050:                                             r23 = r18.bind(r20)(r16);
  1449051:                                             r18 = Object.create(r19.prototype);
  1449052:                                             r24 = r18;
  1449053:                                             r16 = new r25[r19](r24, r23);
  1449054:                                             r16 = r16 instanceof Object ? r16 : r18;
  1449055:                                             _closure1_slot1 = r16;
  1449056:                                             r15 = _closure1_slot25;
  1449057:                                             r15 = r15.getTransferFiles;
  1449058:                                             r16 = r15.bind(r10)();
  1449059:                                             _closure3_slot5 = r7;
  1449060:                                             r2 = r5;
  1449061:                                             _closure3_slot6 = r5;
  1449062: case 559: // try_end4
  1449063:                                             r15 = {'value': null, 'done': false};
  1449064:                                             r15[0] = r16;
  1449065:                                             return r15;
  1449066: case 571: // try_start_5
  1449067:                                             r2 = r7;
  1449068:                                             _closure3_slot6 = r7;
  1449069: case 578: // try_end5
  1449070:                                             r15 = {'value': undefined, 'done': true};
  1449071:                                             return r15;
  1449072: case 586: // try_start_6
  1449073:                                             r2 = r7;
  1449074:                                             _closure3_slot6 = r7;
  1449075: case 593: // try_end6
  1449076:                                             r15 = {'value': null, 'done': true};
  1449077:                                             r15[0] = r0;
  1449078:                                             return r15;
  1449079: case 605: // try_start_7
  1449080:                                             r2 = r7;
  1449081:                                             _closure3_slot6 = r7;
  1449082:                                             throw r0;
  1449083: case 614:
  1449084:                                             var _closure3_slot2 = r12;
  1449085:                                             var _closure3_slot1 = r15;
  1449086:                                             r19 = _closure3_slot0;
  1449087:                                             var _closure2_slot0 = r10;
  1449088:                                             var _closure2_slot1 = r10;
  1449089:                                             var _closure2_slot2 = r10;
  1449090:                                             var _closure2_slot3 = r10;
  1449091:                                             if(!r19) { _fun39146_ip = 716; continue _fun39146 }
  1449092: case 652:
  1449093:                                             r16 = r19.length;
  1449094:                                             if(!(r16 !== r14)) { _fun39146_ip = 716; continue _fun39146 }
  1449095: case 661:
  1449096:                                             r17 = r13.Promise;
  1449097:                                             r16 = r17.all;
  1449098:                                             r18 = r19.map;
  1449099:                                             r15 = async function(a0) { // Environment: r15
  1449100:                                                 r0 = undefined;
  1449101:                                                 r1 = undefined;
  1449102:                                                 r1 = arguments;
  1449103:                                                 r4 = r1;
  1449104:                                                 r3 = makeAsyncIterator;
  1449105:                                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1449106:                                                     r2 = a0;
  1449107:                                                     var _closure3_slot0 = r2;
  1449108:                                                     r0 = 0;
  1449109:                                                     var _closure3_slot2 = r0;
  1449110:                                                     var _closure3_slot3 = r0;
  1449111:                                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1449112:                                                         _fun39964: for(var _fun39964_ip = 0; ; ) switch(_fun39964_ip) {
  1449113: case 0:
  1449114:                                                             r0 = _closure3_slot3;
  1449115:                                                             r2 = r0;
  1449116:                                                             r4 = 2;
  1449117:                                                             if(!(r0 !== r4)) { _fun39964_ip = 286; continue _fun39964 }
  1449118: case 20:
  1449119:                                                             r0 = arguments[1];
  1449120:                                                             r3 = a0;
  1449121:                                                             r5 = r2;
  1449122:                                                             r6 = 3;
  1449123:                                                             if(!(r5 !== r6)) { _fun39964_ip = 253; continue _fun39964 }
  1449124: case 39: // try_start_0
  1449125:                                                             r2 = r4;
  1449126:                                                             _closure3_slot3 = r4;
  1449127:                                                             r7 = _closure3_slot2;
  1449128:                                                             r5 = 0;
  1449129:                                                             if(!(r5 !== r7)) { _fun39964_ip = 135; continue _fun39964 }
  1449130: case 56:
  1449131:                                                             r5 = 1;
  1449132:                                                             if(!(r3 !== r5)) { _fun39964_ip = 126; continue _fun39964 }
  1449133: case 63:
  1449134:                                                             if(!(r3 !== r4)) { _fun39964_ip = 107; continue _fun39964 }
  1449135: case 67:
  1449136:                                                             r5 = _closure3_slot1;
  1449137:                                                             _env_r5_slot1 = r0;
  1449138:                                                             r8 = _env_r5_slot1;
  1449139:                                                             r7 = null;
  1449140:                                                             if(!r8) { _fun39964_ip = 88; continue _fun39964 }
  1449141: case 84:
  1449142:                                                             r7 = _env_r5_slot0;
  1449143: case 88:
  1449144:                                                             r2 = r6;
  1449145:                                                             _closure3_slot3 = r6;
  1449146: case 95: // try_end0
  1449147:                                                             r5 = {'value': null, 'done': true};
  1449148:                                                             r5[0] = r7;
  1449149:                                                             return r5;
  1449150: case 107: // try_start_1
  1449151:                                                             r2 = r6;
  1449152:                                                             _closure3_slot3 = r6;
  1449153: case 114: // try_end1
  1449154:                                                             r5 = {'value': null, 'done': true};
  1449155:                                                             r5[0] = r0;
  1449156:                                                             return r5;
  1449157: case 126: // try_start_2
  1449158:                                                             r2 = r6;
  1449159:                                                             _closure3_slot3 = r6;
  1449160:                                                             throw r0;
  1449161: case 135:
  1449162:                                                             var _closure3_slot1 = r8;
  1449163:                                                             r5 = _closure3_slot0;
  1449164:                                                             var _closure4_slot0 = r5;
  1449165:                                                             r7 = undefined;
  1449166:                                                             var _closure4_slot1 = r7;
  1449167:                                                             r9 = r5.url;
  1449168:                                                             r8 = r9.replace;
  1449169:                                                             r7 = '';
  1449170:                                                             r5 = 'file://';
  1449171:                                                             r8 = r8.bind(r9)(r5, r7);
  1449172:                                                             r5 = _closure2_slot19;
  1449173:                                                             r5 = r5.default;
  1449174:                                                             r7 = r5.fs;
  1449175:                                                             r5 = r7.exists;
  1449176:                                                             r7 = r5.bind(r7)(r8);
  1449177:                                                             r5 = 1;
  1449178:                                                             _closure3_slot2 = r5;
  1449179:                                                             r2 = r5;
  1449180:                                                             _closure3_slot3 = r5;
  1449181: case 230: // try_end2
  1449182:                                                             r5 = {'value': null, 'done': false};
  1449183:                                                             r5[0] = r7;
  1449184:                                                             return r5;
  1449185: case 242: // catch_target0 // catch_target1 // catch_target2
  1449186:                                                             CatchBlockStart(arg_register=5);
  1449187:                                                             r2 = r6;
  1449188:                                                             _closure3_slot3 = r6;
  1449189:                                                             throw r5;
  1449190: case 253:
  1449191:                                                             r5 = 1;
  1449192:                                                             if(!(r3 !== r5)) { _fun39964_ip = 284; continue _fun39964 }
  1449193: case 260:
  1449194:                                                             if(!(r3 !== r4)) { _fun39964_ip = 272; continue _fun39964 }
  1449195: case 264:
  1449196:                                                             r3 = {'value': undefined, 'done': true};
  1449197:                                                             return r3;
  1449198: case 272:
  1449199:                                                             r3 = {'value': null, 'done': true};
  1449200:                                                             r3[0] = r0;
  1449201:                                                             return r3;
  1449202: case 284:
  1449203:                                                             throw r0;
  1449204: case 286:
  1449205:                                                             r0 = 3;
  1449206:                                                             r2 = r0;
  1449207:                                                             _closure3_slot3 = r0;
  1449208:                                                             r11 = 'Generator functions may not be called on executing generators';
  1449209:                                                             r0 = throwTypeError(r12);
  1449210:                                                         }
  1449211:                                                     };
  1449212:                                                     return r1;
  1449213:                                                 };
  1449214:                                                 r1 = this;
  1449215:                                                 r1 = r3.bind(r0)(r2, r1, r4);
  1449216:                                                 return r1;
  1449217:                                             };
  1449218:                                             r15 = r18.bind(r19)(r15);
  1449219:                                             r16 = r16.bind(r17)(r15);
  1449220:                                             _closure3_slot5 = r5;
  1449221:                                             r2 = r5;
  1449222:                                             _closure3_slot6 = r5;
  1449223: case 704: // try_end7
  1449224:                                             r15 = {'value': null, 'done': false};
  1449225:                                             r15[0] = r16;
  1449226:                                             return r15;
  1449227: case 716: // try_start_8
  1449228:                                             r2 = r7;
  1449229:                                             _closure3_slot6 = r7;
  1449230: case 723: // try_end8
  1449231:                                             r15 = {'value': undefined, 'done': true};
  1449232:                                             return r15;
  1449233: case 731: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
  1449234:                                             CatchBlockStart(arg_register=15);
  1449235:                                             r6 = r15;
  1449236:                                             var _closure3_slot3 = r15;
  1449237:                                             r15 = _closure3_slot4;
  1449238:                                             if(!(r14 !== r15)) { _fun39146_ip = 757; continue _fun39146 }
  1449239: case 748:
  1449240:                                             _closure3_slot5 = r4;
  1449241:                                             _fun39146_ip = 62; continue _fun39146;
  1449242: case 757:
  1449243:                                             r2 = r7;
  1449244:                                             _closure3_slot6 = r7;
  1449245:                                             throw r6;
  1449246: case 766:
  1449247:                                             if(!(r3 !== r5)) { _fun39146_ip = 794; continue _fun39146 }
  1449248: case 770:
  1449249:                                             if(!(r3 !== r4)) { _fun39146_ip = 782; continue _fun39146 }
  1449250: case 774:
  1449251:                                             r3 = {'value': undefined, 'done': true};
  1449252:                                             return r3;
  1449253: case 782:
  1449254:                                             r3 = {'value': null, 'done': true};
  1449255:                                             r3[0] = r0;
  1449256:                                             return r3;
  1449257: case 794:
  1449258:                                             throw r0;
  1449259: case 796:
  1449260:                                             r0 = 3;
  1449261:                                             r2 = r0;
  1449262:                                             _closure3_slot6 = r0;
  1449263:                                             r23 = 'Generator functions may not be called on executing generators';
  1449264:                                             r0 = throwTypeError(r24);
  1449265:                                         }
  1449266:                                     };
  1449267:                                     return r1;
  1449268:                                 };
  1449269:                                 r1 = this;
  1449270:                                 r1 = r3.bind(r0)(r2, r1, r4);
  1449271:                                 return r1;
  1449272:                             };
  1449273:                             r5 = _closure0_slot25;
  1449274:                             r5 = r5.getTransferFiles;
  1449275:                             r0 = undefined;
  1449276:                             r6 = r5.bind(r0)();
  1449277:                             r5 = r6.then;
  1449278:                             r7 = r5.bind(r6)(r9);
  1449279:                             r6 = r7.catch;
  1449280:                             r5 = function(a0) {
  1449281:                                 _fun35942: for(var _fun35942_ip = 0; ; ) switch(_fun35942_ip) {
  1449282: case 0:
  1449283:                                     r5 = a0;
  1449284:                                     r6 = r5.message;
  1449285:                                     r0 = null;
  1449286:                                     r1 = r6 == r0;
  1449287:                                     r0 = undefined;
  1449288:                                     r2 = undefined;
  1449289:                                     if(r1) { _fun35942_ip = 35; continue _fun35942 }
  1449290: case 21:
  1449291:                                     r4 = r6.includes;
  1449292:                                     r3 = 'ApiException: 17';
  1449293:                                     r2 = r4.bind(r6)(r3);
  1449294: case 35:
  1449295:                                     if(r2) { _fun35942_ip = 61; continue _fun35942 }
  1449296: case 38:
  1449297:                                     r2 = global;
  1449298:                                     r4 = r2.console;
  1449299:                                     r3 = r4.error;
  1449300:                                     r2 = 'Startup catch-up failed:';
  1449301:                                     r2 = r3.bind(r4)(r2, r5);
  1449302: case 61:
  1449303:                                     return r0;
  1449304:                                 }
  1449305:                             };
  1449306:                             r5 = r6.bind(r7)(r5);
  1449307:                             r4 = _closure0_slot18;
  1449308:                             r8 = r4.watchEvents;
  1449309:                             r1 = null;
  1449310:                             r2 = r8 == r1;
  1449311:                             r5 = undefined;
  1449312:                             if(r2) { _fun30407_ip = 88; continue _fun30407 }
  1449313: case 73:
  1449314:                             r7 = r8.addListener;
  1449315:                             r6 = 'file-received';
  1449316:                             r5 = r7.bind(r8)(r6, r9);
  1449317: case 88:
  1449318:                             var _closure2_slot0 = r5;
  1449319:                             r8 = r4.watchEvents;
  1449320:                             r1 = r8 == r1;
  1449321:                             r4 = undefined;
  1449322:                             if(r1) { _fun30407_ip = 127; continue _fun30407 }
  1449323: case 107:
  1449324:                             r7 = r8.addListener;
  1449325:                             r6 = 'message';
  1449326:                             r5 = async function(a0, a1) { // Environment: r3
  1449327:                                 r0 = undefined;
  1449328:                                 r1 = undefined;
  1449329:                                 r1 = arguments;
  1449330:                                 r4 = r1;
  1449331:                                 r3 = makeAsyncIterator;
  1449332:                                 r2 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1
  1449333:                                     r2 = a0;
  1449334:                                     var _closure3_slot0 = r2;
  1449335:                                     r2 = a1;
  1449336:                                     var _closure3_slot1 = r2;
  1449337:                                     r0 = 0;
  1449338:                                     var _closure3_slot3 = r0;
  1449339:                                     var _closure3_slot2 = r0;
  1449340:                                     r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1
  1449341:                                         _fun39147: for(var _fun39147_ip = 0; ; ) switch(_fun39147_ip) {
  1449342: case 0:
  1449343:                                             r0 = _closure3_slot2;
  1449344:                                             r2 = r0;
  1449345:                                             r4 = 2;
  1449346:                                             if(!(r0 !== r4)) { _fun39147_ip = 670; continue _fun39147 }
  1449347: case 20:
  1449348:                                             r0 = a1;
  1449349:                                             r3 = a0;
  1449350:                                             r5 = r2;
  1449351:                                             r6 = 3;
  1449352:                                             if(!(r5 !== r6)) { _fun39147_ip = 637; continue _fun39147 }
  1449353: case 39: // try_start_0
  1449354:                                             r2 = r4;
  1449355:                                             _closure3_slot2 = r4;
  1449356:                                             r5 = _closure3_slot3;
  1449357:                                             r9 = 0;
  1449358:                                             if(!(r9 !== r5)) { _fun39147_ip = 110; continue _fun39147 }
  1449359: case 56:
  1449360:                                             r5 = 1;
  1449361:                                             if(!(r3 !== r5)) { _fun39147_ip = 101; continue _fun39147 }
  1449362: case 63:
  1449363:                                             if(!(r3 !== r4)) { _fun39147_ip = 82; continue _fun39147 }
  1449364: case 67:
  1449365:                                             r2 = r6;
  1449366:                                             _closure3_slot2 = r6;
  1449367: case 74: // try_end0
  1449368:                                             r5 = {'value': undefined, 'done': true};
  1449369:                                             return r5;
  1449370: case 82: // try_start_1
  1449371:                                             r2 = r6;
  1449372:                                             _closure3_slot2 = r6;
  1449373: case 89: // try_end1
  1449374:                                             r5 = {'value': null, 'done': true};
  1449375:                                             r5[0] = r0;
  1449376:                                             return r5;
  1449377: case 101: // try_start_2
  1449378:                                             r2 = r6;
  1449379:                                             _closure3_slot2 = r6;
  1449380:                                             throw r0;
  1449381: case 110:
  1449382:                                             r5 = _closure3_slot0;
  1449383:                                             r12 = _closure3_slot1;
  1449384:                                             r10 = r5.log;
  1449385:                                             r8 = null;
  1449386:                                             if(!(r10 == r8)) { _fun39147_ip = 558; continue _fun39147 }
  1449387: case 135:
  1449388:                                             r10 = r5.watch;
  1449389:                                             if(!(r10 != r8)) { _fun39147_ip = 611; continue _fun39147 }
  1449390: case 148:
  1449391:                                             r11 = r5.watch;
  1449392:                                             r10 = 'start';
  1449393:                                             if(!(r11 === r10)) { _fun39147_ip = 176; continue _fun39147 }
  1449394: case 162:
  1449395:                                             r10 = _closure2_slot1;
  1449396:                                             if(!r10) { _fun39147_ip = 459; continue _fun39147 }
  1449397: case 176:
  1449398:                                             r11 = r5.watch;
  1449399:                                             r10 = 'stop';
  1449400:                                             if(!(r11 === r10)) { _fun39147_ip = 204; continue _fun39147 }
  1449401: case 190:
  1449402:                                             r10 = _closure2_slot1;
  1449403:                                             if(r10) { _fun39147_ip = 459; continue _fun39147 }
  1449404: case 204:
  1449405:                                             r10 = r5.watch;
  1449406:                                             r11 = r10[r0];
  1449407:                                             r10 = 'A';
  1449408:                                             if(!(r11 !== r10)) { _fun39147_ip = 329; continue _fun39147 }
  1449409: case 222:
  1449410:                                             r11 = r5.watch;
  1449411:                                             r10 = 'ping';
  1449412:                                             if(!(r11 === r10)) { _fun39147_ip = 611; continue _fun39147 }
  1449413: case 239:
  1449414:                                             if(!(r12 != r8)) { _fun39147_ip = 281; continue _fun39147 }
  1449415: case 243:
  1449416:                                             r13 = _closure1_slot157;
  1449417:                                             r11 = _closure2_slot1;
  1449418:                                             r10 = _closure2_slot23;
  1449419:                                             r11 = r13.bind(r9)(r11, r10);
  1449420:                                             r10 = undefined;
  1449421:                                             r10 = r12.bind(r10)(r11);
  1449422:                                             _fun39147_ip = 611; continue _fun39147;
  1449423: case 281:
  1449424:                                             r11 = _closure1_slot18;
  1449425:                                             r12 = r11.sendMessage;
  1449426:                                             r13 = _closure1_slot157;
  1449427:                                             r11 = _closure2_slot1;
  1449428:                                             r10 = _closure2_slot23;
  1449429:                                             r11 = r13.bind(r9)(r11, r10);
  1449430:                                             r10 = undefined;
  1449431:                                             r10 = r12.bind(r10)(r11);
  1449432:                                             _fun39147_ip = 611; continue _fun39147;
  1449433: case 329:
  1449434:                                             r12 = r5.watch;
  1449435:                                             r11 = r12.substring;
  1449436:                                             r10 = 1;
  1449437:                                             r16 = r11.bind(r12)(r10);
  1449438:                                             r11 = _closure1_slot15;
  1449439:                                             r10 = r11.recordNewData;
  1449440:                                             if(!(r10 != r8)) { _fun39147_ip = 611; continue _fun39147 }
  1449441: case 370:
  1449442:                                             r8 = {'name': 'annotation', 'time': null, 'values': null};
  1449443:                                             r12 = global;
  1449444:                                             r13 = r12.Date;
  1449445:                                             r12 = r13.now;
  1449446:                                             r13 = r12.bind(r13)();
  1449447:                                             r12 = 1000000;
  1449448:                                             r12 = r13 * r12;
  1449449:                                             r8[1] = r12;
  1449450:                                             r12 = {'text': null, 'millisecond_press_duration': 0};
  1449451:                                             r15 = r16.replaceAll;
  1449452:                                             r14 = '';
  1449453:                                             r13 = ',';
  1449454:                                             r13 = r15.bind(r16)(r13, r14);
  1449455:                                             r12[0] = r13;
  1449456:                                             r8[2] = r12;
  1449457:                                             r8 = r10.bind(r11)(r8);
  1449458:                                             _fun39147_ip = 611; continue _fun39147;
  1449459: case 459:
  1449460:                                             r24 = _closure1_slot146;
  1449461:                                             r38 = _closure2_slot1;
  1449462:                                             r37 = _closure2_slot2;
  1449463:                                             r36 = _closure2_slot23;
  1449464:                                             r35 = _closure2_slot24;
  1449465:                                             r32 = _closure2_slot50;
  1449466:                                             r31 = _closure2_slot51;
  1449467:                                             r30 = _closure2_slot52;
  1449468:                                             r29 = _closure2_slot53;
  1449469:                                             r27 = _closure2_slot0;
  1449470:                                             r26 = _closure2_slot13;
  1449471:                                             r25 = _closure2_slot35;
  1449472:                                             r28 = true;
  1449473:                                             r34 = false;
  1449474:                                             r10 = undefined;
  1449475:                                             r33 = function() { // Environment: r10
  1449476:                                                 r0 = undefined;
  1449477:                                                 return r0;
  1449478:                                             };
  1449479:                                             r39 = undefined;
  1449480:                                             r10 = r40[r24](r39, r38, r37, r36, r35, r34, r33, r32, r31, r30, r29, r28, r27, r26, r25);
  1449481:                                             r8 = 1;
  1449482:                                             _closure3_slot3 = r8;
  1449483:                                             r2 = r8;
  1449484:                                             _closure3_slot2 = r8;
  1449485: case 546: // try_end2
  1449486:                                             r8 = {'value': null, 'done': false};
  1449487:                                             r8[0] = r10;
  1449488:                                             return r8;
  1449489: case 558: // try_start_3
  1449490:                                             r10 = _closure2_slot40;
  1449491:                                             if(!r10) { _fun39147_ip = 611; continue _fun39147 }
  1449492: case 569:
  1449493:                                             r8 = _closure2_slot41;
  1449494:                                             if(!(r8 === r9)) { _fun39147_ip = 611; continue _fun39147 }
  1449495: case 577:
  1449496:                                             r7 = _closure1_slot55;
  1449497:                                             r8 = r7.addLogLine;
  1449498:                                             r7 = r5.log;
  1449499:                                             r5 = 'watch: ';
  1449500:                                             r7 = r5 + r7;
  1449501:                                             r5 = undefined;
  1449502:                                             r5 = r8.bind(r5)(r7);
  1449503: case 611:
  1449504:                                             r2 = r6;
  1449505:                                             _closure3_slot2 = r6;
  1449506: case 618: // try_end3
  1449507:                                             r5 = {'value': undefined, 'done': true};
  1449508:                                             return r5;
  1449509: case 626: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1449510:                                             CatchBlockStart(arg_register=5);
  1449511:                                             r2 = r6;
  1449512:                                             _closure3_slot2 = r6;
  1449513:                                             throw r5;
  1449514: case 637:
  1449515:                                             r5 = 1;
  1449516:                                             if(!(r3 !== r5)) { _fun39147_ip = 668; continue _fun39147 }
  1449517: case 644:
  1449518:                                             if(!(r3 !== r4)) { _fun39147_ip = 656; continue _fun39147 }
  1449519: case 648:
  1449520:                                             r3 = {'value': undefined, 'done': true};
  1449521:                                             return r3;
  1449522: case 656:
  1449523:                                             r3 = {'value': null, 'done': true};
  1449524:                                             r3[0] = r0;
  1449525:                                             return r3;
  1449526: case 668:
  1449527:                                             throw r0;
  1449528: case 670:
  1449529:                                             r0 = 3;
  1449530:                                             r2 = r0;
  1449531:                                             _closure3_slot2 = r0;
  1449532:                                             r38 = 'Generator functions may not be called on executing generators';
  1449533:                                             r0 = throwTypeError(r39);
  1449534:                                         }
  1449535:                                     };
  1449536:                                     return r1;
  1449537:                                 };
  1449538:                                 r1 = this;
  1449539:                                 r1 = r3.bind(r0)(r2, r1, r4);
  1449540:                                 return r1;
  1449541:                             };
  1449542:                             r4 = r7.bind(r8)(r6, r5);
  1449543: case 127:
  1449544:                             var _closure2_slot1 = r4;
  1449545:                             r3 = function() { // Environment: r3
  1449546:                                 _fun35944: for(var _fun35944_ip = 0; ; ) switch(_fun35944_ip) {
  1449547: case 0:
  1449548:                                     r3 = _closure2_slot0;
  1449549:                                     r0 = null;
  1449550:                                     if(!(r3 != r0)) { _fun35944_ip = 19; continue _fun35944 }
  1449551: case 13:
  1449552:                                     r1 = undefined;
  1449553:                                     r3 = r3.bind(r1)();
  1449554: case 19:
  1449555:                                     r2 = _closure2_slot1;
  1449556:                                     if(!(r2 != r0)) { _fun35944_ip = 33; continue _fun35944 }
  1449557: case 27:
  1449558:                                     r0 = undefined;
  1449559:                                     r2 = r2.bind(r0)();
  1449560: case 33:
  1449561:                                     r0 = undefined;
  1449562:                                     return r0;
  1449563:                                 }
  1449564:                             };
  1449565:                             return r3;
  1449566:                         }
  1449567:                     };
  1449568:                     r7 = r31.bind(r49)(r7, r9);
  1449569:                     r9 = r3.getSensorEnabled;
  1449570:                     r7 = 'Heart Rate';
  1449571:                     r61 = r9.bind(r4)(r2, r7);
  1449572:                     r9 = r3.getSensorEnabled;
  1449573:                     r7 = 'Wrist Motion';
  1449574:                     r60 = r9.bind(r4)(r2, r7);
  1449575:                     r7 = r3.getSensorEnabled;
  1449576:                     r45 = 'Watch Location';
  1449577:                     r59 = r7.bind(r4)(r2, r45);
  1449578:                     r9 = r3.getSensorEnabled;
  1449579:                     r7 = 'Watch Barometer';
  1449580:                     r57 = r9.bind(r4)(r2, r7);
  1449581:                     r9 = r3.getSensorEnabled;
  1449582:                     r7 = 'Watch Magnetometer';
  1449583:                     r56 = r9.bind(r4)(r2, r7);
  1449584:                     r9 = r3.getSensorEnabled;
  1449585:                     r7 = 'Watch Compass';
  1449586:                     r54 = r9.bind(r4)(r2, r7);
  1449587:                     r9 = r3.getSensorEnabled;
  1449588:                     r7 = 'Watch Microphone';
  1449589:                     r7 = r9.bind(r4)(r2, r7);
  1449590:                     r31 = r49.useEffect;
  1449591:                     r62 = _closure0_slot72;
  1449592:                     r9 = new Array(10);
  1449593:                     r9[0] = r62;
  1449594:                     r9[1] = r61;
  1449595:                     r9[2] = r60;
  1449596:                     r9[3] = r59;
  1449597:                     r9[4] = r57;
  1449598:                     r9[5] = r56;
  1449599:                     r9[6] = r54;
  1449600:                     r9[7] = r7;
  1449601:                     r9[8] = r26;
  1449602:                     r9[9] = r2;
  1449603:                     r7 = function() { // Environment: r22
  1449604:                         _fun30408: for(var _fun30408_ip = 0; ; ) switch(_fun30408_ip) {
  1449605: case 0:
  1449606:                             r4 = _closure0_slot72;
  1449607:                             if(!r4) { _fun30408_ip = 42; continue _fun30408 }
  1449608: case 13:
  1449609:                             r4 = _closure0_slot73;
  1449610:                             if(r4) { _fun30408_ip = 42; continue _fun30408 }
  1449611: case 20:
  1449612:                             r1 = true;
  1449613:                             _closure0_slot73 = r1;
  1449614:                             r5 = _closure1_slot16;
  1449615:                             r1 = undefined;
  1449616:                             r4 = function(a0) {
  1449617:                                 r0 = 1;
  1449618:                                 r1 = a0;
  1449619:                                 r1 = r1 + r0;
  1449620:                                 return r1;
  1449621:                             };
  1449622:                             r4 = r5.bind(r1)(r4);
  1449623: case 42:
  1449624:                             r4 = _closure0_slot158;
  1449625:                             r3 = _closure1_slot1;
  1449626:                             r2 = _closure1_slot23;
  1449627:                             r0 = 0;
  1449628:                             r1 = r4.bind(r0)(r3, r2);
  1449629:                             r1 = undefined;
  1449630:                             return r1;
  1449631:                         }
  1449632:                     };
  1449633:                     r7 = r31.bind(r49)(r7, r9);
  1449634:                     r7 = _closure0_slot172;
  1449635:                     r9 = r7.bind(r25)(r2);
  1449636:                     r31 = r3.getSensorEnabled;
  1449637:                     r7 = 'Camera';
  1449638:                     r7 = r31.bind(r4)(r2, r7);
  1449639:                     if(!r7) { _fun21628_ip = 3044; continue _fun21628 }
  1449640: case 3021:
  1449641:                     r31 = r14 == r27;
  1449642:                     r49 = undefined;
  1449643:                     if(r31) { _fun21628_ip = 3036; continue _fun21628 }
  1449644: case 3030:
  1449645:                     r49 = r14.Camera;
  1449646: case 3036:
  1449647:                     r31 = 'denied';
  1449648:                     r7 = r49 === r31;
  1449649: case 3044:
  1449650:                     r31 = r3.getCoordinatesCloaking;
  1449651:                     r49 = r31.bind(r4)(r2);
  1449652:                     r31 = new Array(0);
  1449653:                     r54 = r3.getStream;
  1449654:                     r54 = r54.bind(r4)(r2);
  1449655:                     r54 = r54.enabled;
  1449656:                     if(!r54) { _fun21628_ip = 3111; continue _fun21628 }
  1449657: case 3078:
  1449658:                     r56 = r31.push;
  1449659:                     r54 = _closure0_slot29;
  1449660:                     r59 = r54.i18n;
  1449661:                     r57 = r59.t;
  1449662:                     r54 = 'stream.enabled';
  1449663:                     r54 = r57.bind(r59)(r54);
  1449664:                     r54 = r56.bind(r31)(r54);
  1449665: case 3111:
  1449666:                     r54 = r55.enabled;
  1449667:                     if(!r54) { _fun21628_ip = 3230; continue _fun21628 }
  1449668: case 3119:
  1449669:                     r57 = r31.push;
  1449670:                     if(!r26) { _fun21628_ip = 3136; continue _fun21628 }
  1449671: case 3127:
  1449672:                     r54 = r50.http;
  1449673:                     if(r54) { _fun21628_ip = 3161; continue _fun21628 }
  1449674: case 3136:
  1449675:                     r54 = _closure0_slot29;
  1449676:                     r60 = r54.i18n;
  1449677:                     r59 = r60.t;
  1449678:                     r56 = 'logger.httpPush';
  1449679:                     r56 = r59.bind(r60)(r56);
  1449680:                     _fun21628_ip = 3187; continue _fun21628;
  1449681: case 3161:
  1449682:                     r60 = _closure0_slot29;
  1449683:                     r62 = r60.i18n;
  1449684:                     r61 = r62.t;
  1449685:                     r59 = 'logger.httpPushDataDropped';
  1449686:                     r56 = r61.bind(r62)(r59);
  1449687:                     r54 = r60;
  1449688: case 3187:
  1449689:                     r56 = r57.bind(r31)(r56);
  1449690:                     r55 = r55.skip;
  1449691:                     if(!r55) { _fun21628_ip = 3230; continue _fun21628 }
  1449692: case 3201:
  1449693:                     r55 = r31.push;
  1449694:                     r57 = r54.i18n;
  1449695:                     r56 = r57.t;
  1449696:                     r54 = 'logger.skipWriting';
  1449697:                     r54 = r56.bind(r57)(r54);
  1449698:                     r54 = r55.bind(r31)(r54);
  1449699: case 3230:
  1449700:                     r54 = r53.enabled;
  1449701:                     if(!r54) { _fun21628_ip = 3308; continue _fun21628 }
  1449702: case 3238:
  1449703:                     r54 = r53.skip;
  1449704:                     if(!r54) { _fun21628_ip = 3308; continue _fun21628 }
  1449705: case 3247:
  1449706:                     r56 = r31.includes;
  1449707:                     r54 = _closure0_slot29;
  1449708:                     r59 = r54.i18n;
  1449709:                     r55 = r59.t;
  1449710:                     r57 = 'logger.skipWriting';
  1449711:                     r55 = r55.bind(r59)(r57);
  1449712:                     r55 = r56.bind(r31)(r55);
  1449713:                     if(r55) { _fun21628_ip = 3308; continue _fun21628 }
  1449714: case 3283:
  1449715:                     r55 = r31.push;
  1449716:                     r56 = r54.i18n;
  1449717:                     r54 = r56.t;
  1449718:                     r54 = r54.bind(r56)(r57);
  1449719:                     r54 = r55.bind(r31)(r54);
  1449720: case 3308:
  1449721:                     r54 = r53.enabled;
  1449722:                     if(!r54) { _fun21628_ip = 3331; continue _fun21628 }
  1449723: case 3316:
  1449724:                     if(!r26) { _fun21628_ip = 3331; continue _fun21628 }
  1449725: case 3319:
  1449726:                     r50 = r50.mqtt;
  1449727:                     if(r50) { _fun21628_ip = 3476; continue _fun21628 }
  1449728: case 3331:
  1449729:                     r50 = r53.enabled;
  1449730:                     if(!r50) { _fun21628_ip = 3348; continue _fun21628 }
  1449731: case 3339:
  1449732:                     r50 = r53.subscribeEnabled;
  1449733:                     if(r50) { _fun21628_ip = 3441; continue _fun21628 }
  1449734: case 3348:
  1449735:                     r50 = r53.enabled;
  1449736:                     if(r50) { _fun21628_ip = 3406; continue _fun21628 }
  1449737: case 3356:
  1449738:                     r50 = r53.subscribeEnabled;
  1449739:                     if(!r50) { _fun21628_ip = 3547; continue _fun21628 }
  1449740: case 3368:
  1449741:                     r54 = r31.push;
  1449742:                     r50 = _closure0_slot29;
  1449743:                     r56 = r50.i18n;
  1449744:                     r55 = r56.t;
  1449745:                     r50 = 'logger.mqttSubscribe';
  1449746:                     r50 = r55.bind(r56)(r50);
  1449747:                     r50 = r54.bind(r31)(r50);
  1449748:                     _fun21628_ip = 3547; continue _fun21628;
  1449749: case 3406:
  1449750:                     r54 = r31.push;
  1449751:                     r50 = _closure0_slot29;
  1449752:                     r56 = r50.i18n;
  1449753:                     r55 = r56.t;
  1449754:                     r50 = 'logger.mqttPush';
  1449755:                     r50 = r55.bind(r56)(r50);
  1449756:                     r50 = r54.bind(r31)(r50);
  1449757:                     _fun21628_ip = 3547; continue _fun21628;
  1449758: case 3441:
  1449759:                     r54 = r31.push;
  1449760:                     r50 = _closure0_slot29;
  1449761:                     r56 = r50.i18n;
  1449762:                     r55 = r56.t;
  1449763:                     r50 = 'logger.mqtt';
  1449764:                     r50 = r55.bind(r56)(r50);
  1449765:                     r50 = r54.bind(r31)(r50);
  1449766:                     _fun21628_ip = 3547; continue _fun21628;
  1449767: case 3476:
  1449768:                     r55 = r31.push;
  1449769:                     r50 = _closure0_slot29;
  1449770:                     r57 = r50.i18n;
  1449771:                     r56 = r57.t;
  1449772:                     r54 = 'logger.mqttPushDataDropped';
  1449773:                     r54 = r56.bind(r57)(r54);
  1449774:                     r54 = r55.bind(r31)(r54);
  1449775:                     r53 = r53.subscribeEnabled;
  1449776:                     if(!r53) { _fun21628_ip = 3547; continue _fun21628 }
  1449777: case 3518:
  1449778:                     r53 = r31.push;
  1449779:                     r55 = r50.i18n;
  1449780:                     r54 = r55.t;
  1449781:                     r50 = 'logger.mqttSubscribe';
  1449782:                     r50 = r54.bind(r55)(r50);
  1449783:                     r50 = r53.bind(r31)(r50);
  1449784: case 3547:
  1449785:                     r50 = r36.isMeshtasticReady;
  1449786:                     r36 = r3.getMeshtastic;
  1449787:                     r36 = r36.bind(r4)(r2);
  1449788:                     r36 = r50.bind(r4)(r36);
  1449789:                     if(!r36) { _fun21628_ip = 3703; continue _fun21628 }
  1449790: case 3575:
  1449791:                     r50 = r31.push;
  1449792:                     if(!r26) { _fun21628_ip = 3587; continue _fun21628 }
  1449793: case 3583:
  1449794:                     if(!(r58 == r27)) { _fun21628_ip = 3612; continue _fun21628 }
  1449795: case 3587:
  1449796:                     r36 = _closure0_slot29;
  1449797:                     r54 = r36.i18n;
  1449798:                     r53 = r54.t;
  1449799:                     r36 = 'logger.meshtasticPush';
  1449800:                     r36 = r53.bind(r54)(r36);
  1449801:                     _fun21628_ip = 3698; continue _fun21628;
  1449802: case 3612:
  1449803:                     r53 = _closure0_slot29;
  1449804:                     r56 = r53.i18n;
  1449805:                     r55 = r56.t;
  1449806:                     r54 = {'time': null};
  1449807:                     r53 = global;
  1449808:                     r53 = r53.Date;
  1449809:                     r57 = Object.create(r53.prototype);
  1449810:                     r80 = r57;
  1449811:                     r79 = r58;
  1449812:                     r53 = new r81[r53](r80, r79);
  1449813:                     r59 = r53 instanceof Object ? r53 : r57;
  1449814:                     r58 = r59.toLocaleTimeString;
  1449815:                     r57 = {'hour': '2-digit', 'minute': '2-digit'};
  1449816:                     r53 = new Array(0);
  1449817:                     r53 = r58.bind(r59)(r53, r57);
  1449818:                     r54[0] = r53;
  1449819:                     r53 = 'logger.meshtasticPushLastSent';
  1449820:                     r36 = r55.bind(r56)(r53, r54);
  1449821: case 3698:
  1449822:                     r36 = r50.bind(r31)(r36);
  1449823: case 3703:
  1449824:                     r36 = 'Precise';
  1449825:                     if(!(r49 !== r36)) { _fun21628_ip = 3774; continue _fun21628 }
  1449826: case 3711:
  1449827:                     r36 = r3.getSensorEnabled;
  1449828:                     r36 = r36.bind(r4)(r2, r47);
  1449829:                     if(r36) { _fun21628_ip = 3741; continue _fun21628 }
  1449830: case 3726:
  1449831:                     r36 = r3.getSensorEnabled;
  1449832:                     r36 = r36.bind(r4)(r2, r45);
  1449833:                     if(!r36) { _fun21628_ip = 3774; continue _fun21628 }
  1449834: case 3741:
  1449835:                     r45 = r31.push;
  1449836:                     r36 = _closure0_slot29;
  1449837:                     r49 = r36.i18n;
  1449838:                     r47 = r49.t;
  1449839:                     r36 = 'logger.coordinatesCloaked';
  1449840:                     r36 = r47.bind(r49)(r36);
  1449841:                     r36 = r45.bind(r31)(r36);
  1449842: case 3774:
  1449843:                     if(!r29) { _fun21628_ip = 3856; continue _fun21628 }
  1449844: case 3777:
  1449845:                     if(!r23) { _fun21628_ip = 3856; continue _fun21628 }
  1449846: case 3780:
  1449847:                     if(r26) { _fun21628_ip = 3856; continue _fun21628 }
  1449848: case 3783:
  1449849:                     r23 = r31.push;
  1449850:                     if(!(r21 != r27)) { _fun21628_ip = 3828; continue _fun21628 }
  1449851: case 3792:
  1449852:                     r29 = _closure0_slot29;
  1449853:                     r45 = r29.i18n;
  1449854:                     r36 = r45.t;
  1449855:                     r29 = {'accuracy': null};
  1449856:                     r29[0] = r21;
  1449857:                     r21 = 'logger.locationPrewarmingAccuracy';
  1449858:                     r21 = r36.bind(r45)(r21, r29);
  1449859:                     _fun21628_ip = 3851; continue _fun21628;
  1449860: case 3828:
  1449861:                     r29 = _closure0_slot29;
  1449862:                     r45 = r29.i18n;
  1449863:                     r36 = r45.t;
  1449864:                     r29 = 'logger.locationPrewarming';
  1449865:                     r21 = r36.bind(r45)(r29);
  1449866: case 3851:
  1449867:                     r21 = r23.bind(r31)(r21);
  1449868: case 3856:
  1449869:                     if(!r0) { _fun21628_ip = 4025; continue _fun21628 }
  1449870: case 3862:
  1449871:                     r0 = r3.getCheckpointHours;
  1449872:                     r0 = r0.bind(r4)(r2);
  1449873:                     r21 = r3.getCheckpointMode;
  1449874:                     r23 = r21.bind(r4)(r2);
  1449875:                     r21 = 'Time of Day';
  1449876:                     if(!(r23 !== r21)) { _fun21628_ip = 3970; continue _fun21628 }
  1449877: case 3892:
  1449878:                     r21 = r31.push;
  1449879:                     r23 = 1;
  1449880:                     if(!(r0 !== r23)) { _fun21628_ip = 3940; continue _fun21628 }
  1449881: case 3904:
  1449882:                     r23 = _closure0_slot29;
  1449883:                     r36 = r23.i18n;
  1449884:                     r29 = r36.t;
  1449885:                     r23 = {'value': null};
  1449886:                     r23[0] = r0;
  1449887:                     r0 = 'logger.checkpointEnabledHours';
  1449888:                     r0 = r29.bind(r36)(r0, r23);
  1449889:                     _fun21628_ip = 3963; continue _fun21628;
  1449890: case 3940:
  1449891:                     r23 = _closure0_slot29;
  1449892:                     r36 = r23.i18n;
  1449893:                     r29 = r36.t;
  1449894:                     r23 = 'logger.checkpointEnabledHour';
  1449895:                     r0 = r29.bind(r36)(r23);
  1449896: case 3963:
  1449897:                     r0 = r21.bind(r31)(r0);
  1449898:                     _fun21628_ip = 4025; continue _fun21628;
  1449899: case 3970:
  1449900:                     r21 = r31.push;
  1449901:                     r0 = _closure0_slot29;
  1449902:                     r36 = r0.i18n;
  1449903:                     r29 = r36.t;
  1449904:                     r23 = {'value': null};
  1449905:                     r0 = r3.getCheckpointScheduleLabel;
  1449906:                     r0 = r0.bind(r4)(r2);
  1449907:                     r23[0] = r0;
  1449908:                     r0 = 'logger.checkpointEnabledSchedule';
  1449909:                     r0 = r29.bind(r36)(r0, r23);
  1449910:                     r0 = r21.bind(r31)(r0);
  1449911: case 4025:
  1449912:                     r21 = r18 == r27;
  1449913:                     r0 = undefined;
  1449914:                     if(r21) { _fun21628_ip = 4039; continue _fun21628 }
  1449915: case 4034:
  1449916:                     r0 = r18.enabled;
  1449917: case 4039:
  1449918:                     if(!r0) { _fun21628_ip = 4075; continue _fun21628 }
  1449919: case 4042:
  1449920:                     r18 = r31.push;
  1449921:                     r0 = _closure0_slot29;
  1449922:                     r23 = r0.i18n;
  1449923:                     r21 = r23.t;
  1449924:                     r0 = 'logger.ntpEnabled';
  1449925:                     r0 = r21.bind(r23)(r0);
  1449926:                     r0 = r18.bind(r31)(r0);
  1449927: case 4075:
  1449928:                     r0 = new Array(0);
  1449929:                     _closure1_slot54 = r0;
  1449930:                     r18 = r3.getActiveFusionModes;
  1449931:                     r29 = r18.bind(r4)(r2);
  1449932:                     r18 = r3.getActiveFusionModes;
  1449933:                     r3 = true;
  1449934:                     r18 = r18.bind(r4)(r2, r3);
  1449935:                     r3 = global;
  1449936:                     r23 = r3.Object;
  1449937:                     r21 = r23.entries;
  1449938:                     r21 = r21.bind(r23)(r29);
  1449939:                     r29 = r21;
  1449940:                     r23 = r29[Symbol.iterator];
  1449941:                     r29 = r23().next;
  1449942:                     r21 = ' is selected but its sensor requirements are not met. It will not run during recording.';
  1449943:                     r36 = '';
  1449944: case 4140:
  1449945:                     r45 = r29;
  1449946:                     r47 = r45().value;
  1449947:                     r45 = r23;
  1449948:                     if(!(r45 !== r4)) { _fun21628_ip = 4327; continue _fun21628 }
  1449949: case 4157: // try_start_0
  1449950:                     r50 = r47;
  1449951:                     r45 = r50[Symbol.iterator];
  1449952:                     r50 = r45().next;
  1449953:                     r47 = r50;
  1449954:                     r53 = r47().value;
  1449955:                     r47 = r45;
  1449956:                     r47 = r47 === r4;
  1449957:                     r49 = undefined;
  1449958:                     if(r47) { _fun21628_ip = 4185; continue _fun21628 }
  1449959: case 4182:
  1449960:                     r49 = r53;
  1449961: case 4185:
  1449962:                     r44 = r49;
  1449963:                     r49 = undefined;
  1449964:                     if(r47) { _fun21628_ip = 4218; continue _fun21628 }
  1449965: case 4193:
  1449966:                     r53 = r50().value;
  1449967:                     r50 = r45;
  1449968:                     r50 = r50 === r4;
  1449969:                     r49 = undefined;
  1449970:                     r47 = r50;
  1449971:                     if(r50) { _fun21628_ip = 4218; continue _fun21628 }
  1449972: case 4212:
  1449973:                     r49 = r53;
  1449974:                     r47 = r50;
  1449975: case 4218:
  1449976:                     r34 = r49;
  1449977:                     if(r47) { _fun21628_ip = 4227; continue _fun21628 }
  1449978: case 4224:
  1449979:                     r45.return();
  1449980: case 4227:
  1449981:                     r45 = _closure0_slot30;
  1449982:                     r47 = r45.FUSION_FILTERS;
  1449983:                     r45 = r34;
  1449984:                     r45 = r47[r45];
  1449985:                     r33 = r45;
  1449986:                     if(!r45) { _fun21628_ip = 4315; continue _fun21628 }
  1449987: case 4250:
  1449988:                     r45 = r44;
  1449989:                     r45 = r18[r45];
  1449990:                     if(r45) { _fun21628_ip = 4297; continue _fun21628 }
  1449991: case 4260:
  1449992:                     r47 = r0.push;
  1449993:                     r45 = r33;
  1449994:                     r49 = r45.label;
  1449995:                     r45 = r3.HermesInternal;
  1449996:                     r45 = r45.concat;
  1449997:                     r45 = r45.bind(r36)(r49, r21);
  1449998:                     r45 = r47.bind(r0)(r45);
  1449999:                     _fun21628_ip = 4315; continue _fun21628;
  1450000: case 4297:
  1450001:                     r47 = r31.push;
  1450002:                     r45 = r33;
  1450003:                     r45 = r45.label;
  1450004:                     r45 = r47.bind(r31)(r45);
  1450005: case 4315:
  1450006:                     _fun21628_ip = 4140; continue _fun21628;
  1450007: case 4320: // try_end0 // catch_target0
  1450008:                     CatchBlockStart(arg_register=21);
  1450009:                     r23.return();
  1450010:                     throw r21;
  1450011: case 4327:
  1450012:                     r18 = r18.location;
  1450013:                     if(!(r18 != r27)) { _fun21628_ip = 4390; continue _fun21628 }
  1450014: case 4336:
  1450015:                     r18 = _closure0_slot31;
  1450016:                     r18 = r18.getRoute;
  1450017:                     r21 = r18.bind(r4)(r2);
  1450018:                     r18 = r21.points;
  1450019:                     r21 = r21.problem;
  1450020:                     if(!(r21 == r27)) { _fun21628_ip = 4376; continue _fun21628 }
  1450021: case 4367:
  1450022:                     r18 = r18.length;
  1450023:                     if(!(r18 === r25)) { _fun21628_ip = 4390; continue _fun21628 }
  1450024: case 4376:
  1450025:                     r21 = r0.push;
  1450026:                     r18 = 'Linear Referencing is selected but there is no usable route. It will not run during recording.';
  1450027:                     r18 = r21.bind(r0)(r18);
  1450028: case 4390:
  1450029:                     if(!r24) { _fun21628_ip = 4528; continue _fun21628 }
  1450030: case 4396:
  1450031:                     if(!(r17 > r25)) { _fun21628_ip = 4528; continue _fun21628 }
  1450032: case 4403:
  1450033:                     r18 = r31.push;
  1450034:                     r21 = 1;
  1450035:                     if(!(r17 !== r21)) { _fun21628_ip = 4451; continue _fun21628 }
  1450036: case 4415:
  1450037:                     r21 = _closure0_slot29;
  1450038:                     r29 = r21.i18n;
  1450039:                     r23 = r29.t;
  1450040:                     r21 = {'count': null};
  1450041:                     r21[0] = r17;
  1450042:                     r17 = 'logger.nRulesEnabled';
  1450043:                     r17 = r23.bind(r29)(r17, r21);
  1450044:                     _fun21628_ip = 4474; continue _fun21628;
  1450045: case 4451:
  1450046:                     r21 = _closure0_slot29;
  1450047:                     r29 = r21.i18n;
  1450048:                     r23 = r29.t;
  1450049:                     r21 = 'logger.oneRuleEnabled';
  1450050:                     r17 = r23.bind(r29)(r21);
  1450051: case 4474:
  1450052:                     r17 = r18.bind(r31)(r17);
  1450053:                     r17 = _closure0_slot59;
  1450054:                     r18 = r17.filterRulesToRelevantSensors;
  1450055:                     r17 = function(a0) { // Environment: r22
  1450056:                         r2 = _closure0_slot38;
  1450057:                         r3 = r2.getSensorEnabled;
  1450058:                         r2 = _closure1_slot23;
  1450059:                         r1 = _closure0_slot51;
  1450060:                         r4 = r1.camelCaseToSpacedTitleCase;
  1450061:                         r0 = undefined;
  1450062:                         r1 = a0;
  1450063:                         r1 = r4.bind(r0)(r1);
  1450064:                         r1 = r3.bind(r0)(r2, r1);
  1450065:                         return r1;
  1450066:                     };
  1450067:                     r17 = r18.bind(r4)(r15, r17);
  1450068:                     r17 = r17.length;
  1450069:                     r15 = r15.length;
  1450070:                     if(!(r17 !== r15)) { _fun21628_ip = 4528; continue _fun21628 }
  1450071: case 4514:
  1450072:                     r17 = r0.push;
  1450073:                     r15 = 'You have rules referring to sensors that are not enabled. As such, they will never be triggered.';
  1450074:                     r15 = r17.bind(r0)(r15);
  1450075: case 4528:
  1450076:                     r50 = undefined;
  1450077:                     if(!r39) { _fun21628_ip = 4559; continue _fun21628 }
  1450078: case 4533:
  1450079:                     r50 = r48.studyName;
  1450080:                     r17 = r48.deliveryMechanism;
  1450081:                     _closure1_slot55 = r17;
  1450082:                     r17 = r48.uploadInstructions;
  1450083:                     _closure1_slot56 = r17;
  1450084: case 4559:
  1450085:                     r17 = r14 == r27;
  1450086:                     r15 = undefined;
  1450087:                     if(r17) { _fun21628_ip = 4574; continue _fun21628 }
  1450088: case 4568:
  1450089:                     r15 = r14.Location;
  1450090: case 4574:
  1450091:                     if(!(r15 != r27)) { _fun21628_ip = 4615; continue _fun21628 }
  1450092: case 4578:
  1450093:                     r17 = r14 == r27;
  1450094:                     r15 = undefined;
  1450095:                     if(r17) { _fun21628_ip = 4593; continue _fun21628 }
  1450096: case 4587:
  1450097:                     r15 = r14.Location;
  1450098: case 4593:
  1450099:                     r14 = 'always';
  1450100:                     if(!(r15 !== r14)) { _fun21628_ip = 4615; continue _fun21628 }
  1450101: case 4601:
  1450102:                     r15 = r0.push;
  1450103:                     r14 = 'Sensor Logger can record sensor data while in the foreground. However, location permission is required for reliable recording in the background.';
  1450104:                     r14 = r15.bind(r0)(r14);
  1450105: case 4615:
  1450106:                     if(!r9) { _fun21628_ip = 4632; continue _fun21628 }
  1450107: case 4618:
  1450108:                     r14 = r0.push;
  1450109:                     r9 = 'You have enabled watch related sensors, but your watch is not reachable.';
  1450110:                     r9 = r14.bind(r0)(r9);
  1450111: case 4632:
  1450112:                     if(!r7) { _fun21628_ip = 4649; continue _fun21628 }
  1450113: case 4635:
  1450114:                     r9 = r0.push;
  1450115:                     r7 = 'You have enabled the camera, but have not granted the permission.';
  1450116:                     r7 = r9.bind(r0)(r7);
  1450117: case 4649:
  1450118:                     r7 = _closure0_slot175;
  1450119:                     r7 = r7.bind(r25)(r2);
  1450120:                     if(r7) { _fun21628_ip = 4675; continue _fun21628 }
  1450121: case 4661:
  1450122:                     r9 = r0.push;
  1450123:                     r7 = 'You may only have up to 10 stored recordings to use Sensor Logger for free. Delete some or consider upgrading.';
  1450124:                     r7 = r9.bind(r0)(r7);
  1450125: case 4675:
  1450126:                     r0 = r0.length;
  1450127:                     r29 = r0 > r25;
  1450128:                     _closure1_slot57 = r29;
  1450129:                     r0 = _closure0_slot38;
  1450130:                     r9 = r0.getData;
  1450131:                     r7 = r2.sensors;
  1450132:                     r34 = r9.bind(r4)(r7, r12, r11);
  1450133:                     r7 = r0.getRssiThreshold;
  1450134:                     r7 = r7.bind(r4)(r2);
  1450135:                     r9 = r3.parseInt;
  1450136:                     r3 = r0.getBluetoothScanningDuration;
  1450137:                     r3 = r3.bind(r4)(r2);
  1450138:                     r3 = r9.bind(r4)(r3);
  1450139:                     _closure1_slot58 = r3;
  1450140:                     r3 = r0.getDecodingEnabled;
  1450141:                     r3 = r3.bind(r4)(r2);
  1450142:                     r0 = r0.getGattMode;
  1450143:                     r0 = r0.bind(r4)(r2);
  1450144:                     _closure1_slot59 = r0;
  1450145:                     r0 = _closure0_slot42;
  1450146:                     r2 = r0.getBluetoothSensors;
  1450147:                     r0 = _closure0_slot80;
  1450148:                     r0 = r0[r7];
  1450149:                     r33 = r2.bind(r4)(r0, r3);
  1450150:                     _closure1_slot60 = r33;
  1450151:                     r9 = _closure0_slot64;
  1450152:                     r3 = r9.jsxs;
  1450153:                     r15 = _closure0_slot13;
  1450154:                     r2 = r15.View;
  1450155:                     r7 = {};
  1450156:                     r23 = _closure0_slot177;
  1450157:                     r78 = r23.container;
  1450158:                     r79 = r7;
  1450159:                     r0 = copyDataProperties(r80, r79);
  1450160:                     r0 = r31.length;
  1450161:                     if(!(r0 === r25)) { _fun21628_ip = 4858; continue _fun21628 }
  1450162: case 4848:
  1450163:                     r0 = r20 != r27;
  1450164:                     r12 = 80;
  1450165:                     if(!r0) { _fun21628_ip = 4861; continue _fun21628 }
  1450166: case 4858:
  1450167:                     r12 = 102;
  1450168: case 4861:
  1450169:                     r11 = function() { // Original name: handleUserInteraction, environment: r22
  1450170:                         _fun30399: for(var _fun30399_ip = 0; ; ) switch(_fun30399_ip) {
  1450171: case 0:
  1450172:                             r5 = _closure0_slot143;
  1450173:                             r3 = 'On & Dim';
  1450174:                             r1 = r5 === r3;
  1450175:                             if(r1) { _fun30399_ip = 26; continue _fun30399 }
  1450176: case 18:
  1450177:                             r3 = 'On & Black';
  1450178:                             r1 = r5 === r3;
  1450179: case 26:
  1450180:                             if(!r1) { _fun30399_ip = 121; continue _fun30399 }
  1450181: case 29:
  1450182:                             r5 = _closure1_slot1;
  1450183:                             if(!r5) { _fun30399_ip = 121; continue _fun30399 }
  1450184: case 39:
  1450185:                             r5 = _closure0_slot142;
  1450186:                             if(!r5) { _fun30399_ip = 65; continue _fun30399 }
  1450187: case 46:
  1450188:                             r5 = global;
  1450189:                             r6 = r5.clearTimeout;
  1450190:                             r5 = _closure0_slot142;
  1450191:                             r1 = undefined;
  1450192:                             r5 = r6.bind(r1)(r5);
  1450193: case 65:
  1450194:                             r6 = _closure0_slot7;
  1450195:                             r5 = r6.restoreSystemBrightnessAsync;
  1450196:                             r5 = r5.bind(r6)();
  1450197:                             r5 = _closure1_slot3;
  1450198:                             r2 = false;
  1450199:                             r1 = undefined;
  1450200:                             r5 = r5.bind(r1)(r2);
  1450201:                             r5 = global;
  1450202:                             r5 = r5.setTimeout;
  1450203:                             r0 = 5000;
  1450204:                             r3 = function() { // Environment: r3
  1450205:                                 _fun35934: for(var _fun35934_ip = 0; ; ) switch(_fun35934_ip) {
  1450206: case 0:
  1450207:                                     r5 = _closure0_slot143;
  1450208:                                     r4 = 'On & Dim';
  1450209:                                     r1 = r5 === r4;
  1450210:                                     if(r1) { _fun35934_ip = 26; continue _fun35934 }
  1450211: case 18:
  1450212:                                     r4 = 'On & Black';
  1450213:                                     r1 = r5 === r4;
  1450214: case 26:
  1450215:                                     if(!r1) { _fun35934_ip = 81; continue _fun35934 }
  1450216: case 29:
  1450217:                                     r5 = _closure1_slot1;
  1450218:                                     if(!r5) { _fun35934_ip = 81; continue _fun35934 }
  1450219: case 39:
  1450220:                                     r6 = _closure0_slot7;
  1450221:                                     r5 = r6.setBrightnessAsync;
  1450222:                                     r0 = 0;
  1450223:                                     r5 = r5.bind(r6)(r0);
  1450224:                                     r6 = _closure0_slot143;
  1450225:                                     r5 = 'On & Black';
  1450226:                                     if(!(r6 === r5)) { _fun35934_ip = 81; continue _fun35934 }
  1450227: case 68:
  1450228:                                     r4 = _closure1_slot3;
  1450229:                                     r2 = true;
  1450230:                                     r1 = undefined;
  1450231:                                     r4 = r4.bind(r1)(r2);
  1450232: case 81:
  1450233:                                     r1 = null;
  1450234:                                     _closure0_slot142 = r1;
  1450235:                                     r1 = undefined;
  1450236:                                     return r1;
  1450237:                                 }
  1450238:                             };
  1450239:                             r3 = r5.bind(r1)(r3, r0);
  1450240:                             _closure0_slot142 = r3;
  1450241: case 121:
  1450242:                             r1 = undefined;
  1450243:                             return r1;
  1450244:                         }
  1450245:                     };
  1450246:                     r0 = {'style': null, 'onTouchStart': null, 'children': null};
  1450247:                     r12 = r12 + r13;
  1450248:                     r7['paddingBottom'] = r12;
  1450249:                     r0[0] = r7;
  1450250:                     r0[1] = r11;
  1450251:                     r13 = r9.jsxs;
  1450252:                     r12 = r15.View;
  1450253:                     r18 = r9.jsx;
  1450254:                     r7 = _closure0_slot35;
  1450255:                     r17 = r7.Prompt;
  1450256:                     r14 = {'title': null, 'isVisible': null, 'setDialog': null, 'defaultValue': null, 'submitButtonText': null, 'cancelButtonText': '', 'autoSubmit': null, 'onSubmit': null, 'primaryColor': null};
  1450257:                     r21 = _closure0_slot29;
  1450258:                     r47 = r21.i18n;
  1450259:                     r45 = r47.t;
  1450260:                     r44 = 'logger.renameRecording';
  1450261:                     r44 = r45.bind(r47)(r44);
  1450262:                     r14[0] = r44;
  1450263:                     r44 = r41 != r27;
  1450264:                     r14[1] = r44;
  1450265:                     r14[2] = r40;
  1450266:                     r44 = r41 == r27;
  1450267:                     r40 = undefined;
  1450268:                     if(r44) { _fun21628_ip = 4978; continue _fun21628 }
  1450269: case 4973:
  1450270:                     r40 = r41.title;
  1450271: case 4978:
  1450272:                     r14[3] = r40;
  1450273:                     r47 = r21.i18n;
  1450274:                     r45 = r47.t;
  1450275:                     if(r39) { _fun21628_ip = 5006; continue _fun21628 }
  1450276: case 4995:
  1450277:                     r40 = 'logger.saveAndExport';
  1450278:                     r40 = r45.bind(r47)(r40);
  1450279:                     _fun21628_ip = 5015; continue _fun21628;
  1450280: case 5006:
  1450281:                     r44 = 'common.continue';
  1450282:                     r40 = r45.bind(r47)(r44);
  1450283: case 5015:
  1450284:                     r14[4] = r40;
  1450285:                     r44 = r41 == r27;
  1450286:                     r40 = undefined;
  1450287:                     if(r44) { _fun21628_ip = 5034; continue _fun21628 }
  1450288: case 5028:
  1450289:                     r40 = r41.autoSubmit;
  1450290: case 5034:
  1450291:                     r14[6] = r40;
  1450292:                     r40 = async function(a0) { // Original name: onSubmit, environment: r22
  1450293:                         r0 = undefined;
  1450294:                         r1 = undefined;
  1450295:                         r1 = arguments;
  1450296:                         r4 = r1;
  1450297:                         r3 = makeAsyncIterator;
  1450298:                         r2 = function* (a0) { // Original name: ?anon_0_onSubmit, environment: r1
  1450299:                             r2 = a0;
  1450300:                             var _closure2_slot0 = r2;
  1450301:                             r0 = 0;
  1450302:                             var _closure2_slot2 = r0;
  1450303:                             var _closure2_slot1 = r0;
  1450304:                             r1 = function* (a0) { // Original name: ?anon_0_onSubmit, environment: r1
  1450305:                                 _fun38134: for(var _fun38134_ip = 0; ; ) switch(_fun38134_ip) {
  1450306: case 0:
  1450307:                                     r0 = _closure2_slot1;
  1450308:                                     r2 = r0;
  1450309:                                     r4 = 2;
  1450310:                                     if(!(r0 !== r4)) { _fun38134_ip = 516; continue _fun38134 }
  1450311: case 20:
  1450312:                                     r0 = arguments[1];
  1450313:                                     r3 = a0;
  1450314:                                     r5 = r2;
  1450315:                                     r6 = 3;
  1450316:                                     if(!(r5 !== r6)) { _fun38134_ip = 483; continue _fun38134 }
  1450317: case 39: // try_start_0
  1450318:                                     r2 = r4;
  1450319:                                     _closure2_slot1 = r4;
  1450320:                                     r5 = _closure2_slot2;
  1450321:                                     r9 = 0;
  1450322:                                     if(!(r9 !== r5)) { _fun38134_ip = 110; continue _fun38134 }
  1450323: case 56:
  1450324:                                     r5 = 1;
  1450325:                                     if(!(r3 !== r5)) { _fun38134_ip = 101; continue _fun38134 }
  1450326: case 63:
  1450327:                                     if(!(r3 !== r4)) { _fun38134_ip = 82; continue _fun38134 }
  1450328: case 67:
  1450329:                                     r2 = r6;
  1450330:                                     _closure2_slot1 = r6;
  1450331: case 74: // try_end0
  1450332:                                     r5 = {'value': undefined, 'done': true};
  1450333:                                     return r5;
  1450334: case 82: // try_start_1
  1450335:                                     r2 = r6;
  1450336:                                     _closure2_slot1 = r6;
  1450337: case 89: // try_end1
  1450338:                                     r5 = {'value': null, 'done': true};
  1450339:                                     r5[0] = r0;
  1450340:                                     return r5;
  1450341: case 101: // try_start_2
  1450342:                                     r2 = r6;
  1450343:                                     _closure2_slot1 = r6;
  1450344:                                     throw r0;
  1450345: case 110:
  1450346:                                     r12 = _closure2_slot0;
  1450347:                                     var _closure2_slot0 = r12;
  1450348:                                     r7 = '';
  1450349:                                     if(!(r12 === r7)) { _fun38134_ip = 138; continue _fun38134 }
  1450350: case 136:
  1450351:                                     r12 = undefined;
  1450352: case 138:
  1450353:                                     var _closure2_slot1 = r12;
  1450354:                                     r17 = _closure1_slot24;
  1450355:                                     r8 = undefined;
  1450356:                                     r7 = function(a0) { // Environment: r5
  1450357:                                         _fun39148: for(var _fun39148_ip = 0; ; ) switch(_fun39148_ip) {
  1450358: case 0:
  1450359:                                             r6 = a0;
  1450360:                                             r8 = _closure2_slot0;
  1450361:                                             r5 = _closure1_slot6;
  1450362:                                             r2 = r5.title;
  1450363:                                             r4 = r6;
  1450364:                                             if(!(r8 !== r2)) { _fun39148_ip = 101; continue _fun39148 }
  1450365: case 29:
  1450366:                                             r2 = _closure0_slot136;
  1450367:                                             r0 = null;
  1450368:                                             r4 = r6;
  1450369:                                             if(!(r2 != r0)) { _fun39148_ip = 101; continue _fun39148 }
  1450370: case 45:
  1450371:                                             r2 = _closure0_slot38;
  1450372:                                             r3 = r2.addCachedNamesValue;
  1450373:                                             r2 = {'name': null, 'latitude': null, 'longitude': null};
  1450374:                                             r2[0] = r8;
  1450375:                                             r8 = _closure0_slot136;
  1450376:                                             r8 = r8.latitude;
  1450377:                                             r2[1] = r8;
  1450378:                                             r7 = _closure0_slot136;
  1450379:                                             r7 = r7.longitude;
  1450380:                                             r2[2] = r7;
  1450381:                                             r0 = undefined;
  1450382:                                             r4 = r3.bind(r0)(r6, r2);
  1450383: case 101:
  1450384:                                             r2 = _closure0_slot38;
  1450385:                                             r3 = r2.updateRecordingName;
  1450386:                                             r12 = _closure2_slot1;
  1450387:                                             r11 = r5.path;
  1450388:                                             r13 = undefined;
  1450389:                                             r10 = r5;
  1450390:                                             r9 = r4;
  1450391:                                             r1 = r14[r3](r13, r12, r11, r10, r9);
  1450392:                                             return r1;
  1450393:                                         }
  1450394:                                     };
  1450395:                                     r7 = r17.bind(r8)(r7);
  1450396:                                     r7 = _closure1_slot43;
  1450397:                                     if(r7) { _fun38134_ip = 271; continue _fun38134 }
  1450398: case 165:
  1450399:                                     r10 = _closure1_slot56;
  1450400:                                     r16 = r10.sharePaths;
  1450401:                                     r10 = {'title': null, 'path': null};
  1450402:                                     r10[0] = r12;
  1450403:                                     r12 = _closure1_slot6;
  1450404:                                     r12 = r12.path;
  1450405:                                     r10[1] = r12;
  1450406:                                     r15 = new Array(1);
  1450407:                                     r15[0] = r10;
  1450408:                                     r7 = _closure1_slot54;
  1450409:                                     r7 = r7.getAggregationFromState;
  1450410:                                     r14 = _closure1_slot23;
  1450411:                                     r21 = r7.bind(r8)(r14);
  1450412:                                     r20 = _closure1_slot8;
  1450413:                                     r22 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
  1450414:                                     r23 = '.zip';
  1450415:                                     r25 = undefined;
  1450416:                                     r24 = r15;
  1450417:                                     r19 = r14;
  1450418:                                     r18 = r17;
  1450419:                                     r7 = r26[r16](r25, r24, r23, r22, r21, r20, r19, r18);
  1450420:                                     r2 = r6;
  1450421:                                     _closure2_slot1 = r6;
  1450422: case 263: // try_end2
  1450423:                                     r7 = {'value': undefined, 'done': true};
  1450424:                                     return r7;
  1450425: case 271: // try_start_3
  1450426:                                     r10 = _closure1_slot37;
  1450427:                                     r13 = null;
  1450428:                                     r12 = r10 == r13;
  1450429:                                     r7 = undefined;
  1450430:                                     if(r12) { _fun38134_ip = 306; continue _fun38134 }
  1450431: case 286:
  1450432:                                     r12 = r10.questionnaire;
  1450433:                                     r13 = r12 == r13;
  1450434:                                     r7 = undefined;
  1450435:                                     if(r13) { _fun38134_ip = 306; continue _fun38134 }
  1450436: case 301:
  1450437:                                     r7 = r12.length;
  1450438: case 306:
  1450439:                                     r5 = async function(a0) { // Original name: next, environment: r5
  1450440:                                         r0 = undefined;
  1450441:                                         r1 = undefined;
  1450442:                                         r1 = arguments;
  1450443:                                         r4 = r1;
  1450444:                                         r3 = makeAsyncIterator;
  1450445:                                         r2 = function* (a0) { // Original name: ?anon_0_next, environment: r1
  1450446:                                             r2 = a0;
  1450447:                                             var _closure3_slot0 = r2;
  1450448:                                             r0 = 0;
  1450449:                                             var _closure3_slot2 = r0;
  1450450:                                             var _closure3_slot3 = r0;
  1450451:                                             r1 = function* (a0) { // Original name: ?anon_0_next, environment: r1
  1450452:                                                 _fun39871: for(var _fun39871_ip = 0; ; ) switch(_fun39871_ip) {
  1450453: case 0:
  1450454:                                                     r0 = _closure3_slot3;
  1450455:                                                     r2 = r0;
  1450456:                                                     r4 = 2;
  1450457:                                                     if(!(r0 !== r4)) { _fun39871_ip = 359; continue _fun39871 }
  1450458: case 20:
  1450459:                                                     r0 = arguments[1];
  1450460:                                                     r3 = a0;
  1450461:                                                     r5 = r2;
  1450462:                                                     r6 = 3;
  1450463:                                                     if(!(r5 !== r6)) { _fun39871_ip = 326; continue _fun39871 }
  1450464: case 39: // try_start_0
  1450465:                                                     r2 = r4;
  1450466:                                                     _closure3_slot3 = r4;
  1450467:                                                     r7 = _closure3_slot2;
  1450468:                                                     r5 = 0;
  1450469:                                                     if(!(r5 !== r7)) { _fun39871_ip = 243; continue _fun39871 }
  1450470: case 59:
  1450471:                                                     r5 = 1;
  1450472:                                                     if(!(r5 !== r7)) { _fun39871_ip = 117; continue _fun39871 }
  1450473: case 66:
  1450474:                                                     if(!(r3 !== r5)) { _fun39871_ip = 108; continue _fun39871 }
  1450475: case 70:
  1450476:                                                     if(!(r3 !== r4)) { _fun39871_ip = 89; continue _fun39871 }
  1450477: case 74:
  1450478:                                                     r2 = r6;
  1450479:                                                     _closure3_slot3 = r6;
  1450480: case 81: // try_end0
  1450481:                                                     r7 = {'value': undefined, 'done': true};
  1450482:                                                     return r7;
  1450483: case 89: // try_start_1
  1450484:                                                     r2 = r6;
  1450485:                                                     _closure3_slot3 = r6;
  1450486: case 96: // try_end1
  1450487:                                                     r7 = {'value': null, 'done': true};
  1450488:                                                     r7[0] = r0;
  1450489:                                                     return r7;
  1450490: case 108: // try_start_2
  1450491:                                                     r2 = r6;
  1450492:                                                     _closure3_slot3 = r6;
  1450493:                                                     throw r0;
  1450494: case 117:
  1450495:                                                     if(!(r3 !== r5)) { _fun39871_ip = 234; continue _fun39871 }
  1450496: case 121:
  1450497:                                                     if(!(r3 !== r4)) { _fun39871_ip = 215; continue _fun39871 }
  1450498: case 125:
  1450499:                                                     r8 = _closure3_slot1;
  1450500:                                                     r18 = _closure1_slot171;
~~~

### Start Recording on Boot Settings callback — pseudo-source 1,186,600–1,186,740

~~~text
  1186600:                             r0 = 0;
  1186601:                             var _closure2_slot3 = r0;
  1186602:                             var _closure2_slot2 = r0;
  1186603:                             r1 = function* (a0) { // Original name: ?anon_0_setValue, environment: r1
  1186604:                                 _fun37880: for(var _fun37880_ip = 0; ; ) switch(_fun37880_ip) {
  1186605: case 0:
  1186606:                                     r0 = _closure2_slot2;
  1186607:                                     r2 = r0;
  1186608:                                     r4 = 2;
  1186609:                                     if(!(r0 !== r4)) { _fun37880_ip = 381; continue _fun37880 }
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
  1186736: case 381:
  1186737:                                     r0 = 3;
  1186738:                                     r2 = r0;
  1186739:                                     _closure2_slot2 = r0;
  1186740:                                     r21 = 'Generator functions may not be called on executing generators';
~~~

### Application deep-link dispatcher — pseudo-source 689,340–689,670

~~~text
   689340:             r12 = r3.Object;
   689341:             r11 = r12.defineProperty;
   689342:             r10 = {'enumerable': true, 'get': null};
   689343:             r9 = function() { // Original name: get, environment: r4
   689344:                 r0 = _closure0_slot48;
   689345:                 return r0;
   689346:             };
   689347:             r10[1] = r9;
   689348:             r9 = 'tickerBannerCallback';
   689349:             r9 = r11.bind(r12)(r6, r9, r10);
   689350:             r12 = r3.Object;
   689351:             r11 = r12.defineProperty;
   689352:             r10 = {'enumerable': true, 'get': null};
   689353:             r9 = function() { // Original name: get, environment: r4
   689354:                 r0 = _closure0_slot49;
   689355:                 return r0;
   689356:             };
   689357:             r10[1] = r9;
   689358:             r9 = 'annotationPromptCallback';
   689359:             r9 = r11.bind(r12)(r6, r9, r10);
   689360:             r9 = function(a0, a1, a2, a3, a4) { // Original name: handleUrl, environment: r4
   689361:                 _fun15543: for(var _fun15543_ip = 0; ; ) switch(_fun15543_ip) {
   689362: case 0:
   689363:                     r4 = a1;
   689364:                     var _closure1_slot0 = r4;
   689365:                     r8 = a2;
   689366:                     var _closure1_slot1 = r8;
   689367:                     r0 = undefined;
   689368:                     r12 = undefined;
   689369:                     r13 = undefined;
   689370:                     r3 = _closure0_slot9;
   689371:                     r5 = r3.handleUrlOrScheme;
   689372:                     r1 = a0;
   689373:                     r6 = r5.bind(r0)(r1);
   689374:                     var _closure1_slot2 = r6;
   689375:                     r5 = r6.startsWith;
   689376:                     r1 = 'sensorlogger://flag/';
   689377:                     r5 = r5.bind(r6)(r1);
   689378:                     if(r5) { _fun15543_ip = 1448; continue _fun15543 }
   689379: case 68:
   689380:                     r9 = r6.startsWith;
   689381:                     r5 = 'sensorlogger://config/';
   689382:                     r5 = r9.bind(r6)(r5);
   689383:                     if(r5) { _fun15543_ip = 1317; continue _fun15543 }
   689384: case 88:
   689385:                     r11 = a3;
   689386:                     r9 = r6.startsWith;
   689387:                     r5 = 'sensorlogger://decoder/';
   689388:                     r9 = r9.bind(r6)(r5);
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
   689407:                     r9 = 'sensorlogger://stop';
   689408:                     r9 = r10.bind(r6)(r9);
   689409:                     if(r9) { _fun15543_ip = 980; continue _fun15543 }
   689410: case 191:
   689411:                     r10 = r6.startsWith;
   689412:                     r9 = 'sensorlogger://key';
   689413:                     r9 = r10.bind(r6)(r9);
   689414:                     if(r9) { _fun15543_ip = 929; continue _fun15543 }
   689415: case 211:
   689416:                     r10 = r6.startsWith;
   689417:                     r9 = 'sensorlogger://joinstudy';
   689418:                     r9 = r10.bind(r6)(r9);
   689419:                     if(r9) { _fun15543_ip = 909; continue _fun15543 }
   689420: case 231:
   689421:                     r10 = a4;
   689422:                     r14 = r6.startsWith;
   689423:                     r9 = 'sensorlogger://sandbox/';
   689424:                     r14 = r14.bind(r6)(r9);
   689425:                     if(r14) { _fun15543_ip = 692; continue _fun15543 }
   689426: case 254:
   689427:                     r15 = r6.startsWith;
   689428:                     r14 = 'sensorlogger://annotate';
   689429:                     r14 = r15.bind(r6)(r14);
   689430:                     if(!r14) { _fun15543_ip = 1659; continue _fun15543 }
   689431: case 274:
   689432:                     if(r10) { _fun15543_ip = 341; continue _fun15543 }
   689433: case 277:
   689434:                     r14 = _closure0_slot8;
   689435:                     r17 = r14.Alert;
   689436:                     r16 = r17.alert;
   689437:                     r14 = _closure0_slot11;
   689438:                     r19 = r14.i18n;
   689439:                     r18 = r19.t;
   689440:                     r15 = 'deepLinks.annotationTitle';
   689441:                     r15 = r18.bind(r19)(r15);
   689442:                     r19 = r14.i18n;
   689443:                     r18 = r19.t;
   689444:                     r14 = 'deepLinks.notRecording';
   689445:                     r14 = r18.bind(r19)(r14);
   689446:                     r14 = r16.bind(r17)(r15, r14);
   689447:                     return r0;
   689448: case 341:
   689449:                     r15 = r6.split;
   689450:                     r14 = '?';
   689451:                     r14 = r15.bind(r6)(r14);
   689452:                     r16 = r14[r0];
   689453:                     r15 = r16.substring;
   689454:                     r14 = 'sensorlogger://annotate/';
   689455:                     r14 = r14.length;
   689456:                     r15 = r15.bind(r16)(r14);
   689457:                     r13 = r15;
   689458: case 382: // try_start_0
   689459:                     r14 = global;
   689460:                     r14 = r14.decodeURIComponent;
   689461:                     r13 = r14.bind(r0)(r15);
   689462:                     _fun15543_ip = 399; continue _fun15543;
   689463: case 397: // try_end0 // catch_target0
   689464:                     CatchBlockStart(arg_register=14);
   689465: case 399:
   689466:                     r14 = r13;
   689467:                     if(r14) { _fun15543_ip = 483; continue _fun15543 }
   689468: case 405:
   689469:                     r16 = _closure0_slot49;
   689470:                     r15 = r16.fn;
   689471:                     r14 = null;
   689472:                     if(!(r15 != r14)) { _fun15543_ip = 448; continue _fun15543 }
   689473: case 420:
   689474:                     r14 = global;
   689475:                     r14 = r14.Date;
   689476:                     r17 = Object.create(r14.prototype);
   689477:                     r24 = r17;
   689478:                     r14 = new r25[r14](r24);
   689479:                     r14 = r14 instanceof Object ? r14 : r17;
   689480:                     r14 = r15.bind(r16)(r14);
   689481: case 448:
   689482:                     r17 = r11.navigate;
   689483:                     r16 = 'TopLevelTabBar';
   689484:                     r15 = {'pop': true};
   689485:                     r14 = {'screen': 'Logger'};
   689486:                     r14 = r17.bind(r11)(r16, r14, r15);
   689487:                     return r0;
   689488: case 483:
   689489:                     r16 = r13;
   689490:                     r15 = r16.replaceAll;
   689491:                     r14 = '';
   689492:                     r13 = ',';
   689493:                     r13 = r15.bind(r16)(r13, r14);
   689494:                     r17 = _closure0_slot18;
   689495:                     r15 = r17.recordNewData;
   689496:                     r16 = null;
   689497:                     if(!(r15 != r16)) { _fun15543_ip = 602; continue _fun15543 }
   689498: case 522:
   689499:                     r14 = {'name': 'annotation', 'time': null, 'values': null};
   689500:                     r18 = global;
   689501:                     r18 = r18.Date;
   689502:                     r19 = Object.create(r18.prototype);
   689503:                     r24 = r19;
   689504:                     r18 = new r25[r18](r24);
   689505:                     r19 = r18 instanceof Object ? r18 : r19;
   689506:                     r18 = r19.getTime;
   689507:                     r19 = r18.bind(r19)();
   689508:                     r18 = 1000000;
   689509:                     r18 = r19 * r18;
   689510:                     r14[1] = r18;
   689511:                     r18 = {'text': null, 'millisecond_press_duration': 0};
   689512:                     r18[0] = r13;
   689513:                     r14[2] = r18;
   689514:                     r14 = r15.bind(r17)(r14);
   689515: case 602:
   689516:                     r15 = _closure0_slot48;
   689517:                     r14 = r15.fn;
   689518:                     if(!(r14 != r16)) { _fun15543_ip = 654; continue _fun15543 }
   689519: case 615:
   689520:                     r16 = _closure0_slot11;
   689521:                     r18 = r16.i18n;
   689522:                     r17 = r18.t;
   689523:                     r16 = {'text': null};
   689524:                     r16[0] = r13;
   689525:                     r13 = 'deepLinks.annotationBanner';
   689526:                     r13 = r17.bind(r18)(r13, r16);
   689527:                     r13 = r14.bind(r15)(r13);
   689528: case 654:
   689529:                     r16 = r11.navigate;
   689530:                     r15 = 'TopLevelTabBar';
   689531:                     r14 = {'pop': true};
   689532:                     r13 = {'screen': 'Logger'};
   689533:                     r13 = r16.bind(r11)(r15, r13, r14);
   689534:                     _fun15543_ip = 1659; continue _fun15543;
   689535: case 692:
   689536:                     r13 = r6.substring;
   689537:                     r9 = r9.length;
   689538:                     r14 = r13.bind(r6)(r9);
   689539:                     r13 = r14.split;
   689540:                     r9 = '?';
   689541:                     r13 = r13.bind(r14)(r9);
   689542:                     r15 = r13;
   689543:                     r9 = r15[Symbol.iterator];
   689544:                     r15 = r9().next;
   689545:                     r13 = r15;
   689546:                     r16 = r13().value;
   689547:                     r13 = r9;
   689548:                     r13 = r13 === r0;
   689549:                     r14 = undefined;
   689550:                     if(r13) { _fun15543_ip = 750; continue _fun15543 }
   689551: case 747:
   689552:                     r14 = r16;
   689553: case 750:
   689554:                     r17 = undefined;
   689555:                     if(r13) { _fun15543_ip = 780; continue _fun15543 }
   689556: case 755:
   689557:                     r16 = r15().value;
   689558:                     r15 = r9;
   689559:                     r15 = r15 === r0;
   689560:                     r17 = undefined;
   689561:                     r13 = r15;
   689562:                     if(r15) { _fun15543_ip = 780; continue _fun15543 }
   689563: case 774:
   689564:                     r17 = r16;
   689565:                     r13 = r15;
   689566: case 780:
   689567:                     if(r13) { _fun15543_ip = 786; continue _fun15543 }
   689568: case 783:
   689569:                     r9.return();
   689570: case 786:
   689571:                     r9 = global;
   689572:                     r13 = r9.Boolean;
   689573:                     r9 = null;
   689574:                     r15 = r17 == r9;
   689575:                     r9 = undefined;
   689576:                     if(r15) { _fun15543_ip = 833; continue _fun15543 }
   689577: case 805:
   689578:                     r16 = r17.split;
   689579:                     r15 = '&';
   689580:                     r17 = r16.bind(r17)(r15);
   689581:                     r16 = r17.includes;
   689582:                     r15 = 's=1';
   689583:                     r9 = r16.bind(r17)(r15);
   689584: case 833:
   689585:                     r9 = r13.bind(r0)(r9);
   689586:                     if(r10) { _fun15543_ip = 876; continue _fun15543 }
   689587: case 841:
   689588:                     r13 = r11.navigate;
   689589:                     r10 = {'peerId': null, 'useSelfHosted': null};
   689590:                     r10[0] = r14;
   689591:                     r10[1] = r9;
   689592:                     r9 = 'Sandbox';
   689593:                     r9 = r13.bind(r11)(r9, r10);
   689594:                     _fun15543_ip = 1659; continue _fun15543;
   689595: case 876:
   689596:                     r9 = _closure0_slot8;
   689597:                     r14 = r9.Alert;
   689598:                     r13 = r14.alert;
   689599:                     r10 = 'Please end the current recording in order to use Sandbox';
   689600:                     r9 = 'Recording in Progress';
   689601:                     r9 = r13.bind(r14)(r9, r10);
   689602:                     _fun15543_ip = 1659; continue _fun15543;
   689603: case 909:
   689604:                     r10 = r11.navigate;
   689605:                     r9 = 'Join Study';
   689606:                     r9 = r10.bind(r11)(r9);
   689607:                     _fun15543_ip = 1659; continue _fun15543;
   689608: case 929:
   689609:                     r10 = r6.substring;
   689610:                     r9 = 'sensorlogger://key?id=';
   689611:                     r9 = r9.length;
   689612:                     r21 = r10.bind(r6)(r9);
   689613:                     r13 = _closure0_slot51;
   689614:                     r9 = r3.getCustomerId;
   689615:                     r22 = r9.bind(r0)(r8);
   689616:                     r20 = false;
   689617:                     r24 = undefined;
   689618:                     r23 = r4;
   689619:                     r9 = r25[r13](r24, r23, r22, r21, r20);
   689620:                     _fun15543_ip = 1659; continue _fun15543;
   689621: case 980:
   689622:                     r13 = _closure0_slot53;
   689623:                     r10 = 'stop';
   689624:                     r9 = 0;
   689625:                     r9 = r13.bind(r9)(r10);
   689626:                     r14 = r11.navigate;
   689627:                     r13 = 'TopLevelTabBar';
   689628:                     r10 = {'pop': true};
   689629:                     r9 = {'screen': 'Logger'};
   689630:                     r9 = r14.bind(r11)(r13, r9, r10);
   689631:                     _fun15543_ip = 1659; continue _fun15543;
   689632: case 1033:
   689633:                     r13 = _closure0_slot53;
   689634:                     r10 = 'start';
   689635:                     r9 = 0;
   689636:                     r9 = r13.bind(r9)(r10);
   689637:                     r14 = r11.navigate;
   689638:                     r13 = 'TopLevelTabBar';
   689639:                     r10 = {'pop': true};
   689640:                     r9 = {'screen': 'Logger'};
   689641:                     r9 = r14.bind(r11)(r13, r9, r10);
   689642:                     _fun15543_ip = 1659; continue _fun15543;
   689643: case 1086:
   689644:                     r13 = _closure0_slot53;
   689645:                     r10 = 'toggle';
   689646:                     r9 = 0;
   689647:                     r9 = r13.bind(r9)(r10);
   689648:                     r14 = r11.navigate;
   689649:                     r13 = 'TopLevelTabBar';
   689650:                     r10 = {'pop': true};
   689651:                     r9 = {'screen': 'Logger'};
   689652:                     r9 = r14.bind(r11)(r13, r9, r10);
   689653:                     _fun15543_ip = 1659; continue _fun15543;
   689654: case 1139:
   689655:                     r13 = _closure0_slot54;
   689656:                     r9 = r3.getCustomerId;
   689657:                     r10 = r9.bind(r0)(r8);
   689658:                     r9 = r3.studyLinkToId;
   689659:                     r9 = r9.bind(r0)(r6);
   689660:                     r9 = r13.bind(r0)(r10, r9, r11);
   689661:                     return r9;
   689662: case 1174:
   689663:                     r9 = r3.getActiveStudy;
   689664:                     r10 = r9.bind(r0)(r8);
   689665:                     r9 = null;
   689666:                     if(!(r10 == r9)) { _fun15543_ip = 1307; continue _fun15543 }
   689667: case 1191:
   689668:                     r9 = r6.substring;
   689669:                     r5 = r5.length;
   689670:                     r9 = r9.bind(r6)(r5);
~~~

## 3. HBC function-table anchors

Function IDs and bytecode offsets are useful independent anchors. They identify compiled functions but do not alone establish caller relationships.

~~~text
=> [Function #21608 keepAwakeOn of 32 bytes]: 3 params @ offset 0x006b8bbb
=> [Function #21609 keepAwakeOff of 109 bytes]: 2 params @ offset 0x006b8bdb
=> [Function #21610 toggleRecording of 32 bytes]: 15 params @ offset 0x006b8c48
=> [Function #21628 LoggerScreen of 6552 bytes]: 2 params @ offset 0x006b98e7
=> [Function #30363 ?anon_0_keepAwakeOn of 30 bytes]: 3 params @ offset 0x007eb7dc
=> [Function #30364 ?anon_0_toggleRecording of 114 bytes]: 15 params @ offset 0x007eb7fa
=> [Function #30365 ?anon_0_toggleRecordingStart of 43 bytes]: 1 params @ offset 0x007eb86c
=> [Function #35905 ?anon_0_keepAwakeOn of 277 bytes]: 3 params @ offset 0x008aa361
=> [Function #35906 ?anon_0_toggleRecording of 312 bytes]: 15 params @ offset 0x008aa476
=> [Function #35907 ?anon_0_toggleRecordingStart of 463 bytes]: 1 params @ offset 0x008aa5ae
=> [Function #35908 ?anon_2_runRecordingStart of 7027 bytes]: 12 params @ offset 0x008aa77d
~~~

## 4. Decompiler diagnostics

- Unknown LoadFromEnvironment register warnings: 6,602
- Unknown StoreToEnvironment register warnings: 1,687
- The log also warns that bytecode version 99 is development/recent and is not formally supported by the current decompiler.

~~~text
WARNING:root:Bytecode version 99 corresponds to a development or recent version of the Hermes bytecode and is not formally supported by the current tool.
~~~

## 5. Raw HBC assembly textual census

This scan records matching lines from the checked-in disassembly. It does not interpret Hermes control flow or closure environments.

- Raw assembly lines decoded: 1,690,105
- keepAwakeOn: 31 line hit(s)
  - Assembly line 137,911: ==> 00000150: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 93764>  # Object: {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recordi
  - Assembly line 138,194: ==> 0000012e: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 77>  # Object: {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas a
  - Assembly line 138,481: ==> 00000154: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 98436>  # Object: {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitl
  - Assembly line 138,766: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 101077>  # Object: {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtit
  - Assembly line 139,051: ==> 00000160: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 103786>  # Object: {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', '
  - Assembly line 139,334: ==> 00000146: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 15268>  # Object: {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläc
  - Assembly line 139,619: ==> 00000132: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 4552>  # Object: {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui s
  - Assembly line 139,904: ==> 00000142: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 7235>  # Object: {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gra
  - Assembly line 140,191: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 112748>  # Object: {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartNam
  - Assembly line 140,476: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 115227>  # Object: {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्ड
  - Assembly line 140,761: ==> 00000144: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 117805>  # Object: {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc 
  - Assembly line 141,046: ==> 00000150: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 119823>  # Object: {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir
- keepAwakeOff: 20 line hit(s)
  - Assembly line 137,911: ==> 00000150: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 93764>  # Object: {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recordi
  - Assembly line 138,194: ==> 0000012e: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 77>  # Object: {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas a
  - Assembly line 138,481: ==> 00000154: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 98436>  # Object: {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitl
  - Assembly line 138,766: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 101077>  # Object: {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtit
  - Assembly line 139,051: ==> 00000160: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 103786>  # Object: {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', '
  - Assembly line 139,334: ==> 00000146: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 15268>  # Object: {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläc
  - Assembly line 139,619: ==> 00000132: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 4552>  # Object: {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui s
  - Assembly line 139,904: ==> 00000142: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 543, UInt16: 7235>  # Object: {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gra
  - Assembly line 140,191: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 112748>  # Object: {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartNam
  - Assembly line 140,476: ==> 00000158: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 115227>  # Object: {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्ड
  - Assembly line 140,761: ==> 00000144: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 117805>  # Object: {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc 
  - Assembly line 141,046: ==> 00000150: <NewObjectWithBufferLong>: <Reg8: 3, UInt32: 543, UInt32: 119823>  # Object: {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir
- setProximityLock: 10 line hit(s)
  - Assembly line 129,350: ==> 000000ae: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 13051>  # Function: [#13051 setProximityLock of 23 bytes]: 2 params @ offset 0x005d2ba2
  - Assembly line 129,351: ==> 000000b3: <PutByIdStrict>: <Reg8: 7, Reg8: 3, UInt8: 11, string_id: 60292>  # String: 'setProximityLock' (Identifier)
  - Assembly line 141,803: ==> 000004e5: <CreateClosure>: <Reg8: 11, Reg8: 1, function_id: 13730>  # Function: [#13730 setProximityLock of 25 bytes]: 3 params @ offset 0x005dda25
  - Assembly line 141,804: ==> 000004ea: <PutByIdStrict>: <Reg8: 6, Reg8: 11, UInt8: 58, string_id: 60292>  # String: 'setProximityLock' (Identifier)
  - Assembly line 563,424: => [Function #13051 "setProximityLock" of 23 bytes]: 2 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x005d2ba2
  - Assembly line 563,430: ==> 00000007: <GetById>: <Reg8: 1, Reg8: 2, UInt8: 0, string_id: 60292>  # String: 'setProximityLock' (Identifier)
  - Assembly line 582,140: => [Function #13730 "setProximityLock" of 25 bytes]: 3 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x005dda25
  - Assembly line 875,689: ==> 00000007: <GetById>: <Reg8: 3, Reg8: 3, UInt8: 0, string_id: 60292>  # String: 'setProximityLock' (Identifier)
  - Assembly line 1,206,843: ==> 00000007: <GetById>: <Reg8: 3, Reg8: 2, UInt8: 0, string_id: 60292>  # String: 'setProximityLock' (Identifier)
  - Assembly line 1,505,178: ==> 0000004e: <GetById>: <Reg8: 7, Reg8: 7, UInt8: 0, string_id: 60292>  # String: 'setProximityLock' (Identifier)
- getKeepAwake: 12 line hit(s)
  - Assembly line 141,797: ==> 000004c4: <CreateClosure>: <Reg8: 11, Reg8: 1, function_id: 13727>  # Function: [#13727 getKeepAwake of 30 bytes]: 2 params @ offset 0x005dd9d2
  - Assembly line 141,798: ==> 000004c9: <PutByIdStrict>: <Reg8: 6, Reg8: 11, UInt8: 55, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
  - Assembly line 217,716: ==> 0000008c: <CreateClosure>: <Reg8: 2, Reg8: 3, function_id: 18677>  # Function: [#18677 getKeepAwakeOptions of 105 bytes]: 1 params @ offset 0x0064c9c6
  - Assembly line 217,718: ==> 00000095: <CreateClosure>: <Reg8: 2, Reg8: 3, function_id: 18678>  # Function: [#18678 getKeepAwakeValMap of 107 bytes]: 1 params @ offset 0x0064ca2f
  - Assembly line 582,091: => [Function #13727 "getKeepAwake" of 30 bytes]: 2 params, frame size=4, strict=1, exc handler=0, debug info=0  @ offset 0x005dd9d2
  - Assembly line 736,249: => [Function #18677 "getKeepAwakeOptions" of 105 bytes]: 1 params, frame size=14, strict=1, exc handler=0, debug info=0  @ offset 0x0064c9c6
  - Assembly line 736,281: => [Function #18678 "getKeepAwakeValMap" of 107 bytes]: 1 params, frame size=14, strict=1, exc handler=0, debug info=0  @ offset 0x0064ca2f
  - Assembly line 737,122: ==> 00000159: <GetById>: <Reg8: 0, Reg8: 4, UInt8: 25, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
  - Assembly line 877,154: ==> 00000772: <GetById>: <Reg8: 0, Reg8: 3, UInt8: 17, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
  - Assembly line 918,465: ==> 000003da: <GetById>: <Reg8: 14, Reg8: 14, UInt8: 17, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
  - Assembly line 1,505,953: ==> 00000803: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 36, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
  - Assembly line 1,507,478: ==> 00000086: <GetById>: <Reg8: 13, Reg8: 10, UInt8: 1, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
- getProximityLock: 5 line hit(s)
  - Assembly line 141,801: ==> 000004da: <CreateClosure>: <Reg8: 11, Reg8: 1, function_id: 13729>  # Function: [#13729 getProximityLock of 28 bytes]: 2 params @ offset 0x005dda09
  - Assembly line 141,802: ==> 000004df: <PutByIdStrict>: <Reg8: 6, Reg8: 11, UInt8: 57, string_id: 48504>  # String: 'getProximityLock' (Identifier)
  - Assembly line 582,123: => [Function #13729 "getProximityLock" of 28 bytes]: 2 params, frame size=4, strict=1, exc handler=0, debug info=0  @ offset 0x005dda09
  - Assembly line 737,124: ==> 00000164: <GetById>: <Reg8: 0, Reg8: 4, UInt8: 26, string_id: 48504>  # String: 'getProximityLock' (Identifier)
  - Assembly line 1,505,958: ==> 0000081a: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 37, string_id: 48504>  # String: 'getProximityLock' (Identifier)
- activateKeepAwakeAsync: 13 line hit(s)
  - Assembly line 213,750: ==> 00000010: <CreateClosure>: <Reg8: 7, Reg8: 2, function_id: 18428>  # Function: [#18428 activateKeepAwakeAsync of 32 bytes]: 1 params @ offset 0x0063ebfc
  - Assembly line 213,773: ==> 00000086: <PutByIdStrict>: <Reg8: 6, Reg8: 7, UInt8: 3, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
  - Assembly line 721,380: ==> 0000001d: <LoadConstString>: <Reg8: 3, string_id: 10835>  # String: '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.' (String)
  - Assembly line 721,389: => [Async function #18428 "activateKeepAwakeAsync" of 32 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063ebfc
  - Assembly line 721,399: ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28322>  # Function: [#28322 ?anon_0_activateKeepAwakeAsync of 36 bytes]: 1 params @ offset 0x0079c553
  - Assembly line 1,163,582: => [Generator function #28322 "?anon_0_activateKeepAwakeAsync" of 36 bytes]: 1 params, frame size=11, strict=1, exc handler=0, debug info=0  @ offset 0x0079c553
  - Assembly line 1,163,592: ==> 00000014: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 34954>  # Function: [#34954 ?anon_0_activateKeepAwakeAsync of 378 bytes]: 1 params @ offset 0x00878634
  - Assembly line 1,444,607: ==> 0000023a: <GetById>: <Reg8: 12, Reg8: 8, UInt8: 15, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
  - Assembly line 1,444,768: ==> 000001a3: <GetById>: <Reg8: 12, Reg8: 11, UInt8: 7, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
  - Assembly line 1,447,165: => [Function #34954 "?anon_0_activateKeepAwakeAsync" of 378 bytes]: 1 params, frame size=20, strict=1, exc handler=1, debug info=0  @ offset 0x00878634
  - Assembly line 1,497,359: ==> 00000179: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 3, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
  - Assembly line 1,505,185: ==> 0000006b: <GetById>: <Reg8: 7, Reg8: 7, UInt8: 1, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
- deactivateKeepAwake: 16 line hit(s)
  - Assembly line 213,752: ==> 00000019: <CreateClosure>: <Reg8: 5, Reg8: 2, function_id: 18429>  # Function: [#18429 deactivateKeepAwake of 32 bytes]: 1 params @ offset 0x0063ec1c
  - Assembly line 213,774: ==> 0000008c: <PutByIdStrict>: <Reg8: 6, Reg8: 5, UInt8: 4, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
  - Assembly line 721,407: => [Async function #18429 "deactivateKeepAwake" of 32 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063ec1c
  - Assembly line 721,417: ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28323>  # Function: [#28323 ?anon_0_deactivateKeepAwake of 36 bytes]: 1 params @ offset 0x0079c577
  - Assembly line 875,706: ==> 00000047: <GetById>: <Reg8: 3, Reg8: 3, UInt8: 2, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
  - Assembly line 1,163,600: => [Generator function #28323 "?anon_0_deactivateKeepAwake" of 36 bytes]: 1 params, frame size=11, strict=1, exc handler=0, debug info=0  @ offset 0x0079c577
  - Assembly line 1,163,610: ==> 00000014: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 34955>  # Function: [#34955 ?anon_0_deactivateKeepAwake of 378 bytes]: 1 params @ offset 0x008787ae
  - Assembly line 1,444,500: ==> 00000058: <GetById>: <Reg8: 9, Reg8: 8, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
  - Assembly line 1,444,688: ==> 00000064: <GetById>: <Reg8: 11, Reg8: 9, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
  - Assembly line 1,447,276: => [Function #34955 "?anon_0_deactivateKeepAwake" of 378 bytes]: 1 params, frame size=20, strict=1, exc handler=1, debug info=0  @ offset 0x008787ae
  - Assembly line 1,494,086: ==> 00000023: <GetById>: <Reg8: 4, Reg8: 4, UInt8: 2, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
  - Assembly line 1,497,306: ==> 00000098: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)

## 6. Interpretation and rebuild guardrails

- Keep Awake/display-awake, brightness/overlay, Proximity Lock, and the background CPU partial wake lock are separate mechanisms.
- A definition of keepAwakeOn/keepAwakeOff or a call to setProximityLock inside one helper does not prove that the Settings mode invokes that helper.
- A getter invocation is not proof of side-effect wiring.
- A same-numbered closure slot in another function is not the same variable. Only parent-environment construction and captured-variable edges can establish identity.
- If the complete source census still fails to expose a call edge, report the original feature as statically unproven / possibly unwired. Do not silently mark it functional or definitively dead while the HBC99 decompiler reports unresolved closure registers.
- No subscription, account-plan or other product restriction belongs in the rebuild contract.

Static findings must remain separate from device/runtime observations. The source trace does not prove physical wake-lock support, successful acquire/release, dim/black rendering, or behavior across Activity lifecycle transitions.
