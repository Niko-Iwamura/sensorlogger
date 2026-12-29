# Bluetooth native scan timeout — Android 1.72

**Target:** original Sensor Logger Android 1.72 base APK only.
**Evidence:** apktool DEX/Smali disassembly generated from the 1.72 base APK by GitHub Actions and retained under analysis/original-apk-1.72/native-smali/acquisition/.
**Status:** the native timeout contract is statically closed. Physical Bluetooth scan timing and OEM/platform behavior remain runtime-open.

## Findings

1. BleManager.scan has the exact bridge signature scan(ReadableArray, double, boolean, ReadableMap, Callback). The second argument is a double, not a millisecond value supplied directly to Android.
2. The method converts that double to an integer with double-to-int, starts the Android BluetoothLeScanner.startScan(...), and then tests the converted integer. A positive integer creates and starts a dv1 timeout thread. Zero or a negative integer skips creation of the timeout thread.
3. dv1.run multiplies the integer by 1000, converts it to a long, and calls Thread.sleep. The timeout is therefore measured in whole seconds by this implementation (fractional values are truncated before the timer is created).
4. After the sleep, dv1 dispatches si7 Runnable case 12 onto the UI thread. The dispatcher's packed-switch table maps value 12 to :pswitch_10, the BLE stop handler.
5. The stop handler compares the scan manager's current AtomicInteger generation with the token captured by dv1. A stale timer from an earlier scan does not stop a newer scan. For the current generation, it checks that Bluetooth is ON, obtains the scanner, calls BluetoothLeScanner.stopScan(callback) when available, marks the manager's scanning state, and emits onStopScan with status 10.
6. The InterruptedException catch in dv1.run falls through to the UI-thread dispatch; interruption does not cancel the stop path in this implementation.
7. Combining this native contract with the raw-HBC argument audit, the discovery setting reaches BleManager.scan as the second positional argument: discovery startScan explicit argument a3 → HBC bleScan(a0) → native scan(..., double, ...). The recording-start call supplies 0 in the same position, so it does not schedule an automatic timeout and is stopped by recording teardown.

**Rebuild implication:** preserve the useful distinction between a bounded discovery scan and a recording scan that remains active until explicit teardown. Do not copy the original app's input range as a product limit; only validate that the value is representable and compatible with the platform timer implementation.

**Runtime boundary:** static source proves the code path and its requested delay. It does not prove that Android/OEM Bluetooth scanning begins immediately, runs continuously for the full requested period, or emits the stop event at an exact wall-clock instant. Verify with a physical-device fixture, including Bluetooth toggles and a second scan starting before an older timeout expires.

## Source provenance

- smali_classes2/it/innove/BleManager.smali — BleManager.scan bridge method.
- smali_classes2/dv1.smali — timeout-thread constructor and run().
- smali/si7.smali — UI-thread timeout dispatch and scan-generation guard.

## BleManager.scan — exact bridge signature and complete method body

