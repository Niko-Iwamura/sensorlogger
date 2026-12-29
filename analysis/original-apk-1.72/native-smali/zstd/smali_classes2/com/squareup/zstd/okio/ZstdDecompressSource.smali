.class public final Lcom/squareup/zstd/okio/ZstdDecompressSource;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lv98;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u0000\u0018\u00002\u00020\u0001B\u0019\u0008\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000f\u0010\t\u001a\u00020\u0008H\u0002\u00a2\u0006\u0004\u0008\t\u0010\nJ\u001f\u0010\u000f\u001a\u00020\r2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\rH\u0016\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u000f\u0010\u0011\u001a\u00020\u0008H\u0016\u00a2\u0006\u0004\u0008\u0011\u0010\nJ\u000f\u0010\u0013\u001a\u00020\u0012H\u0016\u00a2\u0006\u0004\u0008\u0013\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u00028\u0006X\u0087\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0003\u0010\u0015R\u0014\u0010\u0005\u001a\u00020\u00048\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0005\u0010\u0016R\u0014\u0010\u0018\u001a\u00020\u00178\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u000b8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u00020\u00178\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u001c\u0010\u0019R\u0016\u0010\u001d\u001a\u00020\r8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\u001d\u0010\u001eR\u0016\u0010 \u001a\u00020\u001f8\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0006\n\u0004\u0008 \u0010!\u00a8\u0006\""
    }
    d2 = {
        "Lcom/squareup/zstd/okio/ZstdDecompressSource;",
        "Lv98;",
        "Lee0;",
        "source",
        "Lcom/squareup/zstd/ZstdDecompressor;",
        "decompressor",
        "<init>",
        "(Lee0;Lcom/squareup/zstd/ZstdDecompressor;)V",
        "",
        "refillIfNecessary",
        "()V",
        "Led0;",
        "sink",
        "",
        "byteCount",
        "read",
        "(Led0;J)J",
        "close",
        "Lv09;",
        "timeout",
        "()Lv09;",
        "Lee0;",
        "Lcom/squareup/zstd/ZstdDecompressor;",
        "Lbd0;",
        "inputCursor",
        "Lbd0;",
        "outputBuffer",
        "Led0;",
        "outputCursor",
        "lastDecompressResult",
        "J",
        "",
        "closed",
        "Z",
        "zstd-kmp-okio_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public closed:Z

.field private final decompressor:Lcom/squareup/zstd/ZstdDecompressor;

.field private final inputCursor:Lbd0;

.field private lastDecompressResult:J

.field private final outputBuffer:Led0;

.field private final outputCursor:Lbd0;

.field public final source:Lee0;


# direct methods
.method public constructor <init>(Lee0;Lcom/squareup/zstd/ZstdDecompressor;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 11
    .line 12
    iput-object p2, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->decompressor:Lcom/squareup/zstd/ZstdDecompressor;

    .line 13
    .line 14
    new-instance p1, Lbd0;

    .line 15
    .line 16
    invoke-direct {p1}, Lbd0;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->inputCursor:Lbd0;

    .line 20
    .line 21
    new-instance p1, Led0;

    .line 22
    .line 23
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 27
    .line 28
    new-instance p1, Lbd0;

    .line 29
    .line 30
    invoke-direct {p1}, Lbd0;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object p1, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputCursor:Lbd0;

    .line 34
    .line 35
    return-void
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

.method private final refillIfNecessary()V
    .locals 15

    .line 1
    :goto_0
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 2
    .line 3
    invoke-virtual {v0}, Led0;->D()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_7

    .line 8
    .line 9
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 10
    .line 11
    const-wide/16 v1, 0x1

    .line 12
    .line 13
    invoke-interface {v0, v1, v2}, Lee0;->e0(J)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const-wide/16 v1, 0x0

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    iget-wide v3, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->lastDecompressResult:J

    .line 22
    .line 23
    cmp-long p0, v3, v1

    .line 24
    .line 25
    if-nez p0, :cond_0

    .line 26
    .line 27
    goto/16 :goto_5

    .line 28
    .line 29
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    .line 30
    .line 31
    const-string v0, "EOF before end of stream"

    .line 32
    .line 33
    invoke-direct {p0, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p0

    .line 37
    :cond_1
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 38
    .line 39
    iget-object v3, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputCursor:Lbd0;

    .line 40
    .line 41
    invoke-virtual {v0, v3}, Led0;->z(Lbd0;)Lbd0;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    :try_start_0
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 46
    .line 47
    iget-wide v4, v0, Led0;->b:J

    .line 48
    .line 49
    invoke-virtual {v3}, Lbd0;->c()V

    .line 50
    .line 51
    .line 52
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 53
    .line 54
    invoke-interface {v0}, Lee0;->d()Led0;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    iget-object v6, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->inputCursor:Lbd0;

    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    sget-object v7, Lb;->a:[B

    .line 67
    .line 68
    sget-object v7, Ljh9;->d:Lbd0;

    .line 69
    .line 70
    if-ne v6, v7, :cond_2

    .line 71
    .line 72
    new-instance v6, Lbd0;

    .line 73
    .line 74
    invoke-direct {v6}, Lbd0;-><init>()V

    .line 75
    .line 76
    .line 77
    :cond_2
    iget-object v7, v6, Lbd0;->a:Led0;

    .line 78
    .line 79
    if-nez v7, :cond_4

    .line 80
    .line 81
    iput-object v0, v6, Lbd0;->a:Led0;

    .line 82
    .line 83
    const/4 v0, 0x0

    .line 84
    iput-boolean v0, v6, Lbd0;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 85
    .line 86
    const/4 v7, 0x0

    .line 87
    :try_start_1
    invoke-virtual {v6}, Lbd0;->f()I

    .line 88
    .line 89
    .line 90
    iget-object v8, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->decompressor:Lcom/squareup/zstd/ZstdDecompressor;

    .line 91
    .line 92
    iget-object v9, v3, Lbd0;->e:[B

    .line 93
    .line 94
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iget v10, v3, Lbd0;->g:I

    .line 98
    .line 99
    iget v11, v3, Lbd0;->f:I

    .line 100
    .line 101
    iget-object v12, v6, Lbd0;->e:[B

    .line 102
    .line 103
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    iget v13, v6, Lbd0;->g:I

    .line 107
    .line 108
    iget v14, v6, Lbd0;->f:I

    .line 109
    .line 110
    invoke-virtual/range {v8 .. v14}, Lcom/squareup/zstd/ZstdDecompressor;->decompressStream([BII[BII)J

    .line 111
    .line 112
    .line 113
    move-result-wide v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 114
    :try_start_2
    invoke-virtual {v6}, Lbd0;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 115
    .line 116
    .line 117
    move-object v0, v7

    .line 118
    goto :goto_2

    .line 119
    :catchall_0
    move-exception v0

    .line 120
    goto :goto_2

    .line 121
    :catchall_1
    move-exception v0

    .line 122
    move-object v8, v0

    .line 123
    :try_start_3
    invoke-virtual {v6}, Lbd0;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 124
    .line 125
    .line 126
    goto :goto_1

    .line 127
    :catchall_2
    move-exception v0

    .line 128
    :try_start_4
    invoke-static {v8, v0}, Lvnb;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 129
    .line 130
    .line 131
    :goto_1
    move-object v0, v8

    .line 132
    :goto_2
    if-nez v0, :cond_3

    .line 133
    .line 134
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 135
    .line 136
    iget-object v6, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->decompressor:Lcom/squareup/zstd/ZstdDecompressor;

    .line 137
    .line 138
    iget v6, v6, Lcom/squareup/zstd/ZstdDecompressor;->inputBytesProcessed:I

    .line 139
    .line 140
    int-to-long v8, v6

    .line 141
    invoke-interface {v0, v8, v9}, Lee0;->skip(J)V

    .line 142
    .line 143
    .line 144
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->decompressor:Lcom/squareup/zstd/ZstdDecompressor;

    .line 145
    .line 146
    iget v0, v0, Lcom/squareup/zstd/ZstdDecompressor;->outputBytesProcessed:I

    .line 147
    .line 148
    int-to-long v8, v0

    .line 149
    add-long/2addr v4, v8

    .line 150
    invoke-virtual {v3, v4, v5}, Lbd0;->i(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 151
    .line 152
    .line 153
    :try_start_5
    invoke-virtual {v3}, Lbd0;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 154
    .line 155
    .line 156
    goto :goto_4

    .line 157
    :catchall_3
    move-exception v0

    .line 158
    move-object v7, v0

    .line 159
    goto :goto_4

    .line 160
    :catchall_4
    move-exception v0

    .line 161
    move-object v7, v0

    .line 162
    goto :goto_3

    .line 163
    :cond_3
    :try_start_6
    throw v0

    .line 164
    :cond_4
    const-string v0, "already attached to a buffer"

    .line 165
    .line 166
    new-instance v4, Ljava/lang/IllegalStateException;

    .line 167
    .line 168
    invoke-direct {v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 172
    :goto_3
    :try_start_7
    invoke-virtual {v3}, Lbd0;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 173
    .line 174
    .line 175
    goto :goto_4

    .line 176
    :catchall_5
    move-exception v0

    .line 177
    invoke-static {v7, v0}, Lvnb;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 178
    .line 179
    .line 180
    :goto_4
    if-nez v7, :cond_6

    .line 181
    .line 182
    iput-wide v1, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->lastDecompressResult:J

    .line 183
    .line 184
    invoke-static {v1, v2}, Lcom/squareup/zstd/Zstd;->getErrorName(J)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    if-nez v0, :cond_5

    .line 189
    .line 190
    goto/16 :goto_0

    .line 191
    .line 192
    :cond_5
    const-string p0, "zstd decompress failed: "

    .line 193
    .line 194
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    invoke-static {p0}, Lmj3;->i(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :cond_6
    throw v7

    .line 203
    :cond_7
    :goto_5
    return-void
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
.method public close()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->closed:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->closed:Z

    .line 8
    .line 9
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 10
    .line 11
    invoke-virtual {v0}, Led0;->c()V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 15
    .line 16
    :try_start_0
    iget-object p0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->decompressor:Lcom/squareup/zstd/ZstdDecompressor;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    invoke-static {p0, v1}, Li4b;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 20
    .line 21
    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    :try_start_1
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception v1

    .line 29
    goto :goto_0

    .line 30
    :catchall_1
    move-exception p0

    .line 31
    move-object v1, p0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    :try_start_2
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_2
    move-exception p0

    .line 39
    invoke-static {v1, p0}, Lvnb;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 40
    .line 41
    .line 42
    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 43
    .line 44
    :goto_1
    return-void

    .line 45
    :cond_2
    throw v1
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

.method public read(Led0;J)J
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, 0x0

    .line 5
    .line 6
    cmp-long v2, p2, v0

    .line 7
    .line 8
    if-ltz v2, :cond_2

    .line 9
    .line 10
    iget-boolean v3, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->closed:Z

    .line 11
    .line 12
    if-nez v3, :cond_1

    .line 13
    .line 14
    if-nez v2, :cond_0

    .line 15
    .line 16
    return-wide v0

    .line 17
    :cond_0
    invoke-direct {p0}, Lcom/squareup/zstd/okio/ZstdDecompressSource;->refillIfNecessary()V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->outputBuffer:Led0;

    .line 21
    .line 22
    invoke-virtual {p0, p1, p2, p3}, Led0;->read(Led0;J)J

    .line 23
    .line 24
    .line 25
    move-result-wide p0

    .line 26
    return-wide p0

    .line 27
    :cond_1
    const-string p0, "closed"

    .line 28
    .line 29
    invoke-static {p0}, Lzm7;->l(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-wide v0

    .line 33
    :cond_2
    const-string p0, "byteCount < 0: "

    .line 34
    .line 35
    invoke-static {p2, p3, p0}, Lba2;->i(JLjava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p0}, Lxe0;->m(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    return-wide v0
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

.method public timeout()Lv09;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/squareup/zstd/okio/ZstdDecompressSource;->source:Lee0;

    .line 2
    .line 3
    invoke-interface {p0}, Lv98;->timeout()Lv09;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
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
