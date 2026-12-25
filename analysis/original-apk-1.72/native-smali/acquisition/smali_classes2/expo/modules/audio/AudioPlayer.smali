.class public final Lexpo/modules/audio/AudioPlayer;
.super Lexpo/modules/audio/BaseAudioPlayer;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lsy4;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "Lexpo/modules/audio/AudioPlayer;",
        "Lexpo/modules/audio/BaseAudioPlayer;",
        "Lsy4;",
        "expo-audio_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final A:Ljava/lang/String;


# instance fields
.field public t:Z

.field public u:Z

.field public v:Z

.field public final w:Lya5;

.field public final x:Lrr;

.field public y:Z

.field public z:Landroid/media/audiofx/Visualizer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-class v0, Lexpo/modules/audio/AudioPlayer;

    .line 2
    .line 3
    sget-object v1, Lld7;->a:Lmd7;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lmd7;->b(Ljava/lang/Class;)Lag4;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Lag4;->i()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sput-object v0, Lexpo/modules/audio/AudioPlayer;->A:Ljava/lang/String;

    .line 14
    .line 15
    return-void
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
.end method

.method public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;Lnj;Lhd5;DJ)V
    .locals 16

    .line 1
    move-object/from16 v6, p1

    .line 2
    .line 3
    move-wide/from16 v0, p6

    .line 4
    .line 5
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    new-instance v2, Lso2;

    .line 9
    .line 10
    invoke-direct {v2, v6}, Lso2;-><init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v6}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    iget-boolean v4, v2, Lso2;->B:Z

    .line 18
    .line 19
    const/4 v7, 0x1

    .line 20
    xor-int/2addr v4, v7

    .line 21
    invoke-static {v4}, Lc41;->r(Z)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    iput-object v3, v2, Lso2;->i:Landroid/os/Looper;

    .line 28
    .line 29
    sget-object v3, Lwo;->i:Lwo;

    .line 30
    .line 31
    iget-boolean v4, v2, Lso2;->B:Z

    .line 32
    .line 33
    xor-int/2addr v4, v7

    .line 34
    invoke-static {v4}, Lc41;->r(Z)V

    .line 35
    .line 36
    .line 37
    iput-object v3, v2, Lso2;->k:Lwo;

    .line 38
    .line 39
    iget-boolean v3, v2, Lso2;->B:Z

    .line 40
    .line 41
    xor-int/2addr v3, v7

    .line 42
    invoke-static {v3}, Lc41;->r(Z)V

    .line 43
    .line 44
    .line 45
    iput-boolean v7, v2, Lso2;->l:Z

    .line 46
    .line 47
    iget-boolean v3, v2, Lso2;->B:Z

    .line 48
    .line 49
    xor-int/2addr v3, v7

    .line 50
    invoke-static {v3}, Lc41;->r(Z)V

    .line 51
    .line 52
    .line 53
    const-wide/16 v3, 0x2710

    .line 54
    .line 55
    iput-wide v3, v2, Lso2;->r:J

    .line 56
    .line 57
    iget-boolean v5, v2, Lso2;->B:Z

    .line 58
    .line 59
    xor-int/2addr v5, v7

    .line 60
    invoke-static {v5}, Lc41;->r(Z)V

    .line 61
    .line 62
    .line 63
    iput-wide v3, v2, Lso2;->q:J

    .line 64
    .line 65
    const-wide/16 v3, 0x0

    .line 66
    .line 67
    cmp-long v3, v0, v3

    .line 68
    .line 69
    if-lez v3, :cond_1

    .line 70
    .line 71
    new-instance v15, Ljava/util/HashMap;

    .line 72
    .line 73
    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 74
    .line 75
    .line 76
    sget-object v3, Luc6;->c:Luc6;

    .line 77
    .line 78
    iget-object v3, v3, Luc6;->a:Ljava/lang/String;

    .line 79
    .line 80
    const/high16 v4, 0x8980000

    .line 81
    .line 82
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    invoke-virtual {v15, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    long-to-int v0, v0

    .line 90
    const v1, 0xc350

    .line 91
    .line 92
    .line 93
    if-ge v0, v1, :cond_0

    .line 94
    .line 95
    move v11, v1

    .line 96
    goto :goto_0

    .line 97
    :cond_0
    move v11, v0

    .line 98
    :goto_0
    const-string v0, "bufferForPlaybackMs"

    .line 99
    .line 100
    const/16 v1, 0x3e8

    .line 101
    .line 102
    const/4 v14, 0x0

    .line 103
    const-string v3, "0"

    .line 104
    .line 105
    invoke-static {v0, v1, v14, v3}, Lfu1;->k(Ljava/lang/String;IILjava/lang/String;)V

    .line 106
    .line 107
    .line 108
    const-string v4, "bufferForPlaybackAfterRebufferMs"

    .line 109
    .line 110
    const/16 v13, 0x7d0

    .line 111
    .line 112
    invoke-static {v4, v13, v14, v3}, Lfu1;->k(Ljava/lang/String;IILjava/lang/String;)V

    .line 113
    .line 114
    .line 115
    const-string v3, "minBufferMs"

    .line 116
    .line 117
    const v10, 0xc350

    .line 118
    .line 119
    .line 120
    invoke-static {v3, v10, v1, v0}, Lfu1;->k(Ljava/lang/String;IILjava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-static {v3, v10, v13, v4}, Lfu1;->k(Ljava/lang/String;IILjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    const-string v0, "maxBufferMs"

    .line 127
    .line 128
    invoke-static {v0, v11, v10, v3}, Lfu1;->k(Ljava/lang/String;IILjava/lang/String;)V

    .line 129
    .line 130
    .line 131
    new-instance v9, Lwq1;

    .line 132
    .line 133
    invoke-direct {v9}, Lwq1;-><init>()V

    .line 134
    .line 135
    .line 136
    new-instance v8, Lfu1;

    .line 137
    .line 138
    move v12, v11

    .line 139
    invoke-direct/range {v8 .. v15}, Lfu1;-><init>(Lwq1;IIIIZLjava/util/Map;)V

    .line 140
    .line 141
    .line 142
    iget-boolean v0, v2, Lso2;->B:Z

    .line 143
    .line 144
    xor-int/2addr v0, v7

    .line 145
    invoke-static {v0}, Lc41;->r(Z)V

    .line 146
    .line 147
    .line 148
    new-instance v0, Lku1;

    .line 149
    .line 150
    invoke-direct {v0, v7, v8}, Lku1;-><init>(ILjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    iput-object v0, v2, Lso2;->f:Lwn8;

    .line 154
    .line 155
    :cond_1
    invoke-virtual {v2}, Lso2;->a()Lhp2;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    const-string v5, "playbackStatusUpdate"

    .line 160
    .line 161
    move-object/from16 v0, p0

    .line 162
    .line 163
    move-object/from16 v2, p2

    .line 164
    .line 165
    move-wide/from16 v3, p4

    .line 166
    .line 167
    invoke-direct/range {v0 .. v5}, Lexpo/modules/audio/BaseAudioPlayer;-><init>(Lhp2;Lnj;DLjava/lang/String;)V

    .line 168
    .line 169
    .line 170
    iput-boolean v7, v0, Lexpo/modules/audio/AudioPlayer;->t:Z

    .line 171
    .line 172
    iget-object v1, v0, Lexpo/modules/kotlin/sharedobjects/SharedRef;->c:Ljava/lang/Object;

    .line 173
    .line 174
    check-cast v1, Leb6;

    .line 175
    .line 176
    new-instance v3, Lj4;

    .line 177
    .line 178
    const/4 v4, 0x5

    .line 179
    invoke-direct {v3, v4, v0}, Lj4;-><init>(ILjava/lang/Object;)V

    .line 180
    .line 181
    .line 182
    invoke-static {v6, v1, v3}, Lf4b;->a(Lcom/facebook/react/bridge/ReactApplicationContext;Leb6;Lzd3;)Lya5;

    .line 183
    .line 184
    .line 185
    move-result-object v1

    .line 186
    iput-object v1, v0, Lexpo/modules/audio/AudioPlayer;->w:Lya5;

    .line 187
    .line 188
    new-instance v1, Lrr;

    .line 189
    .line 190
    new-instance v3, Ljava/lang/ref/WeakReference;

    .line 191
    .line 192
    invoke-direct {v3, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 193
    .line 194
    .line 195
    invoke-direct {v1, v2, v3}, Lrr;-><init>(Lnj;Ljava/lang/ref/WeakReference;)V

    .line 196
    .line 197
    .line 198
    iput-object v1, v0, Lexpo/modules/audio/AudioPlayer;->x:Lrr;

    .line 199
    .line 200
    new-instance v1, Lmj;

    .line 201
    .line 202
    invoke-direct {v1, v2, v7}, Lmj;-><init>(Lnj;I)V

    .line 203
    .line 204
    .line 205
    new-instance v2, Lvq8;

    .line 206
    .line 207
    invoke-direct {v2, v1}, Lvq8;-><init>(Lzd3;)V

    .line 208
    .line 209
    .line 210
    new-instance v1, Ly30;

    .line 211
    .line 212
    invoke-direct {v1, v0}, Ly30;-><init>(Lexpo/modules/audio/BaseAudioPlayer;)V

    .line 213
    .line 214
    .line 215
    iput-object v1, v0, Lexpo/modules/audio/BaseAudioPlayer;->o:Ly30;

    .line 216
    .line 217
    iget-object v2, v0, Lexpo/modules/kotlin/sharedobjects/SharedRef;->c:Ljava/lang/Object;

    .line 218
    .line 219
    check-cast v2, Landroidx/media3/exoplayer/ExoPlayer;

    .line 220
    .line 221
    check-cast v2, Lhp2;

    .line 222
    .line 223
    iget-object v2, v2, Lhp2;->n:Lss4;

    .line 224
    .line 225
    invoke-virtual {v2, v1}, Lss4;->a(Ljava/lang/Object;)V

    .line 226
    .line 227
    .line 228
    if-eqz p3, :cond_2

    .line 229
    .line 230
    iput v7, v0, Lexpo/modules/audio/BaseAudioPlayer;->p:I

    .line 231
    .line 232
    iget-object v1, v0, Lexpo/modules/kotlin/sharedobjects/SharedRef;->c:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v1, Landroidx/media3/exoplayer/ExoPlayer;

    .line 235
    .line 236
    check-cast v1, Lhp2;

    .line 237
    .line 238
    invoke-virtual {v1}, Lhp2;->A1()V

    .line 239
    .line 240
    .line 241
    invoke-static/range {p3 .. p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 242
    .line 243
    .line 244
    move-result-object v2

    .line 245
    invoke-virtual {v1}, Lhp2;->A1()V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v1}, Lhp2;->A1()V

    .line 249
    .line 250
    .line 251
    const/4 v3, -0x1

    .line 252
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    const/4 v6, 0x1

    .line 258
    move-object/from16 p1, v1

    .line 259
    .line 260
    move-object/from16 p2, v2

    .line 261
    .line 262
    move/from16 p3, v3

    .line 263
    .line 264
    move-wide/from16 p4, v4

    .line 265
    .line 266
    move/from16 p6, v6

    .line 267
    .line 268
    invoke-virtual/range {p1 .. p6}, Lhp2;->s1(Ljava/util/List;IJZ)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v1}, Lhp2;->a()V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v0}, Lexpo/modules/audio/BaseAudioPlayer;->Q0()V

    .line 275
    .line 276
    .line 277
    :cond_2
    return-void
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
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
.end method


# virtual methods
.method public final E()Lrr;
    .locals 0

    .line 1
    iget-object p0, p0, Lexpo/modules/audio/AudioPlayer;->x:Lrr;

    .line 2
    .line 3
    return-object p0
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
.end method

.method public final E0()V
    .locals 2

    .line 1
    iget-object v0, p0, Lexpo/modules/audio/AudioPlayer;->x:Lrr;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, v0, Lrr;->d:Z

    .line 5
    .line 6
    invoke-super {p0}, Lexpo/modules/audio/BaseAudioPlayer;->E0()V

    .line 7
    .line 8
    .line 9
    return-void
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
.end method

.method public final G(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lexpo/modules/audio/AudioPlayer;->v:Z

    .line 2
    .line 3
    return-void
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
.end method

.method public final L0(IZ)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_3

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    if-eq p1, v0, :cond_2

    .line 6
    .line 7
    const/4 v0, 0x3

    .line 8
    if-eq p1, v0, :cond_1

    .line 9
    .line 10
    const/4 v0, 0x4

    .line 11
    if-eq p1, v0, :cond_0

    .line 12
    .line 13
    const-string p1, "unknown"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-string p1, "ended"

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    const-string p1, "ready"

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_2
    const-string p1, "buffering"

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_3
    const-string p1, "idle"

    .line 26
    .line 27
    :goto_0
    new-instance v0, Lkotlin/Pair;

    .line 28
    .line 29
    const-string v1, "playbackState"

    .line 30
    .line 31
    invoke-direct {v0, v1, p1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    filled-new-array {v0}, [Lkotlin/Pair;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-static {p1}, Lz35;->B([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p2, :cond_4

    .line 43
    .line 44
    const-string p2, "didJustFinish"

    .line 45
    .line 46
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 47
    .line 48
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    const-string p2, "playing"

    .line 52
    .line 53
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 54
    .line 55
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    :cond_4
    invoke-virtual {p0, p1}, Lexpo/modules/audio/BaseAudioPlayer;->P0(Ljava/util/Map;)V

    .line 59
    .line 60
    .line 61
    return-void
    .line 62
.end method

.method public final M0(Lna6;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    new-instance v0, Lkotlin/Pair;

    .line 9
    .line 10
    const-string v1, "error"

    .line 11
    .line 12
    invoke-direct {v0, v1, p1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-static {v0}, La45;->m(Lkotlin/Pair;)Ljava/util/Map;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p0, p1}, Lexpo/modules/audio/BaseAudioPlayer;->P0(Ljava/util/Map;)V

    .line 20
    .line 21
    .line 22
    return-void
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
.end method

.method public final O0()V
    .locals 2

    .line 1
    iget-object v0, p0, Lexpo/modules/audio/AudioPlayer;->w:Lya5;

    .line 2
    .line 3
    invoke-virtual {v0}, Lya5;->a()V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, Lexpo/modules/audio/AudioPlayer;->v:Z

    .line 7
    .line 8
    iget-object v1, p0, Lexpo/modules/audio/AudioPlayer;->x:Lrr;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    :cond_0
    invoke-virtual {v1}, Li50;->g()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lexpo/modules/audio/AudioPlayer;->z:Landroid/media/audiofx/Visualizer;

    .line 19
    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V

    .line 23
    .line 24
    .line 25
    :cond_1
    invoke-super {p0}, Lexpo/modules/audio/BaseAudioPlayer;->O0()V

    .line 26
    .line 27
    .line 28
    return-void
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
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
.end method

.method public final f()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lexpo/modules/audio/AudioPlayer;->v:Z

    .line 2
    .line 3
    return p0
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
.end method

.method public final j()Ljava/util/Map;
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lexpo/modules/kotlin/sharedobjects/SharedRef;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Landroidx/media3/exoplayer/ExoPlayer;

    .line 6
    .line 7
    check-cast v1, Lhp2;

    .line 8
    .line 9
    invoke-virtual {v1}, Lhp2;->A1()V

    .line 10
    .line 11
    .line 12
    iget v2, v1, Lhp2;->f0:F

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    cmpg-float v2, v2, v3

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    const/4 v4, 0x1

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    move v2, v4

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move v2, v3

    .line 24
    :goto_0
    invoke-virtual {v1}, Lhp2;->A1()V

    .line 25
    .line 26
    .line 27
    iget v5, v1, Lhp2;->I:I

    .line 28
    .line 29
    if-ne v5, v4, :cond_1

    .line 30
    .line 31
    move v5, v4

    .line 32
    goto :goto_1

    .line 33
    :cond_1
    move v5, v3

    .line 34
    :goto_1
    invoke-virtual {v1}, Lhp2;->e0()I

    .line 35
    .line 36
    .line 37
    move-result v6

    .line 38
    const/4 v7, 0x3

    .line 39
    if-ne v6, v7, :cond_2

    .line 40
    .line 41
    move v6, v4

    .line 42
    goto :goto_2

    .line 43
    :cond_2
    move v6, v3

    .line 44
    :goto_2
    invoke-virtual {v1}, Lhp2;->e0()I

    .line 45
    .line 46
    .line 47
    move-result v8

    .line 48
    const/4 v9, 0x2

    .line 49
    if-ne v8, v9, :cond_3

    .line 50
    .line 51
    move v3, v4

    .line 52
    :cond_3
    if-eqz v3, :cond_4

    .line 53
    .line 54
    iget-boolean v8, v0, Lexpo/modules/audio/BaseAudioPlayer;->q:Z

    .line 55
    .line 56
    goto :goto_3

    .line 57
    :cond_4
    invoke-virtual {v1}, Lhp2;->i0()Z

    .line 58
    .line 59
    .line 60
    move-result v8

    .line 61
    :goto_3
    new-instance v10, Lkotlin/Pair;

    .line 62
    .line 63
    const-string v11, "id"

    .line 64
    .line 65
    iget-object v12, v0, Lexpo/modules/audio/BaseAudioPlayer;->g:Ljava/lang/String;

    .line 66
    .line 67
    invoke-direct {v10, v11, v12}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Lexpo/modules/audio/BaseAudioPlayer;->G0()D

    .line 71
    .line 72
    .line 73
    move-result-wide v11

    .line 74
    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 75
    .line 76
    .line 77
    move-result-object v11

    .line 78
    new-instance v12, Lkotlin/Pair;

    .line 79
    .line 80
    const-string v13, "currentTime"

    .line 81
    .line 82
    invoke-direct {v12, v13, v11}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v1}, Lhp2;->e0()I

    .line 86
    .line 87
    .line 88
    move-result v11

    .line 89
    const/4 v13, 0x4

    .line 90
    if-eq v11, v4, :cond_8

    .line 91
    .line 92
    if-eq v11, v9, :cond_7

    .line 93
    .line 94
    if-eq v11, v7, :cond_6

    .line 95
    .line 96
    if-eq v11, v13, :cond_5

    .line 97
    .line 98
    const-string v7, "unknown"

    .line 99
    .line 100
    :goto_4
    move-object v11, v12

    .line 101
    goto :goto_5

    .line 102
    :cond_5
    const-string v7, "ended"

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_6
    const-string v7, "ready"

    .line 106
    .line 107
    goto :goto_4

    .line 108
    :cond_7
    const-string v7, "buffering"

    .line 109
    .line 110
    goto :goto_4

    .line 111
    :cond_8
    const-string v7, "idle"

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :goto_5
    new-instance v12, Lkotlin/Pair;

    .line 115
    .line 116
    const-string v9, "playbackState"

    .line 117
    .line 118
    invoke-direct {v12, v9, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    const-string v7, "playing"

    .line 122
    .line 123
    if-eqz v8, :cond_9

    .line 124
    .line 125
    move-object v9, v7

    .line 126
    goto :goto_6

    .line 127
    :cond_9
    const-string v9, "paused"

    .line 128
    .line 129
    :goto_6
    new-instance v14, Lkotlin/Pair;

    .line 130
    .line 131
    const-string v15, "timeControlStatus"

    .line 132
    .line 133
    invoke-direct {v14, v15, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    move-object v9, v14

    .line 137
    new-instance v14, Lkotlin/Pair;

    .line 138
    .line 139
    const-string v15, "reasonForWaitingToPlay"

    .line 140
    .line 141
    const/4 v4, 0x0

    .line 142
    invoke-direct {v14, v15, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    new-instance v15, Lkotlin/Pair;

    .line 150
    .line 151
    const-string v4, "mute"

    .line 152
    .line 153
    invoke-direct {v15, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0}, Lexpo/modules/audio/BaseAudioPlayer;->H0()D

    .line 157
    .line 158
    .line 159
    move-result-wide v18

    .line 160
    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    new-instance v4, Lkotlin/Pair;

    .line 165
    .line 166
    const-string v13, "duration"

    .line 167
    .line 168
    invoke-direct {v4, v13, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 172
    .line 173
    .line 174
    move-result-object v2

    .line 175
    new-instance v8, Lkotlin/Pair;

    .line 176
    .line 177
    invoke-direct {v8, v7, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 181
    .line 182
    .line 183
    move-result-object v2

    .line 184
    new-instance v5, Lkotlin/Pair;

    .line 185
    .line 186
    const-string v7, "loop"

    .line 187
    .line 188
    invoke-direct {v5, v7, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 192
    .line 193
    new-instance v7, Lkotlin/Pair;

    .line 194
    .line 195
    const-string v13, "didJustFinish"

    .line 196
    .line 197
    invoke-direct {v7, v13, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1}, Lhp2;->e0()I

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    const/4 v13, 0x4

    .line 205
    if-ne v2, v13, :cond_a

    .line 206
    .line 207
    const/16 v16, 0x1

    .line 208
    .line 209
    goto :goto_7

    .line 210
    :cond_a
    move/from16 v16, v6

    .line 211
    .line 212
    :goto_7
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 213
    .line 214
    .line 215
    move-result-object v2

    .line 216
    new-instance v6, Lkotlin/Pair;

    .line 217
    .line 218
    const-string v13, "isLoaded"

    .line 219
    .line 220
    invoke-direct {v6, v13, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v1}, Lhp2;->c()Lpa6;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    iget v2, v2, Lpa6;->a:F

    .line 228
    .line 229
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 230
    .line 231
    .line 232
    move-result-object v2

    .line 233
    new-instance v13, Lkotlin/Pair;

    .line 234
    .line 235
    move-object/from16 v16, v1

    .line 236
    .line 237
    const-string v1, "playbackRate"

    .line 238
    .line 239
    invoke-direct {v13, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    iget-boolean v0, v0, Lexpo/modules/audio/AudioPlayer;->t:Z

    .line 243
    .line 244
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    new-instance v1, Lkotlin/Pair;

    .line 249
    .line 250
    const-string v2, "shouldCorrectPitch"

    .line 251
    .line 252
    invoke-direct {v1, v2, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    new-instance v2, Lkotlin/Pair;

    .line 260
    .line 261
    const-string v3, "isBuffering"

    .line 262
    .line 263
    invoke-direct {v2, v3, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual/range {v16 .. v16}, Lhp2;->V0()Z

    .line 267
    .line 268
    .line 269
    move-result v0

    .line 270
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    new-instance v3, Lkotlin/Pair;

    .line 275
    .line 276
    move-object/from16 v22, v1

    .line 277
    .line 278
    const-string v1, "isLive"

    .line 279
    .line 280
    invoke-direct {v3, v1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    invoke-virtual/range {v16 .. v16}, Lhp2;->k()J

    .line 284
    .line 285
    .line 286
    move-result-wide v0

    .line 287
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    cmp-long v16, v0, v18

    .line 293
    .line 294
    if-nez v16, :cond_b

    .line 295
    .line 296
    const/4 v0, 0x0

    .line 297
    goto :goto_8

    .line 298
    :cond_b
    long-to-double v0, v0

    .line 299
    const-wide v18, 0x408f400000000000L    # 1000.0

    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    div-double v0, v0, v18

    .line 305
    .line 306
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 307
    .line 308
    .line 309
    move-result-object v0

    .line 310
    :goto_8
    new-instance v1, Lkotlin/Pair;

    .line 311
    .line 312
    move-object/from16 v23, v2

    .line 313
    .line 314
    const-string v2, "currentOffsetFromLive"

    .line 315
    .line 316
    invoke-direct {v1, v2, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 317
    .line 318
    .line 319
    new-instance v0, Lkotlin/Pair;

    .line 320
    .line 321
    const-string v2, "error"

    .line 322
    .line 323
    move-object/from16 v25, v1

    .line 324
    .line 325
    const/4 v1, 0x0

    .line 326
    invoke-direct {v0, v2, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 327
    .line 328
    .line 329
    move-object/from16 v26, v0

    .line 330
    .line 331
    move-object/from16 v24, v3

    .line 332
    .line 333
    move-object/from16 v16, v4

    .line 334
    .line 335
    move-object/from16 v18, v5

    .line 336
    .line 337
    move-object/from16 v20, v6

    .line 338
    .line 339
    move-object/from16 v19, v7

    .line 340
    .line 341
    move-object/from16 v17, v8

    .line 342
    .line 343
    move-object/from16 v21, v13

    .line 344
    .line 345
    move-object v13, v9

    .line 346
    filled-new-array/range {v10 .. v26}, [Lkotlin/Pair;

    .line 347
    .line 348
    .line 349
    move-result-object v0

    .line 350
    invoke-static {v0}, Lz35;->A([Lkotlin/Pair;)Ljava/util/Map;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    return-object v0
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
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
.end method

.method public final v(Lexpo/modules/audio/AudioLockScreenOptions;)V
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
.end method

.method public final z(Lexpo/modules/audio/Metadata;)V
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
.end method