~~~smali
.method public scan(Lcom/facebook/react/bridge/ReadableArray;DZLcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V
    .locals 17
    .annotation runtime Lcom/facebook/react/bridge/ReactMethod;
    .end annotation

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p5

    .line 6
    .line 7
    move-object/from16 v3, p6

    .line 8
    .line 9
    const-string v4, "RNBleManager"

    .line 10
    .line 11
    const-string v5, "scan"

    .line 12
    .line 13
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    invoke-direct {v0}, Lit/innove/BleManager;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    if-nez v4, :cond_0

    .line 21
    .line 22
    const-string v0, "RNBleManager"

    .line 23
    .line 24
    const-string v1, "No bluetooth support"

    .line 25
    .line 26
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    const-string v0, "No bluetooth support"

    .line 30
    .line 31
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-interface {v3, v0}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    invoke-direct {v0}, Lit/innove/BleManager;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    if-nez v4, :cond_1

    .line 48
    .line 49
    goto/16 :goto_6

    .line 50
    .line 51
    :cond_1
    iget-object v4, v0, Lit/innove/BleManager;->peripherals:Ljava/util/Map;

    .line 52
    .line 53
    monitor-enter v4

    .line 54
    :try_start_0
    iget-object v5, v0, Lit/innove/BleManager;->peripherals:Ljava/util/Map;

    .line 55
    .line 56
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    if-eqz v6, :cond_3

    .line 69
    .line 70
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    check-cast v6, Ljava/util/Map$Entry;

    .line 75
    .line 76
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v7

    .line 80
    check-cast v7, Lit/innove/h;

    .line 81
    .line 82
    iget-boolean v7, v7, Lit/innove/h;->e:Z

    .line 83
    .line 84
    if-nez v7, :cond_2

    .line 85
    .line 86
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    check-cast v6, Lit/innove/h;

    .line 91
    .line 92
    iget-boolean v6, v6, Lit/innove/h;->f:Z

    .line 93
    .line 94
    if-nez v6, :cond_2

    .line 95
    .line 96
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 97
    .line 98
    .line 99
    goto :goto_0

    .line 100
    :catchall_0
    move-exception v0

    .line 101
    goto/16 :goto_7

    .line 102
    .line 103
    :cond_3
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    iget-object v0, v0, Lit/innove/BleManager;->scanManager:Lit/innove/i;

    .line 105
    .line 106
    if-eqz v0, :cond_13

    .line 107
    .line 108
    move-wide/from16 v4, p2

    .line 109
    .line 110
    double-to-int v4, v4

    .line 111
    check-cast v0, Lit/innove/e;

    .line 112
    .line 113
    const-string v5, "manufacturerId"

    .line 114
    .line 115
    const-string v6, "exactAdvertisingName"

    .line 116
    .line 117
    const-string v7, "phy"

    .line 118
    .line 119
    const-string v8, "reportDelay"

    .line 120
    .line 121
    const-string v9, "callbackType"

    .line 122
    .line 123
    const-string v10, "matchMode"

    .line 124
    .line 125
    const-string v11, "numberOfMatches"

    .line 126
    .line 127
    const-string v12, "scanMode"

    .line 128
    .line 129
    const-string v13, "legacy"

    .line 130
    .line 131
    const-string v14, "manufacturerData"

    .line 132
    .line 133
    const-string v15, "RNBleManager"

    .line 134
    .line 135
    move/from16 p0, v4

    .line 136
    .line 137
    new-instance v4, Landroid/bluetooth/le/ScanSettings$Builder;

    .line 138
    .line 139
    invoke-direct {v4}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    .line 140
    .line 141
    .line 142
    move-object/from16 p2, v0

    .line 143
    .line 144
    new-instance v0, Ljava/util/ArrayList;

    .line 145
    .line 146
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .line 148
    .line 149
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 150
    .line 151
    move-object/from16 p3, v5

    .line 152
    .line 153
    const/16 v5, 0x1a

    .line 154
    .line 155
    if-lt v3, v5, :cond_4

    .line 156
    .line 157
    invoke-interface {v2, v13}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 158
    .line 159
    .line 160
    move-result v16

    .line 161
    if-eqz v16, :cond_4

    .line 162
    .line 163
    invoke-interface {v2, v13}, Lcom/facebook/react/bridge/ReadableMap;->getBoolean(Ljava/lang/String;)Z

    .line 164
    .line 165
    .line 166
    move-result v13

    .line 167
    invoke-static {v4, v13}, Lx61;->p(Landroid/bluetooth/le/ScanSettings$Builder;Z)V

    .line 168
    .line 169
    .line 170
    :cond_4
    invoke-interface {v2, v12}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 171
    .line 172
    .line 173
    move-result v13

    .line 174
    if-eqz v13, :cond_5

    .line 175
    .line 176
    invoke-interface {v2, v12}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 177
    .line 178
    .line 179
    move-result v12

    .line 180
    invoke-virtual {v4, v12}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 181
    .line 182
    .line 183
    :cond_5
    invoke-interface {v2, v11}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 184
    .line 185
    .line 186
    move-result v12

    .line 187
    if-eqz v12, :cond_6

    .line 188
    .line 189
    invoke-interface {v2, v11}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 190
    .line 191
    .line 192
    move-result v11

    .line 193
    invoke-virtual {v4, v11}, Landroid/bluetooth/le/ScanSettings$Builder;->setNumOfMatches(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 194
    .line 195
    .line 196
    :cond_6
    invoke-interface {v2, v10}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 197
    .line 198
    .line 199
    move-result v11

    .line 200
    if-eqz v11, :cond_7

    .line 201
    .line 202
    invoke-interface {v2, v10}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 203
    .line 204
    .line 205
    move-result v10

    .line 206
    invoke-virtual {v4, v10}, Landroid/bluetooth/le/ScanSettings$Builder;->setMatchMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 207
    .line 208
    .line 209
    :cond_7
    invoke-interface {v2, v9}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 210
    .line 211
    .line 212
    move-result v10

    .line 213
    if-eqz v10, :cond_8

    .line 214
    .line 215
    invoke-interface {v2, v9}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    invoke-virtual {v4, v9}, Landroid/bluetooth/le/ScanSettings$Builder;->setCallbackType(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 220
    .line 221
    .line 222
    :cond_8
    invoke-interface {v2, v8}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 223
    .line 224
    .line 225
    move-result v9

    .line 226
    if-eqz v9, :cond_9

    .line 227
    .line 228
    invoke-interface {v2, v8}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 229
    .line 230
    .line 231
    move-result v8

    .line 232
    int-to-long v8, v8

    .line 233
    invoke-virtual {v4, v8, v9}, Landroid/bluetooth/le/ScanSettings$Builder;->setReportDelay(J)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 234
    .line 235
    .line 236
    :cond_9
    if-lt v3, v5, :cond_b

    .line 237
    .line 238
    invoke-interface {v2, v7}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 239
    .line 240
    .line 241
    move-result v3

    .line 242
    if-eqz v3, :cond_b

    .line 243
    .line 244
    invoke-interface {v2, v7}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 245
    .line 246
    .line 247
    move-result v3

    .line 248
    const/4 v5, 0x3

    .line 249
    if-ne v3, v5, :cond_a

    .line 250
    .line 251
    invoke-virtual/range {p2 .. p2}, Lit/innove/i;->a()Landroid/bluetooth/BluetoothAdapter;

    .line 252
    .line 253
    .line 254
    move-result-object v5

    .line 255
    invoke-static {v5}, Lx61;->u(Landroid/bluetooth/BluetoothAdapter;)Z

    .line 256
    .line 257
    .line 258
    move-result v5

    .line 259
    if-eqz v5, :cond_a

    .line 260
    .line 261
    invoke-static {v4}, Lx61;->o(Landroid/bluetooth/le/ScanSettings$Builder;)V

    .line 262
    .line 263
    .line 264
    :cond_a
    const/4 v5, 0x2

    .line 265
    if-ne v3, v5, :cond_b

    .line 266
    .line 267
    invoke-virtual/range {p2 .. p2}, Lit/innove/i;->a()Landroid/bluetooth/BluetoothAdapter;

    .line 268
    .line 269
    .line 270
    move-result-object v3

    .line 271
    invoke-static {v3}, Lx61;->D(Landroid/bluetooth/BluetoothAdapter;)Z

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    if-eqz v3, :cond_b

    .line 276
    .line 277
    invoke-static {v4}, Lx61;->B(Landroid/bluetooth/le/ScanSettings$Builder;)V

    .line 278
    .line 279
    .line 280
    :cond_b
    invoke-interface {v1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 281
    .line 282
    .line 283
    move-result v3

    .line 284
    const/4 v5, 0x0

    .line 285
    if-lez v3, :cond_c

    .line 286
    .line 287
    move v3, v5

    .line 288
    :goto_1
    invoke-interface {v1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 289
    .line 290
    .line 291
    move-result v7

    .line 292
    if-ge v3, v7, :cond_c

    .line 293
    .line 294
    new-instance v7, Landroid/bluetooth/le/ScanFilter$Builder;

    .line 295
    .line 296
    invoke-direct {v7}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 297
    .line 298
    .line 299
    new-instance v8, Landroid/os/ParcelUuid;

    .line 300
    .line 301
    invoke-interface {v1, v3}, Lcom/facebook/react/bridge/ReadableArray;->getString(I)Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v9

    .line 305
    invoke-static {v9}, Laua;->b(Ljava/lang/String;)Ljava/util/UUID;

    .line 306
    .line 307
    .line 308
    move-result-object v9

    .line 309
    invoke-direct {v8, v9}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {v7, v8}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 313
    .line 314
    .line 315
    move-result-object v7

    .line 316
    invoke-virtual {v7}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    .line 317
    .line 318
    .line 319
    move-result-object v7

    .line 320
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    .line 322
    .line 323
    new-instance v7, Ljava/lang/StringBuilder;

    .line 324
    .line 325
    const-string v8, "Filter service: "

    .line 326
    .line 327
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    invoke-interface {v1, v3}, Lcom/facebook/react/bridge/ReadableArray;->getString(I)Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v8

    .line 334
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    .line 336
    .line 337
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v7

    .line 341
    invoke-static {v15, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    .line 343
    .line 344
    add-int/lit8 v3, v3, 0x1

    .line 345
    .line 346
    goto :goto_1

    .line 347
    :cond_c
    invoke-interface {v2, v6}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 348
    .line 349
    .line 350
    move-result v1

    .line 351
    if-eqz v1, :cond_d

    .line 352
    .line 353
    invoke-interface {v2, v6}, Lcom/facebook/react/bridge/ReadableMap;->getArray(Ljava/lang/String;)Lcom/facebook/react/bridge/ReadableArray;

    .line 354
    .line 355
    .line 356
    move-result-object v1

    .line 357
    invoke-interface {v1}, Lcom/facebook/react/bridge/ReadableArray;->toArrayList()Ljava/util/ArrayList;

    .line 358
    .line 359
    .line 360
    move-result-object v1

    .line 361
    new-instance v3, Ljava/lang/StringBuilder;

    .line 362
    .line 363
    const-string v6, "Filter on advertising names:"

    .line 364
    .line 365
    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 369
    .line 370
    .line 371
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v3

    .line 375
    invoke-static {v15, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    .line 377
    .line 378
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 379
    .line 380
    .line 381
    move-result-object v1

    .line 382
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 383
    .line 384
    .line 385
    move-result v3

    .line 386
    if-eqz v3, :cond_d

    .line 387
    .line 388
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v3

    .line 392
    new-instance v6, Landroid/bluetooth/le/ScanFilter$Builder;

    .line 393
    .line 394
    invoke-direct {v6}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v3

    .line 401
    invoke-virtual {v6, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceName(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 402
    .line 403
    .line 404
    move-result-object v3

    .line 405
    invoke-virtual {v3}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    .line 406
    .line 407
    .line 408
    move-result-object v3

    .line 409
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 410
    .line 411
    .line 412
    goto :goto_2

    .line 413
    :cond_d
    invoke-interface {v2, v14}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 414
    .line 415
    .line 416
    move-result v1

    .line 417
    if-eqz v1, :cond_11

    .line 418
    .line 419
    invoke-interface {v2, v14}, Lcom/facebook/react/bridge/ReadableMap;->getMap(Ljava/lang/String;)Lcom/facebook/react/bridge/ReadableMap;

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    if-eqz v1, :cond_11

    .line 424
    .line 425
    move-object/from16 v2, p3

    .line 426
    .line 427
    invoke-interface {v1, v2}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    .line 428
    .line 429
    .line 430
    move-result v3

    .line 431
    if-eqz v3, :cond_11

    .line 432
    .line 433
    invoke-interface {v1, v2}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    .line 434
    .line 435
    .line 436
    move-result v2

    .line 437
    invoke-interface {v1, v14}, Lcom/facebook/react/bridge/ReadableMap;->getArray(Ljava/lang/String;)Lcom/facebook/react/bridge/ReadableArray;

    .line 438
    .line 439
    .line 440
    move-result-object v3

    .line 441
    const-string v6, "manufacturerDataMask"

    .line 442
    .line 443
    invoke-interface {v1, v6}, Lcom/facebook/react/bridge/ReadableMap;->getArray(Ljava/lang/String;)Lcom/facebook/react/bridge/ReadableArray;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    new-array v6, v5, [B

    .line 448
    .line 449
    new-array v7, v5, [B

    .line 450
    .line 451
    if-eqz v3, :cond_e

    .line 452
    .line 453
    invoke-interface {v3}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 454
    .line 455
    .line 456
    move-result v6

    .line 457
    new-array v6, v6, [B

    .line 458
    .line 459
    move v8, v5

    .line 460
    :goto_3
    invoke-interface {v3}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 461
    .line 462
    .line 463
    move-result v9

    .line 464
    if-ge v8, v9, :cond_e

    .line 465
    .line 466
    invoke-interface {v3, v8}, Lcom/facebook/react/bridge/ReadableArray;->getInt(I)I

    .line 467
    .line 468
    .line 469
    move-result v9

    .line 470
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 471
    .line 472
    .line 473
    move-result-object v9

    .line 474
    invoke-virtual {v9}, Ljava/lang/Integer;->byteValue()B

    .line 475
    .line 476
    .line 477
    move-result v9

    .line 478
    aput-byte v9, v6, v8

    .line 479
    .line 480
    add-int/lit8 v8, v8, 0x1

    .line 481
    .line 482
    goto :goto_3

    .line 483
    :cond_e
    if-eqz v1, :cond_f

    .line 484
    .line 485
    invoke-interface {v1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 486
    .line 487
    .line 488
    move-result v3

    .line 489
    new-array v7, v3, [B

    .line 490
    .line 491
    move v3, v5

    .line 492
    :goto_4
    invoke-interface {v1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 493
    .line 494
    .line 495
    move-result v8

    .line 496
    if-ge v3, v8, :cond_f

    .line 497
    .line 498
    invoke-interface {v1, v3}, Lcom/facebook/react/bridge/ReadableArray;->getInt(I)I

    .line 499
    .line 500
    .line 501
    move-result v8

    .line 502
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 503
    .line 504
    .line 505
    move-result-object v8

    .line 506
    invoke-virtual {v8}, Ljava/lang/Integer;->byteValue()B

    .line 507
    .line 508
    .line 509
    move-result v8

    .line 510
    aput-byte v8, v7, v3

    .line 511
    .line 512
    add-int/lit8 v3, v3, 0x1

    .line 513
    .line 514
    goto :goto_4

    .line 515
    :cond_f
    array-length v1, v6

    .line 516
    array-length v3, v7

    .line 517
    if-eq v1, v3, :cond_10

    .line 518
    .line 519
    const-string v0, "manufacturerData and manufacturerDataMask must have the same length"

    .line 520
    .line 521
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 522
    .line 523
    .line 524
    move-result-object v0

    .line 525
    move-object/from16 v3, p6

    .line 526
    .line 527
    invoke-interface {v3, v0}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 528
    .line 529
    .line 530
    return-void

    .line 531
    :cond_10
    move-object/from16 v3, p6

    .line 532
    .line 533
    const-string v1, "Filter on manufacturerId: %d; manufacturerData: %s; manufacturerDataMask: %s"

    .line 534
    .line 535
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 536
    .line 537
    .line 538
    move-result-object v8

    .line 539
    invoke-static {v6}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v9

    .line 543
    invoke-static {v7}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    .line 544
    .line 545
    .line 546
    move-result-object v10

    .line 547
    filled-new-array {v8, v9, v10}, [Ljava/lang/Object;

    .line 548
    .line 549
    .line 550
    move-result-object v8

    .line 551
    invoke-static {v1, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    .line 557
    .line 558
    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    .line 559
    .line 560
    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 561
    .line 562
    .line 563
    invoke-virtual {v1, v2, v6, v7}, Landroid/bluetooth/le/ScanFilter$Builder;->setManufacturerData(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 564
    .line 565
    .line 566
    move-result-object v1

    .line 567
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    .line 568
    .line 569
    .line 570
    move-result-object v1

    .line 571
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 572
    .line 573
    .line 574
    goto :goto_5

    .line 575
    :cond_11
    move-object/from16 v3, p6

    .line 576
    .line 577
    :goto_5
    invoke-virtual/range {p2 .. p2}, Lit/innove/i;->a()Landroid/bluetooth/BluetoothAdapter;

    .line 578
    .line 579
    .line 580
    move-result-object v1

    .line 581
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    .line 582
    .line 583
    .line 584
    move-result-object v1

    .line 585
    invoke-virtual {v4}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    .line 586
    .line 587
    .line 588
    move-result-object v2

    .line 589
    move-object/from16 v4, p2

    .line 590
    .line 591
    iget-object v6, v4, Lit/innove/e;->f:Lev1;

    .line 592
    .line 593
    invoke-virtual {v1, v0, v2, v6}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    .line 594
    .line 595
    .line 596
    const/4 v0, 0x1

    .line 597
    iput-boolean v0, v4, Lit/innove/e;->e:Z

    .line 598
    .line 599
    if-lez p0, :cond_12

    .line 600
    .line 601
    new-instance v0, Ldv1;

    .line 602
    .line 603
    move/from16 v1, p0

    .line 604
    .line 605
    invoke-direct {v0, v4, v1}, Ldv1;-><init>(Lit/innove/e;I)V

    .line 606
    .line 607
    .line 608
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 609
    .line 610
    .line 611
    :cond_12
    new-array v0, v5, [Ljava/lang/Object;

    .line 612
    .line 613
    invoke-interface {v3, v0}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 614
    .line 615
    .line 616
    :cond_13
    :goto_6
    return-void

    .line 617
    :goto_7
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 618
    throw v0
.end method
~~~

## dv1 constructor — scan-generation token

~~~smali
.method public constructor <init>(Lit/innove/e;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldv1;->c:Lit/innove/e;

    .line 2
    .line 3
    iput p2, p0, Ldv1;->b:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 6
    .line 7
    .line 8
    iget-object p1, p1, Lit/innove/i;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    iput p1, p0, Ldv1;->a:I

    .line 15
    .line 16
    return-void
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
.end method
~~~

## dv1.run — seconds-to-milliseconds sleep and UI dispatch

~~~smali
.method public final run()V
    .locals 2

    .line 1
    :try_start_0
    iget v0, p0, Ldv1;->b:I

    .line 2
    .line 3
    mul-int/lit16 v0, v0, 0x3e8

    .line 4
    .line 5
    int-to-long v0, v0

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    .line 9
    :catch_0
    new-instance v0, Lsi7;

    .line 10
    .line 11
    const/16 v1, 0xc

    .line 12
    .line 13
    invoke-direct {v0, v1, p0}, Lsi7;-><init>(ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-static {v0}, Lcom/facebook/react/bridge/UiThreadUtil;->runOnUiThread(Ljava/lang/Runnable;)Z

    .line 17
    .line 18
    .line 19
    return-void
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
.end method
~~~

## si7.run — Runnable switch dispatch

~~~smali
.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Lsi7;->a:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, 0x2

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x0

    .line 9
~~~

## si7.run :pswitch_10 — guarded BLE stop and event

~~~smali
    :pswitch_10
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 622
    .line 623
    check-cast v0, Ldv1;

    .line 624
    .line 625
    iget-object v1, v0, Ldv1;->c:Lit/innove/e;

    .line 626
    .line 627
    invoke-virtual {v1}, Lit/innove/i;->a()Landroid/bluetooth/BluetoothAdapter;

    .line 628
    .line 629
    .line 630
    move-result-object v2

    .line 631
    iget-object v3, v1, Lit/innove/i;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 632
    .line 633
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    .line 634
    .line 635
    .line 636
    move-result v3

    .line 637
    iget v0, v0, Ldv1;->a:I

    .line 638
    .line 639
    if-ne v3, v0, :cond_17

    .line 640
    .line 641
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    .line 642
    .line 643
    .line 644
    move-result v0

    .line 645
    const/16 v3, 0xc

    .line 646
    .line 647
    if-ne v0, v3, :cond_16

    .line 648
    .line 649
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    .line 650
    .line 651
    .line 652
    move-result-object v0

    .line 653
    if-eqz v0, :cond_15

    .line 654
    .line 655
    iget-object v2, v1, Lit/innove/e;->f:Lev1;

    .line 656
    .line 657
    invoke-virtual {v0, v2}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 658
    .line 659
    .line 660
    :cond_15
    iput-boolean v5, v1, Lit/innove/e;->e:Z

    .line 661
    .line 662
    :cond_16
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 663
    .line 664
    .line 665
    move-result-object v0

    .line 666
    const-string v2, "status"

    .line 667
    .line 668
    const/16 v3, 0xa

    .line 669
    .line 670
    invoke-interface {v0, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putInt(Ljava/lang/String;I)V

    .line 671
    .line 672
    .line 673
    iget-object v1, v1, Lit/innove/i;->c:Lit/innove/BleManager;

    .line 674
    .line 675
    invoke-virtual {v1, v0}, Lit/innove/NativeBleManagerSpec;->emitOnStopScan(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 676
    .line 677
    .line 678
    :cond_17
    return-void

    .line 679
~~~

## si7.run packed-switch table — case 12 mapping

~~~smali
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
~~~

