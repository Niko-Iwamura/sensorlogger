.class public final Lkz7;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# virtual methods
.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 1
    return-void
    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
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
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 11

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Lmz7;->C:Ljava/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Ljava/lang/String;

    .line 13
    .line 14
    if-nez p0, :cond_0

    .line 15
    .line 16
    sget-object p0, Lmz7;->v:Ljava/util/LinkedHashMap;

    .line 17
    .line 18
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    check-cast p0, Ljava/lang/String;

    .line 33
    .line 34
    if-nez p0, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    sget-object v0, Lmz7;->B:Ljava/util/Set;

    .line 38
    .line 39
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    sget-object v0, Lmz7;->a:Llz7;

    .line 46
    .line 47
    iget-wide v0, p1, Landroid/hardware/SensorEvent;->timestamp:J

    .line 48
    .line 49
    invoke-static {v0, v1, p0}, Llz7;->j(JLjava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_1

    .line 54
    .line 55
    :goto_0
    return-void

    .line 56
    :cond_1
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    .line 61
    .line 62
    sget-wide v3, Lmz7;->d:J

    .line 63
    .line 64
    add-long/2addr v1, v3

    .line 65
    long-to-double v1, v1

    .line 66
    const-string v3, "time"

    .line 67
    .line 68
    invoke-interface {v0, v3, v1, v2}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 69
    .line 70
    .line 71
    const-string v1, "accuracy"

    .line 72
    .line 73
    iget v2, p1, Landroid/hardware/SensorEvent;->accuracy:I

    .line 74
    .line 75
    invoke-interface {v0, v1, v2}, Lcom/facebook/react/bridge/WritableMap;->putInt(Ljava/lang/String;I)V

    .line 76
    .line 77
    .line 78
    iget-object v1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 79
    .line 80
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    const/4 v2, 0x2

    .line 85
    const/4 v3, 0x1

    .line 86
    const-string v4, "values"

    .line 87
    .line 88
    const/4 v5, 0x0

    .line 89
    if-eq v1, v3, :cond_9

    .line 90
    .line 91
    if-eq v1, v2, :cond_9

    .line 92
    .line 93
    const/4 v6, 0x4

    .line 94
    if-eq v1, v6, :cond_9

    .line 95
    .line 96
    const/4 v7, 0x5

    .line 97
    if-eq v1, v7, :cond_8

    .line 98
    .line 99
    const/4 v7, 0x6

    .line 100
    if-eq v1, v7, :cond_5

    .line 101
    .line 102
    const/16 v7, 0x23

    .line 103
    .line 104
    if-eq v1, v7, :cond_9

    .line 105
    .line 106
    const/16 v7, 0x24

    .line 107
    .line 108
    if-eq v1, v7, :cond_4

    .line 109
    .line 110
    packed-switch v1, :pswitch_data_0

    .line 111
    .line 112
    .line 113
    packed-switch v1, :pswitch_data_1

    .line 114
    .line 115
    .line 116
    packed-switch v1, :pswitch_data_2

    .line 117
    .line 118
    .line 119
    goto/16 :goto_3

    .line 120
    .line 121
    :pswitch_0
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 126
    .line 127
    aget p1, p1, v5

    .line 128
    .line 129
    float-to-double v2, p1

    .line 130
    const-string p1, "bpm"

    .line 131
    .line 132
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 133
    .line 134
    .line 135
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 136
    .line 137
    .line 138
    goto/16 :goto_3

    .line 139
    .line 140
    :pswitch_1
    sget-object v1, Lmz7;->e:Ljava/lang/Double;

    .line 141
    .line 142
    if-nez v1, :cond_2

    .line 143
    .line 144
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 145
    .line 146
    aget v1, v1, v5

    .line 147
    .line 148
    float-to-double v1, v1

    .line 149
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    sput-object v1, Lmz7;->e:Ljava/lang/Double;

    .line 154
    .line 155
    :cond_2
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 160
    .line 161
    aget p1, p1, v5

    .line 162
    .line 163
    float-to-double v2, p1

    .line 164
    sget-object p1, Lmz7;->e:Ljava/lang/Double;

    .line 165
    .line 166
    if-eqz p1, :cond_3

    .line 167
    .line 168
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    .line 169
    .line 170
    .line 171
    move-result-wide v5

    .line 172
    goto :goto_1

    .line 173
    :cond_3
    move-wide v5, v2

    .line 174
    :goto_1
    sub-double/2addr v2, v5

    .line 175
    const-string p1, "steps"

    .line 176
    .line 177
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 178
    .line 179
    .line 180
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 181
    .line 182
    .line 183
    goto/16 :goto_3

    .line 184
    .line 185
    :pswitch_2
    new-array v1, v6, [F

    .line 186
    .line 187
    const/16 v6, 0x9

    .line 188
    .line 189
    new-array v6, v6, [F

    .line 190
    .line 191
    const/4 v7, 0x3

    .line 192
    new-array v8, v7, [F

    .line 193
    .line 194
    iget-object v9, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 195
    .line 196
    invoke-static {v1, v9}, Landroid/hardware/SensorManager;->getQuaternionFromVector([F[F)V

    .line 197
    .line 198
    .line 199
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 200
    .line 201
    invoke-static {v6, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 202
    .line 203
    .line 204
    invoke-static {v6, v8}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    .line 205
    .line 206
    .line 207
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    aget v6, v8, v5

    .line 212
    .line 213
    float-to-double v9, v6

    .line 214
    const-string v6, "yaw"

    .line 215
    .line 216
    invoke-interface {p1, v6, v9, v10}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 217
    .line 218
    .line 219
    aget v6, v8, v3

    .line 220
    .line 221
    float-to-double v9, v6

    .line 222
    const-string v6, "pitch"

    .line 223
    .line 224
    invoke-interface {p1, v6, v9, v10}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 225
    .line 226
    .line 227
    aget v6, v8, v2

    .line 228
    .line 229
    float-to-double v8, v6

    .line 230
    const-string v6, "roll"

    .line 231
    .line 232
    invoke-interface {p1, v6, v8, v9}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 233
    .line 234
    .line 235
    aget v5, v1, v5

    .line 236
    .line 237
    float-to-double v5, v5

    .line 238
    const-string v8, "qw"

    .line 239
    .line 240
    invoke-interface {p1, v8, v5, v6}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 241
    .line 242
    .line 243
    aget v3, v1, v3

    .line 244
    .line 245
    float-to-double v5, v3

    .line 246
    const-string v3, "qx"

    .line 247
    .line 248
    invoke-interface {p1, v3, v5, v6}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 249
    .line 250
    .line 251
    aget v2, v1, v2

    .line 252
    .line 253
    float-to-double v2, v2

    .line 254
    const-string v5, "qy"

    .line 255
    .line 256
    invoke-interface {p1, v5, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 257
    .line 258
    .line 259
    aget v1, v1, v7

    .line 260
    .line 261
    float-to-double v1, v1

    .line 262
    const-string v3, "qz"

    .line 263
    .line 264
    invoke-interface {p1, v3, v1, v2}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 265
    .line 266
    .line 267
    invoke-interface {v0, v4, p1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 268
    .line 269
    .line 270
    goto/16 :goto_3

    .line 271
    .line 272
    :cond_4
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 273
    .line 274
    .line 275
    move-result-object v1

    .line 276
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 277
    .line 278
    aget p1, p1, v5

    .line 279
    .line 280
    float-to-double v2, p1

    .line 281
    const-string p1, "angle"

    .line 282
    .line 283
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 284
    .line 285
    .line 286
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 287
    .line 288
    .line 289
    goto :goto_3

    .line 290
    :cond_5
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 291
    .line 292
    .line 293
    move-result-object v1

    .line 294
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 295
    .line 296
    aget v2, v2, v5

    .line 297
    .line 298
    const v3, 0x447d5000    # 1013.25f

    .line 299
    .line 300
    .line 301
    invoke-static {v3, v2}, Landroid/hardware/SensorManager;->getAltitude(FF)F

    .line 302
    .line 303
    .line 304
    move-result v2

    .line 305
    sget-object v3, Lmz7;->q:Ljava/lang/Float;

    .line 306
    .line 307
    if-nez v3, :cond_6

    .line 308
    .line 309
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 310
    .line 311
    .line 312
    move-result-object v3

    .line 313
    sput-object v3, Lmz7;->q:Ljava/lang/Float;

    .line 314
    .line 315
    :cond_6
    sget-object v3, Lmz7;->q:Ljava/lang/Float;

    .line 316
    .line 317
    if-eqz v3, :cond_7

    .line 318
    .line 319
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    .line 320
    .line 321
    .line 322
    move-result v3

    .line 323
    goto :goto_2

    .line 324
    :cond_7
    move v3, v2

    .line 325
    :goto_2
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 326
    .line 327
    aget p1, p1, v5

    .line 328
    .line 329
    float-to-double v5, p1

    .line 330
    const-string p1, "pressure"

    .line 331
    .line 332
    invoke-interface {v1, p1, v5, v6}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 333
    .line 334
    .line 335
    sub-float/2addr v2, v3

    .line 336
    float-to-double v2, v2

    .line 337
    const-string p1, "relativeAltitude"

    .line 338
    .line 339
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 340
    .line 341
    .line 342
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 343
    .line 344
    .line 345
    goto :goto_3

    .line 346
    :cond_8
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 351
    .line 352
    aget p1, p1, v5

    .line 353
    .line 354
    float-to-double v2, p1

    .line 355
    const-string p1, "lux"

    .line 356
    .line 357
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 358
    .line 359
    .line 360
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 361
    .line 362
    .line 363
    goto :goto_3

    .line 364
    :cond_9
    :pswitch_3
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 365
    .line 366
    .line 367
    move-result-object v1

    .line 368
    iget-object v6, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 369
    .line 370
    aget v5, v6, v5

    .line 371
    .line 372
    float-to-double v5, v5

    .line 373
    const-string v7, "x"

    .line 374
    .line 375
    invoke-interface {v1, v7, v5, v6}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 376
    .line 377
    .line 378
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 379
    .line 380
    aget v3, v5, v3

    .line 381
    .line 382
    float-to-double v5, v3

    .line 383
    const-string v3, "y"

    .line 384
    .line 385
    invoke-interface {v1, v3, v5, v6}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 386
    .line 387
    .line 388
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 389
    .line 390
    aget p1, p1, v2

    .line 391
    .line 392
    float-to-double v2, p1

    .line 393
    const-string p1, "z"

    .line 394
    .line 395
    invoke-interface {v1, p1, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 396
    .line 397
    .line 398
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 399
    .line 400
    .line 401
    :goto_3
    const-string p1, "name"

    .line 402
    .line 403
    invoke-interface {v0, p1, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    sget-object p1, Lmz7;->a:Llz7;

    .line 407
    .line 408
    invoke-static {p0, v0}, Llz7;->h(Ljava/lang/String;Lcom/facebook/react/bridge/WritableMap;)V

    .line 409
    .line 410
    .line 411
    return-void

    .line 412
    nop

    .line 413
    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_3
        :pswitch_3
        :pswitch_2
    .end packed-switch

    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    :pswitch_data_1
    .packed-switch 0xe
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch

    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    :pswitch_data_2
    .packed-switch 0x13
        :pswitch_1
        :pswitch_3
        :pswitch_0
    .end packed-switch
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
.end method
