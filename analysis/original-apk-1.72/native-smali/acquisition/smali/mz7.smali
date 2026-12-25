.class public abstract Lmz7;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# static fields
.field public static final A:Ljava/util/Set;

.field public static final B:Ljava/util/Set;

.field public static final C:Ljava/util/concurrent/ConcurrentHashMap;

.field public static D:Z

.field public static final E:Lba;

.field public static final a:Llz7;

.field public static b:Z

.field public static c:I

.field public static d:J

.field public static e:Ljava/lang/Double;

.field public static final f:Ljava/lang/Object;

.field public static g:Lcom/facebook/react/bridge/WritableArray;

.field public static h:J

.field public static i:Lcom/wearconnectivity/WearConnectivityModule;

.field public static j:Liz7;

.field public static k:Liz7;

.field public static l:Ljz7;

.field public static m:Lkz7;

.field public static n:Lcom/facebook/react/bridge/ReactApplicationContext;

.field public static o:Landroid/hardware/SensorManager;

.field public static p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

.field public static q:Ljava/lang/Float;

.field public static r:I

.field public static s:J

.field public static t:Landroid/os/HandlerThread;

.field public static u:Landroid/os/Handler;

.field public static final v:Ljava/util/LinkedHashMap;

.field public static final w:Ljava/util/LinkedHashMap;

.field public static x:Ljava/util/ArrayList;

