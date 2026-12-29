.class public final synthetic Lwo1;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lz27;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lwo1;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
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


# virtual methods
.method public final a()Ljava/util/Map;
    .locals 11

    .line 1
    iget p0, p0, Lwo1;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance p0, Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 12
    .line 13
    const/4 v4, 0x0

    .line 14
    const/4 v5, 0x1

    .line 15
    const-string v1, "WearConnectivity"

    .line 16
    .line 17
    const-string v2, "WearConnectivity"

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 21
    .line 22
    .line 23
    const-string v1, "WearConnectivity"

    .line 24
    .line 25
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    return-object p0

    .line 29
    :pswitch_0
    new-instance p0, Ljava/util/HashMap;

    .line 30
    .line 31
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 32
    .line 33
    .line 34
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 35
    .line 36
    const/4 v3, 0x0

    .line 37
    const/4 v4, 0x0

    .line 38
    const-string v1, "ReactNativeBlobUtil"

    .line 39
    .line 40
    const-string v2, "ReactNativeBlobUtil"

    .line 41
    .line 42
    const/4 v5, 0x1

    .line 43
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 44
    .line 45
    .line 46
    const-string v1, "ReactNativeBlobUtil"

    .line 47
    .line 48
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    return-object p0

    .line 52
    :pswitch_1
    new-instance p0, Ljava/util/HashMap;

    .line 53
    .line 54
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 55
    .line 56
    .line 57
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 58
    .line 59
    const-class v1, Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;

    .line 60
    .line 61
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    const/4 v4, 0x0

    .line 66
    const/4 v5, 0x0

    .line 67
    const-string v1, "ReactNativeBackgroundSensors"

    .line 68
    .line 69
    const/4 v3, 0x0

    .line 70
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 71
    .line 72
    .line 73
    const-string v1, "ReactNativeBackgroundSensors"

    .line 74
    .line 75
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    new-instance v2, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 79
    .line 80
    const-class v0, Lcom/reactlibrary/ZstdModule;

    .line 81
    .line 82
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    const/4 v6, 0x0

    .line 87
    const/4 v7, 0x1

    .line 88
    const-string v3, "BackgroundSensorsZstd"

    .line 89
    .line 90
    invoke-direct/range {v2 .. v7}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 91
    .line 92
    .line 93
    const-string v0, "BackgroundSensorsZstd"

    .line 94
    .line 95
    invoke-virtual {p0, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    return-object p0

    .line 99
    :pswitch_2
    new-instance p0, Ljava/util/HashMap;

    .line 100
    .line 101
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 102
    .line 103
    .line 104
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 105
    .line 106
    const/4 v4, 0x0

    .line 107
    const/4 v5, 0x1

    .line 108
    const-string v1, "RNZipArchive"

    .line 109
    .line 110
    const-string v2, "RNZipArchive"

    .line 111
    .line 112
    const/4 v3, 0x0

    .line 113
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 114
    .line 115
    .line 116
    const-string v1, "RNZipArchive"

    .line 117
    .line 118
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    return-object p0

    .line 122
    :pswitch_3
    new-instance p0, Ljava/util/HashMap;

    .line 123
    .line 124
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 125
    .line 126
    .line 127
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 128
    .line 129
    const/4 v3, 0x0

    .line 130
    const/4 v4, 0x0

    .line 131
    const-string v1, "RNViewShot"

    .line 132
    .line 133
    const-string v2, "RNViewShot"

    .line 134
    .line 135
    const/4 v5, 0x1

    .line 136
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 137
    .line 138
    .line 139
    const-string v1, "RNViewShot"

    .line 140
    .line 141
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    return-object p0

    .line 145
    :pswitch_4
    new-instance p0, Ljava/util/HashMap;

    .line 146
    .line 147
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 148
    .line 149
    .line 150
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 151
    .line 152
    const/4 v4, 0x0

    .line 153
    const/4 v5, 0x1

    .line 154
    const-string v1, "RNShare"

    .line 155
    .line 156
    const-string v2, "RNShare"

    .line 157
    .line 158
    const/4 v3, 0x0

    .line 159
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 160
    .line 161
    .line 162
    const-string v1, "RNShare"

    .line 163
    .line 164
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    return-object p0

    .line 168
    :pswitch_5
    new-instance p0, Ljava/util/HashMap;

    .line 169
    .line 170
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 171
    .line 172
    .line 173
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 174
    .line 175
    const/4 v4, 0x0

    .line 176
    const/4 v5, 0x1

    .line 177
    const-string v1, "RNSModule"

    .line 178
    .line 179
    const-string v2, "RNSModule"

    .line 180
    .line 181
    const/4 v3, 0x0

    .line 182
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 183
    .line 184
    .line 185
    const-string v1, "RNSModule"

    .line 186
    .line 187
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    return-object p0

    .line 191
    :pswitch_6
    const-class p0, Ly27;

    .line 192
    .line 193
    const-class v0, Lcom/swmansion/gesturehandler/react/RNGestureHandlerModule;

    .line 194
    .line 195
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    check-cast p0, Ly27;

    .line 203
    .line 204
    new-instance v1, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 205
    .line 206
    invoke-interface {p0}, Ly27;->name()Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v2

    .line 210
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v3

    .line 214
    invoke-interface {p0}, Ly27;->canOverrideExistingModule()Z

    .line 215
    .line 216
    .line 217
    move-result v4

    .line 218
    invoke-interface {p0}, Ly27;->needsEagerInit()Z

    .line 219
    .line 220
    .line 221
    move-result v5

    .line 222
    invoke-interface {p0}, Ly27;->isCxxModule()Z

    .line 223
    .line 224
    .line 225
    const/4 v6, 0x1

    .line 226
    invoke-direct/range {v1 .. v6}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 227
    .line 228
    .line 229
    new-instance p0, Lkotlin/Pair;

    .line 230
    .line 231
    const-string v0, "RNGestureHandlerModule"

    .line 232
    .line 233
    invoke-direct {p0, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 234
    .line 235
    .line 236
    filled-new-array {p0}, [Lkotlin/Pair;

    .line 237
    .line 238
    .line 239
    move-result-object p0

    .line 240
    invoke-static {p0}, Lz35;->B([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    .line 241
    .line 242
    .line 243
    move-result-object p0

    .line 244
    return-object p0

    .line 245
    :pswitch_7
    new-instance p0, Ljava/util/HashMap;

    .line 246
    .line 247
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 248
    .line 249
    .line 250
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 251
    .line 252
    const/4 v3, 0x0

    .line 253
    const/4 v4, 0x0

    .line 254
    const-string v1, "RNCDatePicker"

    .line 255
    .line 256
    const-string v2, "RNCDatePicker"

    .line 257
    .line 258
    const/4 v10, 0x1

    .line 259
    move v5, v10

    .line 260
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 261
    .line 262
    .line 263
    const-string v1, "RNCDatePicker"

    .line 264
    .line 265
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    new-instance v5, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 269
    .line 270
    const/4 v8, 0x0

    .line 271
    const/4 v9, 0x0

    .line 272
    const-string v6, "RNCTimePicker"

    .line 273
    .line 274
    const-string v7, "RNCTimePicker"

    .line 275
    .line 276
    invoke-direct/range {v5 .. v10}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 277
    .line 278
    .line 279
    const-string v0, "RNCTimePicker"

    .line 280
    .line 281
    invoke-virtual {p0, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    new-instance v5, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 285
    .line 286
    const-string v6, "RNCMaterialDatePicker"

    .line 287
    .line 288
    const-string v7, "RNCMaterialDatePicker"

    .line 289
    .line 290
    invoke-direct/range {v5 .. v10}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 291
    .line 292
    .line 293
    const-string v0, "RNCMaterialDatePicker"

    .line 294
    .line 295
    invoke-virtual {p0, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    new-instance v5, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 299
    .line 300
    const-string v6, "RNCMaterialTimePicker"

    .line 301
    .line 302
    const-string v7, "RNCMaterialTimePicker"

    .line 303
    .line 304
    invoke-direct/range {v5 .. v10}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 305
    .line 306
    .line 307
    const-string v0, "RNCMaterialTimePicker"

    .line 308
    .line 309
    invoke-virtual {p0, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    return-object p0

    .line 313
    :pswitch_8
    new-instance p0, Ljava/util/HashMap;

    .line 314
    .line 315
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 316
    .line 317
    .line 318
    new-instance v0, Lcom/facebook/react/module/model/ReactModuleInfo;

    .line 319
    .line 320
    const/4 v3, 0x0

    .line 321
    const/4 v4, 0x0

    .line 322
    const-string v1, "RNCNetInfo"

    .line 323
    .line 324
    const-string v2, "RNCNetInfo"

    .line 325
    .line 326
    const/4 v5, 0x1

    .line 327
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/module/model/ReactModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 328
    .line 329
    .line 330
    const-string v1, "RNCNetInfo"

    .line 331
    .line 332
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    .line 334
    .line 335
    return-object p0

    .line 336
    :pswitch_9
    sget-object p0, Lve2;->a:Lve2;

    .line 337
    .line 338
    return-object p0

    .line 339
    :pswitch_data_0
    .packed-switch 0x0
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
.end method
