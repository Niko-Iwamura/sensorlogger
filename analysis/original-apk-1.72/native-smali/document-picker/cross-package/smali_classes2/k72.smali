.class public final Lk72;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Le06;


# static fields
.field public static final a:Lb06;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    .line 1
    new-instance v5, Lk72;

    .line 2
    .line 3
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v6, Lb06;

    .line 7
    .line 8
    new-instance v0, Ljb5;

    .line 9
    .line 10
    const/16 v7, 0x1a

    .line 11
    .line 12
    const-class v1, Lay5;

    .line 13
    .line 14
    sget-object v8, Lve2;->a:Lve2;

    .line 15
    .line 16
    invoke-direct {v0, v7, v1, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    filled-new-array {v0}, [Ljb5;

    .line 20
    .line 21
    .line 22
    move-result-object v9

    .line 23
    new-instance v0, Ld06;

    .line 24
    .line 25
    new-instance v1, Ljb5;

    .line 26
    .line 27
    const-class v10, Lexpo/modules/kotlin/records/Field;

    .line 28
    .line 29
    invoke-direct {v1, v7, v10, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    filled-new-array {v1}, [Ljb5;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    const/4 v1, 0x0

    .line 37
    const/4 v3, 0x0

    .line 38
    const-class v4, Landroid/net/Uri;

    .line 39
    .line 40
    invoke-static {v4, v1, v3}, Ll06;->a(Ljava/lang/Class;ZLb06;)Lg06;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    const/4 v4, 0x0

    .line 45
    const-string v1, "uri"

    .line 46
    .line 47
    invoke-direct/range {v0 .. v5}, Ld06;-><init>(Ljava/lang/String;[Ljb5;Li06;ILe06;)V

    .line 48
    .line 49
    .line 50
    move-object v11, v0

    .line 51
    new-instance v0, Ld06;

    .line 52
    .line 53
    new-instance v1, Ljb5;

    .line 54
    .line 55
    invoke-direct {v1, v7, v10, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    filled-new-array {v1}, [Ljb5;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    sget-object v3, Ll06;->i:Lg06;

    .line 63
    .line 64
    const/4 v4, 0x1

    .line 65
    const-string v1, "name"

    .line 66
    .line 67
    invoke-direct/range {v0 .. v5}, Ld06;-><init>(Ljava/lang/String;[Ljb5;Li06;ILe06;)V

    .line 68
    .line 69
    .line 70
    move-object v12, v0

    .line 71
    new-instance v0, Ld06;

    .line 72
    .line 73
    new-instance v1, Ljb5;

    .line 74
    .line 75
    invoke-direct {v1, v7, v10, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    filled-new-array {v1}, [Ljb5;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    sget-object v3, Ll06;->j:Lg06;

    .line 83
    .line 84
    const/4 v4, 0x2

    .line 85
    const-string v1, "mimeType"

    .line 86
    .line 87
    invoke-direct/range {v0 .. v5}, Ld06;-><init>(Ljava/lang/String;[Ljb5;Li06;ILe06;)V

    .line 88
    .line 89
    .line 90
    move-object v13, v0

    .line 91
    new-instance v0, Ld06;

    .line 92
    .line 93
    new-instance v1, Ljb5;

    .line 94
    .line 95
    invoke-direct {v1, v7, v10, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    filled-new-array {v1}, [Ljb5;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    sget-object v3, Ll06;->d:Lg06;

    .line 103
    .line 104
    const/4 v4, 0x3

    .line 105
    const-string v1, "size"

    .line 106
    .line 107
    invoke-direct/range {v0 .. v5}, Ld06;-><init>(Ljava/lang/String;[Ljb5;Li06;ILe06;)V

    .line 108
    .line 109
    .line 110
    move-object v14, v0

    .line 111
    new-instance v0, Ld06;

    .line 112
    .line 113
    new-instance v1, Ljb5;

    .line 114
    .line 115
    invoke-direct {v1, v7, v10, v8}, Ljb5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    filled-new-array {v1}, [Ljb5;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    sget-object v3, Ll06;->c:Lg06;

    .line 123
    .line 124
    const/4 v4, 0x4

    .line 125
    const-string v1, "lastModified"

    .line 126
    .line 127
    invoke-direct/range {v0 .. v5}, Ld06;-><init>(Ljava/lang/String;[Ljb5;Li06;ILe06;)V

    .line 128
    .line 129
    .line 130
    filled-new-array {v11, v12, v13, v14, v0}, [Ld06;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    new-instance v10, Ltr1;

    .line 135
    .line 136
    const/16 v1, 0x17

    .line 137
    .line 138
    invoke-direct {v10, v1}, Ltr1;-><init>(I)V

    .line 139
    .line 140
    .line 141
    new-instance v11, Ltr1;

    .line 142
    .line 143
    invoke-direct {v11, v1}, Ltr1;-><init>(I)V

    .line 144
    .line 145
    .line 146
    new-instance v12, Ltr1;

    .line 147
    .line 148
    invoke-direct {v12, v1}, Ltr1;-><init>(I)V

    .line 149
    .line 150
    .line 151
    new-instance v13, Ltr1;

    .line 152
    .line 153
    invoke-direct {v13, v1}, Ltr1;-><init>(I)V

    .line 154
    .line 155
    .line 156
    new-instance v14, Ltr1;

    .line 157
    .line 158
    invoke-direct {v14, v1}, Ltr1;-><init>(I)V

    .line 159
    .line 160
    .line 161
    new-instance v15, Ltr1;

    .line 162
    .line 163
    invoke-direct {v15, v1}, Ltr1;-><init>(I)V

    .line 164
    .line 165
    .line 166
    new-instance v2, Ltr1;

    .line 167
    .line 168
    invoke-direct {v2, v1}, Ltr1;-><init>(I)V

    .line 169
    .line 170
    .line 171
    new-instance v3, Ltr1;

    .line 172
    .line 173
    invoke-direct {v3, v1}, Ltr1;-><init>(I)V

    .line 174
    .line 175
    .line 176
    new-instance v4, Ltr1;

    .line 177
    .line 178
    invoke-direct {v4, v1}, Ltr1;-><init>(I)V

    .line 179
    .line 180
    .line 181
    move-object/from16 v16, v2

    .line 182
    .line 183
    move-object/from16 v17, v3

    .line 184
    .line 185
    move-object/from16 v18, v4

    .line 186
    .line 187
    filled-new-array/range {v10 .. v18}, [Ltr1;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    const-class v2, Lexpo/modules/documentpicker/DocumentInfo;

    .line 192
    .line 193
    invoke-direct {v6, v2, v9, v0, v1}, Lb06;-><init>(Ljava/lang/Class;[Ljb5;[Ld06;[Ltr1;)V

    .line 194
    .line 195
    .line 196
    sput-object v6, Lk72;->a:Lb06;

    .line 197
    .line 198
    return-void
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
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
.end method


# virtual methods
.method public final __pika$PropertyGet(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    .line 1
    if-eqz p2, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    if-eq p2, p0, :cond_3

    .line 5
    .line 6
    const/4 p0, 0x2

    .line 7
    if-eq p2, p0, :cond_2

    .line 8
    .line 9
    const/4 p0, 0x3

    .line 10
    if-eq p2, p0, :cond_1

    .line 11
    .line 12
    const/4 p0, 0x4

    .line 13
    if-ne p2, p0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 19
    .line 20
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentInfo;->getLastModified()J

    .line 21
    .line 22
    .line 23
    move-result-wide p0

    .line 24
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0

    .line 29
    :cond_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Lv59;->o(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const/4 p0, 0x0

    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 42
    .line 43
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentInfo;->getSize()Ljava/lang/Long;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 52
    .line 53
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentInfo;->getMimeType()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0

    .line 58
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 62
    .line 63
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentInfo;->getName()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 72
    .line 73
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentInfo;->getUri()Landroid/net/Uri;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0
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
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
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
.end method

.method public final __pika$PropertySet(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    if-eqz p2, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    if-eq p2, p0, :cond_3

    .line 5
    .line 6
    const/4 p0, 0x2

    .line 7
    if-eq p2, p0, :cond_2

    .line 8
    .line 9
    const/4 p0, 0x3

    .line 10
    if-eq p2, p0, :cond_1

    .line 11
    .line 12
    const/4 p0, 0x4

    .line 13
    if-ne p2, p0, :cond_0

    .line 14
    .line 15
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 16
    .line 17
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    check-cast p3, Ljava/lang/Long;

    .line 21
    .line 22
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 23
    .line 24
    .line 25
    move-result-wide p2

    .line 26
    iput-wide p2, p1, Lexpo/modules/documentpicker/DocumentInfo;->lastModified:J

    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Lv59;->o(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 38
    .line 39
    check-cast p3, Ljava/lang/Long;

    .line 40
    .line 41
    iput-object p3, p1, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;

    .line 42
    .line 43
    return-void

    .line 44
    :cond_2
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 45
    .line 46
    check-cast p3, Ljava/lang/String;

    .line 47
    .line 48
    iput-object p3, p1, Lexpo/modules/documentpicker/DocumentInfo;->mimeType:Ljava/lang/String;

    .line 49
    .line 50
    return-void

    .line 51
    :cond_3
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 52
    .line 53
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    check-cast p3, Ljava/lang/String;

    .line 57
    .line 58
    iput-object p3, p1, Lexpo/modules/documentpicker/DocumentInfo;->name:Ljava/lang/String;

    .line 59
    .line 60
    return-void

    .line 61
    :cond_4
    check-cast p1, Lexpo/modules/documentpicker/DocumentInfo;

    .line 62
    .line 63
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    check-cast p3, Landroid/net/Uri;

    .line 67
    .line 68
    iput-object p3, p1, Lexpo/modules/documentpicker/DocumentInfo;->uri:Landroid/net/Uri;

    .line 69
    .line 70
    return-void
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
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
.end method