.field public static final y:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final z:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 1
    const/16 v0, 0x24

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/16 v1, 0x23

    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Llz7;

    .line 14
    .line 15
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    sput-object v2, Lmz7;->a:Llz7;

    .line 19
    .line 20
    new-instance v2, Ljava/lang/Object;

    .line 21
    .line 22
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    sput-object v2, Lmz7;->f:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    sput-object v2, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 32
    .line 33
    const/16 v2, 0x4e20

    .line 34
    .line 35
    sput v2, Lmz7;->r:I

    .line 36
    .line 37
    const-wide/16 v2, 0x14

    .line 38
    .line 39
    sput-wide v2, Lmz7;->s:J

    .line 40
    .line 41
    const/16 v2, 0xb

    .line 42
    .line 43
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    new-instance v3, Lkotlin/Pair;

    .line 48
    .line 49
    const-string v4, "orientation"

    .line 50
    .line 51
    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    const/16 v2, 0xf

    .line 55
    .line 56
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    new-instance v4, Lkotlin/Pair;

    .line 61
    .line 62
    const-string v5, "gameorientation"

    .line 63
    .line 64
    invoke-direct {v4, v2, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    const/16 v2, 0x14

    .line 68
    .line 69
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    new-instance v5, Lkotlin/Pair;

    .line 74
    .line 75
    const-string v6, "geomagneticorientation"

    .line 76
    .line 77
    invoke-direct {v5, v2, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    const/4 v2, 0x5

    .line 81
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    new-instance v6, Lkotlin/Pair;

    .line 86
    .line 87
    const-string v7, "light"

    .line 88
    .line 89
    invoke-direct {v6, v2, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    const/16 v2, 0xa

    .line 93
    .line 94
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    new-instance v7, Lkotlin/Pair;

    .line 99
    .line 100
    const-string v8, "accelerometer"

    .line 101
    .line 102
    invoke-direct {v7, v2, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    const/16 v2, 0x9

    .line 106
    .line 107
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    new-instance v8, Lkotlin/Pair;

    .line 112
    .line 113
    const-string v9, "gravity"

    .line 114
    .line 115
    invoke-direct {v8, v2, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    const/4 v2, 0x2

    .line 119
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    new-instance v9, Lkotlin/Pair;

    .line 124
    .line 125
    const-string v10, "magnetometer"

    .line 126
    .line 127
    invoke-direct {v9, v2, v10}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 128
    .line 129
    .line 130
    const/16 v2, 0xe

    .line 131
    .line 132
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    new-instance v10, Lkotlin/Pair;

    .line 137
    .line 138
    const-string v11, "magnetometeruncalibrated"

    .line 139
    .line 140
    invoke-direct {v10, v2, v11}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    const/4 v2, 0x6

    .line 144
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    new-instance v11, Lkotlin/Pair;

    .line 149
    .line 150
    const-string v12, "barometer"

    .line 151
    .line 152
    invoke-direct {v11, v2, v12}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    const/4 v2, 0x4

    .line 156
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    new-instance v12, Lkotlin/Pair;

    .line 161
    .line 162
    const-string v13, "gyroscope"

    .line 163
    .line 164
    invoke-direct {v12, v2, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 165
    .line 166
    .line 167
    const/16 v13, 0x10

    .line 168
    .line 169
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 170
    .line 171
    .line 172
    move-result-object v13

    .line 173
    new-instance v14, Lkotlin/Pair;

    .line 174
    .line 175
    const-string v15, "gyroscopeuncalibrated"

    .line 176
    .line 177
    invoke-direct {v14, v13, v15}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    const/4 v15, 0x1

    .line 181
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 182
    .line 183
    .line 184
    move-result-object v15

    .line 185
    move-object/from16 v16, v13

    .line 186
    .line 187
    move-object v13, v14

    .line 188
    new-instance v14, Lkotlin/Pair;

    .line 189
    .line 190
    move-object/from16 v17, v3

    .line 191
    .line 192
    const-string v3, "totalacceleration"

    .line 193
    .line 194
    invoke-direct {v14, v15, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    const/16 v3, 0x13

    .line 198
    .line 199
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object v3

    .line 203
    move-object/from16 v18, v15

    .line 204
    .line 205
    new-instance v15, Lkotlin/Pair;

    .line 206
    .line 207
    move-object/from16 v19, v4

    .line 208
    .line 209
    const-string v4, "pedometer"

    .line 210
    .line 211
    invoke-direct {v15, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 212
    .line 213
    .line 214
    const/16 v3, 0x15

    .line 215
    .line 216
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 217
    .line 218
    .line 219
    move-result-object v3

    .line 220
    new-instance v4, Lkotlin/Pair;

    .line 221
    .line 222
    move-object/from16 v20, v5

    .line 223
    .line 224
    const-string v5, "heartrate"

    .line 225
    .line 226
    invoke-direct {v4, v3, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 227
    .line 228
    .line 229
    const/4 v3, -0x1

    .line 230
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 231
    .line 232
    .line 233
    move-result-object v3

    .line 234
    new-instance v5, Lkotlin/Pair;

    .line 235
    .line 236
    move-object/from16 v21, v4

    .line 237
    .line 238
    const-string v4, "location"

    .line 239
    .line 240
    invoke-direct {v5, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 241
    .line 242
    .line 243
    const/4 v3, -0x2

    .line 244
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 245
    .line 246
    .line 247
    move-result-object v3

    .line 248
    new-instance v4, Lkotlin/Pair;

    .line 249
    .line 250
    move-object/from16 v22, v5

    .line 251
    .line 252
    const-string v5, "locationnetwork"

    .line 253
    .line 254
    invoke-direct {v4, v3, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    const/4 v3, -0x3

    .line 258
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 259
    .line 260
    .line 261
    move-result-object v3

    .line 262
    new-instance v5, Lkotlin/Pair;

    .line 263
    .line 264
    move-object/from16 v23, v4

    .line 265
    .line 266
    const-string v4, "locationgps"

    .line 267
    .line 268
    invoke-direct {v5, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 269
    .line 270
    .line 271
    move-object/from16 v24, v0

    .line 272
    .line 273
    move-object/from16 v0, v16

    .line 274
    .line 275
    move-object/from16 v3, v17

    .line 276
    .line 277
    move-object/from16 v4, v19

    .line 278
    .line 279
    move-object/from16 v16, v21

    .line 280
    .line 281
    move-object/from16 v17, v22

    .line 282
    .line 283
    move-object/from16 v19, v5

    .line 284
    .line 285
    move-object/from16 v5, v20

    .line 286
    .line 287
    move-object/from16 v20, v1

    .line 288
    .line 289
    move-object/from16 v1, v18

    .line 290
    .line 291
    move-object/from16 v18, v23

    .line 292
    .line 293
    filled-new-array/range {v3 .. v19}, [Lkotlin/Pair;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    invoke-static {v3}, Lz35;->B([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    .line 298
    .line 299
    .line 300
    move-result-object v3

    .line 301
    sput-object v3, Lmz7;->v:Ljava/util/LinkedHashMap;

    .line 302
    .line 303
    new-instance v4, Ljava/util/LinkedHashMap;

    .line 304
    .line 305
    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 309
    .line 310
    .line 311
    move-result-object v3

    .line 312
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 313
    .line 314
    .line 315
    move-result-object v3

    .line 316
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 317
    .line 318
    .line 319
    move-result v5

    .line 320
    if-eqz v5, :cond_0

    .line 321
    .line 322
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 323
    .line 324
    .line 325
    move-result-object v5

    .line 326
    check-cast v5, Ljava/util/Map$Entry;

    .line 327
    .line 328
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    move-result-object v6

    .line 332
    check-cast v6, Ljava/lang/Number;

    .line 333
    .line 334
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 335
    .line 336
    .line 337
    move-result v6

    .line 338
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v5

    .line 342
    check-cast v5, Ljava/lang/String;

    .line 343
    .line 344
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 345
    .line 346
    .line 347
    move-result-object v6

    .line 348
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    goto :goto_0

    .line 352
    :cond_0
    sput-object v4, Lmz7;->w:Ljava/util/LinkedHashMap;

    .line 353
    .line 354
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    .line 355
    .line 356
    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 357
    .line 358
    .line 359
    sput-object v3, Lmz7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 360
    .line 361
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    .line 362
    .line 363
    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 364
    .line 365
    .line 366
    sput-object v3, Lmz7;->z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 367
    .line 368
    const-string v3, "totalacceleration2"

    .line 369
    .line 370
    const-string v5, "gyroscope2"

    .line 371
    .line 372
    const-string v6, "gyroscopeuncalibrated2"

    .line 373
    .line 374
    filled-new-array {v3, v5, v6}, [Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v7

    .line 378
    invoke-static {v7}, Lm28;->d([Ljava/lang/Object;)Ljava/util/Set;

    .line 379
    .line 380
    .line 381
    move-result-object v7

    .line 382
    sput-object v7, Lmz7;->A:Ljava/util/Set;

    .line 383
    .line 384
    const-string v8, "hinge"

    .line 385
    .line 386
    invoke-static {v8}, Lm28;->g(Ljava/lang/Object;)Ljava/util/Set;

    .line 387
    .line 388
    .line 389
    move-result-object v9

    .line 390
    sput-object v9, Lmz7;->B:Ljava/util/Set;

    .line 391
    .line 392
    new-instance v9, Ljava/util/concurrent/ConcurrentHashMap;

    .line 393
    .line 394
    invoke-direct {v9}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 395
    .line 396
    .line 397
    sput-object v9, Lmz7;->C:Ljava/util/concurrent/ConcurrentHashMap;

    .line 398
    .line 399
    invoke-interface {v4, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    .line 404
    .line 405
    invoke-interface {v4, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 409
    .line 410
    const/16 v1, 0x1a

    .line 411
    .line 412
    if-lt v0, v1, :cond_1

    .line 413
    .line 414
    sget-object v1, Lmz7;->v:Ljava/util/LinkedHashMap;

    .line 415
    .line 416
    const-string v2, "accelerometeruncalibrated"

    .line 417
    .line 418
    move-object/from16 v3, v20

    .line 419
    .line 420
    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    const-string v1, "accelerometeruncalibrated2"

    .line 427
    .line 428
    invoke-interface {v4, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    invoke-interface {v7, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 432
    .line 433
    .line 434
    :cond_1
    const/16 v1, 0x1e

    .line 435
    .line 436
    if-lt v0, v1, :cond_2

    .line 437
    .line 438
    sget-object v0, Lmz7;->v:Ljava/util/LinkedHashMap;

    .line 439
    .line 440
    move-object/from16 v1, v24

    .line 441
    .line 442
    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    invoke-interface {v4, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    .line 447
    .line 448
    :cond_2
    new-instance v0, Lba;

    .line 449
    .line 450
    const/16 v1, 0xc

    .line 451
    .line 452
    invoke-direct {v0, v1}, Lba;-><init>(I)V

    .line 453
    .line 454
    .line 455
    sput-object v0, Lmz7;->E:Lba;

    .line 456
    .line 457
    return-void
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
.end method
