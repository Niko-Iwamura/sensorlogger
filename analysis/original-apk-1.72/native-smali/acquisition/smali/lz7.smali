.class public final Llz7;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# direct methods
.method public static a(I)Landroid/hardware/Sensor;
    .locals 3

    .line 1
    sget-object v0, Lmz7;->o:Landroid/hardware/SensorManager;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, Landroid/hardware/Sensor;

    .line 24
    .line 25
    invoke-virtual {v1}, Landroid/hardware/Sensor;->isWakeUpSensor()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    return-object v1

    .line 32
    :cond_1
    invoke-static {p0}, Lb41;->Y(Ljava/util/List;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Landroid/hardware/Sensor;

    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_2
    const-string p0, "sensorManager"

    .line 40
    .line 41
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    const/4 p0, 0x0

    .line 45
    throw p0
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
.end method

.method public static c()I
    .locals 5

    .line 1
    sget-object v0, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_2

    .line 7
    :cond_0
    const-string v2, "android.permission.ACCESS_BACKGROUND_LOCATION"

    .line 8
    .line 9
    invoke-static {v0, v2}, Loza;->a(Landroid/content/Context;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v2, 0x1

    .line 14
    if-nez v0, :cond_1

    .line 15
    .line 16
    move v0, v2

    .line 17
    goto :goto_0

    .line 18
    :cond_1
    move v0, v1

    .line 19
    :goto_0
    sget-object v3, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 20
    .line 21
    if-eqz v3, :cond_5

    .line 22
    .line 23
    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    .line 24
    .line 25
    invoke-static {v3, v4}, Loza;->a(Landroid/content/Context;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-nez v3, :cond_2

    .line 30
    .line 31
    move v3, v2

    .line 32
    goto :goto_1

    .line 33
    :cond_2
    move v3, v1

    .line 34
    :goto_1
    if-eqz v0, :cond_3

    .line 35
    .line 36
    if-eqz v3, :cond_3

    .line 37
    .line 38
    return v2

    .line 39
    :cond_3
    if-eqz v3, :cond_4

    .line 40
    .line 41
    const/4 v0, 0x2

    .line 42
    return v0

    .line 43
    :cond_4
    :goto_2
    return v1

    .line 44
    :cond_5
    const-string v0, "context"

    .line 45
    .line 46
    invoke-static {v0}, Lg64;->r(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    throw v0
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

.method public static d(Landroid/location/Location;Ljava/lang/String;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {v0, v1, p1}, Llz7;->j(JLjava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    .line 17
    .line 18
    .line 19
    move-result-wide v1

    .line 20
    sget-wide v3, Lmz7;->d:J

    .line 21
    .line 22
    add-long/2addr v1, v3

    .line 23
    long-to-double v1, v1

    .line 24
    const-string v3, "time"

    .line 25
    .line 26
    invoke-interface {v0, v3, v1, v2}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 27
    .line 28
    .line 29
    const-string v1, "name"

    .line 30
    .line 31
    invoke-interface {v0, v1, p1}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const-string v2, "latitude"

    .line 39
    .line 40
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    .line 41
    .line 42
    .line 43
    move-result-wide v3

    .line 44
    invoke-interface {v1, v2, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 45
    .line 46
    .line 47
    const-string v2, "longitude"

    .line 48
    .line 49
    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    .line 50
    .line 51
    .line 52
    move-result-wide v3

    .line 53
    invoke-interface {v1, v2, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 54
    .line 55
    .line 56
    const-string v2, "altitude"

    .line 57
    .line 58
    invoke-virtual {p0}, Landroid/location/Location;->getAltitude()D

    .line 59
    .line 60
    .line 61
    move-result-wide v3

    .line 62
    invoke-interface {v1, v2, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0}, Landroid/location/Location;->getBearing()F

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    float-to-double v2, v2

    .line 70
    const-string v4, "bearing"

    .line 71
    .line 72
    invoke-interface {v1, v4, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/location/Location;->getSpeed()F

    .line 76
    .line 77
    .line 78
    move-result v2

    .line 79
    float-to-double v2, v2

    .line 80
    const-string v4, "speed"

    .line 81
    .line 82
    invoke-interface {v1, v4, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    float-to-double v2, v2

    .line 90
    const-string v4, "horizontalAccuracy"

    .line 91
    .line 92
    invoke-interface {v1, v4, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 93
    .line 94
    .line 95
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 96
    .line 97
    const/16 v3, 0x1a

    .line 98
    .line 99
    if-lt v2, v3, :cond_1

    .line 100
    .line 101
    invoke-static {p0}, Lvu6;->a(Landroid/location/Location;)F

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    float-to-double v3, v3

    .line 106
    const-string v5, "verticalAccuracy"

    .line 107
    .line 108
    invoke-interface {v1, v5, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 109
    .line 110
    .line 111
    invoke-static {p0}, Lvu6;->x(Landroid/location/Location;)F

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    float-to-double v3, v3

    .line 116
    const-string v5, "speedAccuracy"

    .line 117
    .line 118
    invoke-interface {v1, v5, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 119
    .line 120
    .line 121
    invoke-static {p0}, Lvu6;->D(Landroid/location/Location;)F

    .line 122
    .line 123
    .line 124
    move-result v3

    .line 125
    float-to-double v3, v3

    .line 126
    const-string v5, "bearingAccuracy"

    .line 127
    .line 128
    invoke-interface {v1, v5, v3, v4}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 129
    .line 130
    .line 131
    :cond_1
    const/16 v3, 0x22

    .line 132
    .line 133
    if-lt v2, v3, :cond_4

    .line 134
    .line 135
    invoke-static {p0}, Lkj3;->n(Landroid/location/Location;)Z

    .line 136
    .line 137
    .line 138
    move-result v2

    .line 139
    const-string v3, "altitudeAboveMeanSeaLevel"

    .line 140
    .line 141
    if-eqz v2, :cond_2

    .line 142
    .line 143
    invoke-static {p0}, Lkj3;->a(Landroid/location/Location;)D

    .line 144
    .line 145
    .line 146
    move-result-wide v4

    .line 147
    invoke-interface {v1, v3, v4, v5}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 148
    .line 149
    .line 150
    goto :goto_0

    .line 151
    :cond_2
    invoke-interface {v1, v3}, Lcom/facebook/react/bridge/WritableMap;->putNull(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    :goto_0
    invoke-static {p0}, Lkj3;->r(Landroid/location/Location;)Z

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    const-string v3, "mslAltitudeAccuracy"

    .line 159
    .line 160
    if-eqz v2, :cond_3

    .line 161
    .line 162
    invoke-static {p0}, Lkj3;->c(Landroid/location/Location;)F

    .line 163
    .line 164
    .line 165
    move-result p0

    .line 166
    float-to-double v4, p0

    .line 167
    invoke-interface {v1, v3, v4, v5}, Lcom/facebook/react/bridge/WritableMap;->putDouble(Ljava/lang/String;D)V

    .line 168
    .line 169
    .line 170
    goto :goto_1

    .line 171
    :cond_3
    invoke-interface {v1, v3}, Lcom/facebook/react/bridge/WritableMap;->putNull(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    :cond_4
    :goto_1
    const-string p0, "values"

    .line 175
    .line 176
    invoke-interface {v0, p0, v1}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 177
    .line 178
    .line 179
    invoke-static {p1, v0}, Llz7;->h(Ljava/lang/String;Lcom/facebook/react/bridge/WritableMap;)V

    .line 180
    .line 181
    .line 182
    return-void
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
.end method

.method public static e(Ljava/util/List;)V
    .locals 14

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto/16 :goto_5

    .line 9
    .line 10
    :cond_0
    invoke-static {}, Llz7;->c()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_13

    .line 23
    .line 24
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Ljava/util/HashMap;

    .line 29
    .line 30
    const-string v2, "name"

    .line 31
    .line 32
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    instance-of v4, v3, Ljava/lang/String;

    .line 37
    .line 38
    const/4 v5, 0x0

    .line 39
    if-eqz v4, :cond_2

    .line 40
    .line 41
    check-cast v3, Ljava/lang/String;

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_2
    move-object v3, v5

    .line 45
    :goto_1
    const-string v4, "sampleFrequencyMs"

    .line 46
    .line 47
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v6

    .line 51
    instance-of v7, v6, Ljava/lang/Double;

    .line 52
    .line 53
    if-eqz v7, :cond_3

    .line 54
    .line 55
    check-cast v6, Ljava/lang/Double;

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_3
    move-object v6, v5

    .line 59
    :goto_2
    if-eqz v6, :cond_4

    .line 60
    .line 61
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    .line 62
    .line 63
    .line 64
    move-result-wide v6

    .line 65
    goto :goto_3

    .line 66
    :cond_4
    const-wide/16 v6, 0x0

    .line 67
    .line 68
    :goto_3
    if-eqz v3, :cond_5

    .line 69
    .line 70
    sget-object v8, Lmz7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 71
    .line 72
    double-to-long v6, v6

    .line 73
    const-wide/16 v9, 0x5

    .line 74
    .line 75
    sub-long/2addr v6, v9

    .line 76
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 77
    .line 78
    .line 79
    move-result-object v6

    .line 80
    invoke-virtual {v8, v3, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    :cond_5
    sget-object v6, Lmz7;->w:Ljava/util/LinkedHashMap;

    .line 84
    .line 85
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    invoke-virtual {v6, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    check-cast v2, Ljava/lang/Integer;

    .line 94
    .line 95
    if-eqz v2, :cond_1

    .line 96
    .line 97
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    const/4 v6, -0x1

    .line 102
    if-ne v2, v6, :cond_a

    .line 103
    .line 104
    sget-object v2, Lmz7;->a:Llz7;

    .line 105
    .line 106
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    check-cast v0, Ljava/lang/Double;

    .line 114
    .line 115
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 116
    .line 117
    .line 118
    move-result-wide v3

    .line 119
    if-nez v1, :cond_6

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_6
    new-instance v0, Lkx4;

    .line 123
    .line 124
    double-to-long v3, v3

    .line 125
    const/16 v6, 0x64

    .line 126
    .line 127
    invoke-direct {v0, v6, v3, v4}, Lkx4;-><init>(IJ)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, v3, v4}, Lkx4;->d(J)V

    .line 131
    .line 132
    .line 133
    const-wide/16 v3, 0x2710

    .line 134
    .line 135
    invoke-virtual {v0, v3, v4}, Lkx4;->b(J)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v0}, Lkx4;->a()Lcom/google/android/gms/location/LocationRequest;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    sget-object v3, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 143
    .line 144
    if-eqz v3, :cond_9

    .line 145
    .line 146
    invoke-static {v3}, Lpx4;->a(Landroid/content/Context;)Ldda;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    sget-object v4, Lmz7;->l:Ljz7;

    .line 151
    .line 152
    const-string v6, "locationCallback"

    .line 153
    .line 154
    if-eqz v4, :cond_8

    .line 155
    .line 156
    invoke-virtual {v3, v4}, Ldda;->g(Liv4;)Liob;

    .line 157
    .line 158
    .line 159
    sget-object v4, Lmz7;->l:Ljz7;

    .line 160
    .line 161
    if-eqz v4, :cond_7

    .line 162
    .line 163
    invoke-virtual {v2}, Llz7;->b()Landroid/os/Handler;

    .line 164
    .line 165
    .line 166
    move-result-object v2

    .line 167
    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    invoke-virtual {v3, v0, v4, v2}, Ldda;->h(Lcom/google/android/gms/location/LocationRequest;Liv4;Landroid/os/Looper;)Liob;

    .line 172
    .line 173
    .line 174
    goto/16 :goto_0

    .line 175
    .line 176
    :cond_7
    invoke-static {v6}, Lg64;->r(Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    throw v5

    .line 180
    :cond_8
    invoke-static {v6}, Lg64;->r(Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    throw v5

    .line 184
    :cond_9
    const-string p0, "context"

    .line 185
    .line 186
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw v5

    .line 190
    :cond_a
    const/4 v6, -0x3

    .line 191
    if-ne v2, v6, :cond_c

    .line 192
    .line 193
    sget-object v6, Lmz7;->j:Liz7;

    .line 194
    .line 195
    if-eqz v6, :cond_c

    .line 196
    .line 197
    sget-object v2, Lmz7;->a:Llz7;

    .line 198
    .line 199
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    check-cast v0, Ljava/lang/Double;

    .line 207
    .line 208
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 209
    .line 210
    .line 211
    move-result-wide v2

    .line 212
    sget-object v0, Lmz7;->j:Liz7;

    .line 213
    .line 214
    if-eqz v0, :cond_b

    .line 215
    .line 216
    const-string v4, "gps"

    .line 217
    .line 218
    invoke-static {v2, v3, v1, v4, v0}, Llz7;->f(DILjava/lang/String;Landroid/location/LocationListener;)V

    .line 219
    .line 220
    .line 221
    goto/16 :goto_0

    .line 222
    .line 223
    :cond_b
    const-string p0, "locationListenerGps"

    .line 224
    .line 225
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    throw v5

    .line 229
    :cond_c
    const/4 v6, -0x2

    .line 230
    if-ne v2, v6, :cond_e

    .line 231
    .line 232
    sget-object v2, Lmz7;->k:Liz7;

    .line 233
    .line 234
    if-eqz v2, :cond_e

    .line 235
    .line 236
    sget-object v2, Lmz7;->a:Llz7;

    .line 237
    .line 238
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 243
    .line 244
    .line 245
    check-cast v0, Ljava/lang/Double;

    .line 246
    .line 247
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 248
    .line 249
    .line 250
    move-result-wide v2

    .line 251
    sget-object v0, Lmz7;->k:Liz7;

    .line 252
    .line 253
    if-eqz v0, :cond_d

    .line 254
    .line 255
    const-string v4, "network"

    .line 256
    .line 257
    invoke-static {v2, v3, v1, v4, v0}, Llz7;->f(DILjava/lang/String;Landroid/location/LocationListener;)V

    .line 258
    .line 259
    .line 260
    goto/16 :goto_0

    .line 261
    .line 262
    :cond_d
    const-string p0, "locationListenerNetwork"

    .line 263
    .line 264
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    throw v5

    .line 268
    :cond_e
    if-eqz v3, :cond_1

    .line 269
    .line 270
    sget-object v2, Lmz7;->a:Llz7;

    .line 271
    .line 272
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v0

    .line 276
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 277
    .line 278
    .line 279
    check-cast v0, Ljava/lang/Double;

    .line 280
    .line 281
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 282
    .line 283
    .line 284
    move-result-wide v6

    .line 285
    invoke-static {v3}, Llz7;->g(Ljava/lang/String;)Landroid/hardware/Sensor;

    .line 286
    .line 287
    .line 288
    move-result-object v10

    .line 289
    if-eqz v10, :cond_1

    .line 290
    .line 291
    :try_start_0
    sget-object v0, Lmz7;->o:Landroid/hardware/SensorManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    .line 293
    const-string v4, "sensorManager"

    .line 294
    .line 295
    if-eqz v0, :cond_12

    .line 296
    .line 297
    :try_start_1
    sget-object v8, Lmz7;->m:Lkz7;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 298
    .line 299
    const-string v9, "sensorCallback"

    .line 300
    .line 301
    if-eqz v8, :cond_11

    .line 302
    .line 303
    :try_start_2
    invoke-virtual {v0, v8, v10}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 304
    .line 305
    .line 306
    sget-object v0, Lmz7;->C:Ljava/util/concurrent/ConcurrentHashMap;

    .line 307
    .line 308
    invoke-virtual {v0, v10, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    invoke-virtual {v2}, Llz7;->b()Landroid/os/Handler;

    .line 312
    .line 313
    .line 314
    move-result-object v13

    .line 315
    sget-object v8, Lmz7;->o:Landroid/hardware/SensorManager;

    .line 316
    .line 317
    if-eqz v8, :cond_10

    .line 318
    .line 319
    move-object v0, v9

    .line 320
    sget-object v9, Lmz7;->m:Lkz7;

    .line 321
    .line 322
    if-eqz v9, :cond_f

    .line 323
    .line 324
    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    mul-double/2addr v6, v2

    .line 330
    double-to-int v11, v6

    .line 331
    sget v12, Lmz7;->r:I

    .line 332
    .line 333
    invoke-virtual/range {v8 .. v13}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;IILandroid/os/Handler;)Z

    .line 334
    .line 335
    .line 336
    goto/16 :goto_0

    .line 337
    .line 338
    :catch_0
    move-exception v0

    .line 339
    goto :goto_4

    .line 340
    :cond_f
    invoke-static {v0}, Lg64;->r(Ljava/lang/String;)V

    .line 341
    .line 342
    .line 343
    throw v5

    .line 344
    :cond_10
    invoke-static {v4}, Lg64;->r(Ljava/lang/String;)V

    .line 345
    .line 346
    .line 347
    throw v5

    .line 348
    :cond_11
    move-object v0, v9

    .line 349
    invoke-static {v0}, Lg64;->r(Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    throw v5

    .line 353
    :cond_12
    invoke-static {v4}, Lg64;->r(Ljava/lang/String;)V

    .line 354
    .line 355
    .line 356
    throw v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 357
    :goto_4
    const-string v2, "Sensors"

    .line 358
    .line 359
    const-string v3, "Failed to register sensor listener"

    .line 360
    .line 361
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    .line 363
    .line 364
    goto/16 :goto_0

    .line 365
    .line 366
    :cond_13
    :goto_5
    return-void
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
.end method

.method public static f(DILjava/lang/String;Landroid/location/LocationListener;)V
    .locals 6

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    sget-object p2, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 5
    .line 6
    if-eqz p2, :cond_2

    .line 7
    .line 8
    const-string v0, "location"

    .line 9
    .line 10
    invoke-virtual {p2, v0}, Lcom/facebook/react/bridge/ReactContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    move-object v0, p2

    .line 18
    check-cast v0, Landroid/location/LocationManager;

    .line 19
    .line 20
    invoke-virtual {v0, p3}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    if-eqz p2, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0, p4}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 27
    .line 28
    .line 29
    double-to-long v2, p0

    .line 30
    const/4 v4, 0x0

    .line 31
    move-object v1, p3

    .line 32
    move-object v5, p4

    .line 33
    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    :goto_0
    return-void

    .line 37
    :cond_2
    const-string p0, "context"

    .line 38
    .line 39
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    const/4 p0, 0x0

    .line 43
    throw p0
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
.end method

.method public static g(Ljava/lang/String;)Landroid/hardware/Sensor;
    .locals 6

    .line 1
    sget-object v0, Lmz7;->w:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Integer;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-eqz v0, :cond_5

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    sget-object v2, Lmz7;->A:Ljava/util/Set;

    .line 17
    .line 18
    invoke-interface {v2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_4

    .line 23
    .line 24
    invoke-static {v0}, Llz7;->a(I)Landroid/hardware/Sensor;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    if-nez p0, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    sget-object v2, Lmz7;->o:Landroid/hardware/SensorManager;

    .line 32
    .line 33
    if-eqz v2, :cond_3

    .line 34
    .line 35
    invoke-virtual {v2, v0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-eqz v2, :cond_2

    .line 51
    .line 52
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    move-object v3, v2

    .line 57
    check-cast v3, Landroid/hardware/Sensor;

    .line 58
    .line 59
    if-eq v3, p0, :cond_1

    .line 60
    .line 61
    invoke-virtual {v3}, Landroid/hardware/Sensor;->getVendor()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getVendor()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    invoke-static {v4, v5}, Lg64;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v4

    .line 73
    if-eqz v4, :cond_1

    .line 74
    .line 75
    invoke-virtual {v3}, Landroid/hardware/Sensor;->isWakeUpSensor()Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    invoke-virtual {p0}, Landroid/hardware/Sensor;->isWakeUpSensor()Z

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    if-ne v3, v4, :cond_1

    .line 84
    .line 85
    move-object v1, v2

    .line 86
    :cond_2
    check-cast v1, Landroid/hardware/Sensor;

    .line 87
    .line 88
    return-object v1

    .line 89
    :cond_3
    const-string p0, "sensorManager"

    .line 90
    .line 91
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v1

    .line 95
    :cond_4
    invoke-static {v0}, Llz7;->a(I)Landroid/hardware/Sensor;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    return-object p0

    .line 100
    :cond_5
    :goto_0
    return-object v1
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
.end method

.method public static h(Ljava/lang/String;Lcom/facebook/react/bridge/WritableMap;)V
    .locals 9

    .line 1
    sget p0, Lmz7;->c:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const/16 v1, 0x1f4

    .line 5
    .line 6
    const-wide/16 v2, 0x64

    .line 7
    .line 8
    const/4 v4, 0x0

    .line 9
    if-nez p0, :cond_a

    .line 10
    .line 11
    sget-object p0, Lmz7;->p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    goto/16 :goto_9

    .line 16
    .line 17
    :cond_0
    sget-wide v5, Lmz7;->s:J

    .line 18
    .line 19
    const-wide/16 v7, 0x0

    .line 20
    .line 21
    cmp-long p0, v5, v7

    .line 22
    .line 23
    if-gtz p0, :cond_2

    .line 24
    .line 25
    sget-object p0, Lmz7;->p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

    .line 26
    .line 27
    if-eqz p0, :cond_1

    .line 28
    .line 29
    const-string v0, "data"

    .line 30
    .line 31
    invoke-interface {p0, v0, p1}, Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;->emit(Ljava/lang/String;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_1
    const-string p0, "emitter"

    .line 36
    .line 37
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw v4

    .line 41
    :cond_2
    if-lez p0, :cond_3

    .line 42
    .line 43
    move-wide v2, v5

    .line 44
    goto :goto_0

    .line 45
    :cond_3
    sget p0, Lmz7;->r:I

    .line 46
    .line 47
    const/16 v5, 0x4e20

    .line 48
    .line 49
    if-gt p0, v5, :cond_4

    .line 50
    .line 51
    const-wide/16 v2, 0x14

    .line 52
    .line 53
    :cond_4
    :goto_0
    sget-object p0, Lmz7;->f:Ljava/lang/Object;

    .line 54
    .line 55
    monitor-enter p0

    .line 56
    :try_start_0
    sget-object v5, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 57
    .line 58
    invoke-interface {v5, p1}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 62
    .line 63
    .line 64
    move-result-wide v5

    .line 65
    sget-object p1, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 66
    .line 67
    invoke-interface {p1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    sget-wide v7, Lmz7;->h:J

    .line 72
    .line 73
    sub-long v7, v5, v7

    .line 74
    .line 75
    cmp-long v7, v7, v2

    .line 76
    .line 77
    if-gtz v7, :cond_8

    .line 78
    .line 79
    if-lt p1, v1, :cond_5

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_5
    sget-object p1, Lmz7;->a:Llz7;

    .line 83
    .line 84
    sget-boolean p1, Lmz7;->D:Z

    .line 85
    .line 86
    if-eqz p1, :cond_6

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_6
    sget-object p1, Lmz7;->u:Landroid/os/Handler;

    .line 90
    .line 91
    if-nez p1, :cond_7

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_7
    sput-boolean v0, Lmz7;->D:Z

    .line 95
    .line 96
    sget-object v0, Lmz7;->E:Lba;

    .line 97
    .line 98
    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 99
    .line 100
    .line 101
    :goto_1
    move-object p1, v4

    .line 102
    goto :goto_3

    .line 103
    :catchall_0
    move-exception p1

    .line 104
    goto :goto_4

    .line 105
    :cond_8
    :goto_2
    sget-object p1, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 106
    .line 107
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sput-object v0, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 112
    .line 113
    sput-wide v5, Lmz7;->h:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    .line 115
    :goto_3
    monitor-exit p0

    .line 116
    if-eqz p1, :cond_12

    .line 117
    .line 118
    sget-object p0, Lmz7;->p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

    .line 119
    .line 120
    if-eqz p0, :cond_9

    .line 121
    .line 122
    const-string v0, "data"

    .line 123
    .line 124
    invoke-interface {p0, v0, p1}, Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;->emit(Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    return-void

    .line 128
    :cond_9
    const-string p0, "emitter"

    .line 129
    .line 130
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    throw v4

    .line 134
    :goto_4
    monitor-exit p0

    .line 135
    throw p1

    .line 136
    :cond_a
    if-ne p0, v0, :cond_12

    .line 137
    .line 138
    sget-object p0, Lmz7;->i:Lcom/wearconnectivity/WearConnectivityModule;

    .line 139
    .line 140
    if-nez p0, :cond_c

    .line 141
    .line 142
    sget-object p0, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 143
    .line 144
    if-eqz p0, :cond_b

    .line 145
    .line 146
    const-class v5, Lcom/wearconnectivity/WearConnectivityModule;

    .line 147
    .line 148
    invoke-virtual {p0, v5}, Lcom/facebook/react/bridge/ReactContext;->getNativeModule(Ljava/lang/Class;)Lcom/facebook/react/bridge/NativeModule;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    check-cast p0, Lcom/wearconnectivity/WearConnectivityModule;

    .line 153
    .line 154
    sput-object p0, Lmz7;->i:Lcom/wearconnectivity/WearConnectivityModule;

    .line 155
    .line 156
    goto :goto_5

    .line 157
    :cond_b
    const-string p0, "context"

    .line 158
    .line 159
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    throw v4

    .line 163
    :cond_c
    :goto_5
    sget-object p0, Lmz7;->i:Lcom/wearconnectivity/WearConnectivityModule;

    .line 164
    .line 165
    if-nez p0, :cond_d

    .line 166
    .line 167
    goto :goto_9

    .line 168
    :cond_d
    sget-object p0, Lmz7;->f:Ljava/lang/Object;

    .line 169
    .line 170
    monitor-enter p0

    .line 171
    :try_start_1
    sget-object v5, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 172
    .line 173
    invoke-interface {v5, p1}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 174
    .line 175
    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 177
    .line 178
    .line 179
    move-result-wide v5

    .line 180
    sget-object p1, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 181
    .line 182
    invoke-interface {p1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 183
    .line 184
    .line 185
    move-result p1

    .line 186
    sget-wide v7, Lmz7;->h:J

    .line 187
    .line 188
    sub-long v7, v5, v7

    .line 189
    .line 190
    cmp-long v7, v7, v2

    .line 191
    .line 192
    if-gtz v7, :cond_11

    .line 193
    .line 194
    if-le p1, v1, :cond_e

    .line 195
    .line 196
    goto :goto_6

    .line 197
    :cond_e
    sget-object p1, Lmz7;->a:Llz7;

    .line 198
    .line 199
    sget-boolean p1, Lmz7;->D:Z

    .line 200
    .line 201
    if-eqz p1, :cond_f

    .line 202
    .line 203
    goto :goto_7

    .line 204
    :cond_f
    sget-object p1, Lmz7;->u:Landroid/os/Handler;

    .line 205
    .line 206
    if-nez p1, :cond_10

    .line 207
    .line 208
    goto :goto_7

    .line 209
    :cond_10
    sput-boolean v0, Lmz7;->D:Z

    .line 210
    .line 211
    sget-object v0, Lmz7;->E:Lba;

    .line 212
    .line 213
    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 214
    .line 215
    .line 216
    goto :goto_7

    .line 217
    :catchall_1
    move-exception p1

    .line 218
    goto :goto_8

    .line 219
    :cond_11
    :goto_6
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 220
    .line 221
    .line 222
    move-result-object v4

    .line 223
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 224
    .line 225
    .line 226
    const-string p1, "data"

    .line 227
    .line 228
    sget-object v0, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 229
    .line 230
    invoke-interface {v4, p1, v0}, Lcom/facebook/react/bridge/WritableMap;->putArray(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    .line 231
    .line 232
    .line 233
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 234
    .line 235
    .line 236
    move-result-object p1

    .line 237
    sput-object p1, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 238
    .line 239
    sput-wide v5, Lmz7;->h:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 240
    .line 241
    :goto_7
    monitor-exit p0

    .line 242
    if-eqz v4, :cond_12

    .line 243
    .line 244
    sget-object p0, Lmz7;->i:Lcom/wearconnectivity/WearConnectivityModule;

    .line 245
    .line 246
    if-eqz p0, :cond_12

    .line 247
    .line 248
    new-instance p1, Lhz7;

    .line 249
    .line 250
    const/4 v0, 0x0

    .line 251
    invoke-direct {p1, v0}, Lhz7;-><init>(I)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {p0, v4, p1}, Lcom/wearconnectivity/WearConnectivityModule;->sendMessage(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V

    .line 255
    .line 256
    .line 257
    return-void

    .line 258
    :goto_8
    monitor-exit p0

    .line 259
    throw p1

    .line 260
    :cond_12
    :goto_9
    return-void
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
.end method

.method public static i(Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 6

    .line 1
    invoke-interface {p0}, Lcom/facebook/react/bridge/ReadableArray;->toArrayList()Ljava/util/ArrayList;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    sput-object p0, Lmz7;->x:Ljava/util/ArrayList;

    .line 9
    .line 10
    sget-object p0, Lmz7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 13
    .line 14
    .line 15
    sget-object p0, Lmz7;->z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 18
    .line 19
    .line 20
    sget-object p0, Lmz7;->x:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Ljava/util/HashMap;

    .line 40
    .line 41
    const-string v1, "name"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    check-cast v1, Ljava/lang/String;

    .line 51
    .line 52
    const-string v2, "sampleFrequencyMs"

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    instance-of v2, v0, Ljava/lang/Double;

    .line 59
    .line 60
    if-eqz v2, :cond_0

    .line 61
    .line 62
    check-cast v0, Ljava/lang/Double;

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_0
    const/4 v0, 0x0

    .line 66
    :goto_1
    if-eqz v0, :cond_1

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 69
    .line 70
    .line 71
    move-result-wide v2

    .line 72
    goto :goto_2

    .line 73
    :cond_1
    const-wide/16 v2, 0x0

    .line 74
    .line 75
    :goto_2
    sget-object v0, Lmz7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 76
    .line 77
    double-to-long v2, v2

    .line 78
    const-wide/16 v4, 0x5

    .line 79
    .line 80
    sub-long/2addr v2, v4

    .line 81
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_2
    sget-object p0, Lmz7;->f:Ljava/lang/Object;

    .line 90
    .line 91
    monitor-enter p0

    .line 92
    :try_start_0
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    sput-object v0, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    .line 98
    monitor-exit p0

    .line 99
    return-void

    .line 100
    :catchall_0
    move-exception v0

    .line 101
    monitor-exit p0

    .line 102
    throw v0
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
.end method

.method public static j(JLjava/lang/String;)Z
    .locals 7

    .line 1
    sget-object v0, Lmz7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Long;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-wide/16 v0, 0x64

    .line 17
    .line 18
    :goto_0
    const-wide/16 v2, 0x0

    .line 19
    .line 20
    cmp-long v4, v0, v2

    .line 21
    .line 22
    if-ltz v4, :cond_3

    .line 23
    .line 24
    const-wide/32 v4, 0xf4240

    .line 25
    .line 26
    .line 27
    mul-long/2addr v0, v4

    .line 28
    sget-object v4, Lmz7;->z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    invoke-virtual {v4, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    check-cast v5, Ljava/lang/Long;

    .line 35
    .line 36
    if-eqz v5, :cond_1

    .line 37
    .line 38
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 39
    .line 40
    .line 41
    move-result-wide v5

    .line 42
    goto :goto_1

    .line 43
    :cond_1
    move-wide v5, v2

    .line 44
    :goto_1
    cmp-long v2, v5, v2

    .line 45
    .line 46
    if-eqz v2, :cond_2

    .line 47
    .line 48
    cmp-long v2, p0, v5

    .line 49
    .line 50
    if-ltz v2, :cond_2

    .line 51
    .line 52
    sub-long v2, p0, v5

    .line 53
    .line 54
    cmp-long v0, v2, v0

    .line 55
    .line 56
    if-gez v0, :cond_2

    .line 57
    .line 58
    const/4 p0, 0x1

    .line 59
    return p0

    .line 60
    :cond_2
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {v4, p2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    :cond_3
    const/4 p0, 0x0

    .line 68
    return p0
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
.end method

.method public static k()V
    .locals 6

    .line 1
    sget-object v0, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 11
    .line 12
    .line 13
    move-result-wide v2

    .line 14
    sub-long v0, v2, v0

    .line 15
    .line 16
    const-wide/32 v4, 0xf4240

    .line 17
    .line 18
    .line 19
    mul-long/2addr v0, v4

    .line 20
    sput-wide v0, Lmz7;->d:J

    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    sput-object v0, Lmz7;->e:Ljava/lang/Double;

    .line 24
    .line 25
    sget-object v1, Lmz7;->z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 28
    .line 29
    .line 30
    sput-wide v2, Lmz7;->h:J

    .line 31
    .line 32
    sget-object v1, Lmz7;->f:Ljava/lang/Object;

    .line 33
    .line 34
    monitor-enter v1

    .line 35
    :try_start_0
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    sput-object v2, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 40
    .line 41
    const/4 v2, 0x0

    .line 42
    sput-boolean v2, Lmz7;->D:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    .line 44
    monitor-exit v1

    .line 45
    const/4 v1, 0x1

    .line 46
    sput-boolean v1, Lmz7;->b:Z

    .line 47
    .line 48
    sget-object v1, Lmz7;->x:Ljava/util/ArrayList;

    .line 49
    .line 50
    if-nez v1, :cond_1

    .line 51
    .line 52
    :goto_0
    return-void

    .line 53
    :cond_1
    sput-object v0, Lmz7;->q:Ljava/lang/Float;

    .line 54
    .line 55
    invoke-static {v1}, Llz7;->e(Ljava/util/List;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :catchall_0
    move-exception v0

    .line 60
    monitor-exit v1

    .line 61
    throw v0
    .line 62
.end method


# virtual methods
.method public final b()Landroid/os/Handler;
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Lmz7;->u:Landroid/os/Handler;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    sget-object v0, Lmz7;->t:Landroid/os/HandlerThread;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x1

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    new-instance v0, Landroid/os/HandlerThread;

    .line 21
    .line 22
    const-string v1, "SensorPipelineThread"

    .line 23
    .line 24
    const/4 v2, -0x1

    .line 25
    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 29
    .line 30
    .line 31
    sput-object v0, Lmz7;->t:Landroid/os/HandlerThread;

    .line 32
    .line 33
    new-instance v1, Landroid/os/Handler;

    .line 34
    .line 35
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 40
    .line 41
    .line 42
    sput-object v1, Lmz7;->u:Landroid/os/Handler;

    .line 43
    .line 44
    :goto_0
    sget-object v0, Lmz7;->u:Landroid/os/Handler;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    .line 48
    .line 49
    monitor-exit p0

    .line 50
    return-object v0

    .line 51
    :goto_1
    monitor-exit p0

    .line 52
    throw v0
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

.method public final l()V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lmz7;->b:Z

    .line 3
    .line 4
    sget-object v1, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    if-eqz v1, :cond_6

    .line 8
    .line 9
    :try_start_0
    sget-object v1, Lmz7;->l:Ljz7;

    .line 10
    .line 11
    if-eqz v1, :cond_2

    .line 12
    .line 13
    sget-object v1, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    invoke-static {v1}, Lpx4;->a(Landroid/content/Context;)Ldda;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    sget-object v3, Lmz7;->l:Ljz7;

    .line 22
    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    invoke-virtual {v1, v3}, Ldda;->g(Liv4;)Liob;

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catch_0
    move-exception v1

    .line 30
    goto :goto_2

    .line 31
    :cond_0
    const-string v1, "locationCallback"

    .line 32
    .line 33
    invoke-static {v1}, Lg64;->r(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw v2

    .line 37
    :cond_1
    const-string v1, "context"

    .line 38
    .line 39
    invoke-static {v1}, Lg64;->r(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw v2

    .line 43
    :cond_2
    :goto_0
    sget-object v1, Lmz7;->n:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 44
    .line 45
    if-eqz v1, :cond_5

    .line 46
    .line 47
    const-string v3, "location"

    .line 48
    .line 49
    invoke-virtual {v1, v3}, Lcom/facebook/react/bridge/ReactContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    instance-of v3, v1, Landroid/location/LocationManager;

    .line 54
    .line 55
    if-eqz v3, :cond_3

    .line 56
    .line 57
    check-cast v1, Landroid/location/LocationManager;

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_3
    move-object v1, v2

    .line 61
    :goto_1
    if-eqz v1, :cond_6

    .line 62
    .line 63
    sget-object v3, Lmz7;->j:Liz7;

    .line 64
    .line 65
    if-eqz v3, :cond_4

    .line 66
    .line 67
    invoke-virtual {v1, v3}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 68
    .line 69
    .line 70
    :cond_4
    sget-object v3, Lmz7;->k:Liz7;

    .line 71
    .line 72
    if-eqz v3, :cond_6

    .line 73
    .line 74
    invoke-virtual {v1, v3}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 75
    .line 76
    .line 77
    goto :goto_3

    .line 78
    :cond_5
    const-string v1, "context"

    .line 79
    .line 80
    invoke-static {v1}, Lg64;->r(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :goto_2
    const-string v3, "Sensors"

    .line 85
    .line 86
    const-string v4, "Error stopping location updates"

    .line 87
    .line 88
    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    .line 90
    .line 91
    :cond_6
    :goto_3
    sget-object v1, Lmz7;->o:Landroid/hardware/SensorManager;

    .line 92
    .line 93
    if-eqz v1, :cond_9

    .line 94
    .line 95
    sget-object v1, Lmz7;->m:Lkz7;

    .line 96
    .line 97
    if-eqz v1, :cond_9

    .line 98
    .line 99
    :try_start_1
    sget-object v1, Lmz7;->o:Landroid/hardware/SensorManager;

    .line 100
    .line 101
    if-eqz v1, :cond_8

    .line 102
    .line 103
    sget-object v3, Lmz7;->m:Lkz7;

    .line 104
    .line 105
    if-eqz v3, :cond_7

    .line 106
    .line 107
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 108
    .line 109
    .line 110
    goto :goto_5

    .line 111
    :catch_1
    move-exception v1

    .line 112
    goto :goto_4

    .line 113
    :cond_7
    const-string v1, "sensorCallback"

    .line 114
    .line 115
    invoke-static {v1}, Lg64;->r(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    throw v2

    .line 119
    :cond_8
    const-string v1, "sensorManager"

    .line 120
    .line 121
    invoke-static {v1}, Lg64;->r(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 125
    :goto_4
    const-string v3, "Sensors"

    .line 126
    .line 127
    const-string v4, "Error unregistering sensor listener"

    .line 128
    .line 129
    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 130
    .line 131
    .line 132
    :cond_9
    :goto_5
    sget-object v1, Lmz7;->f:Ljava/lang/Object;

    .line 133
    .line 134
    monitor-enter v1

    .line 135
    :try_start_2
    sget-object v3, Lmz7;->p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

    .line 136
    .line 137
    if-eqz v3, :cond_c

    .line 138
    .line 139
    sget-object v3, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 140
    .line 141
    invoke-interface {v3}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 142
    .line 143
    .line 144
    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 145
    if-lez v3, :cond_c

    .line 146
    .line 147
    :try_start_3
    sget v3, Lmz7;->c:I

    .line 148
    .line 149
    if-nez v3, :cond_b

    .line 150
    .line 151
    sget-object v3, Lmz7;->p:Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;

    .line 152
    .line 153
    if-eqz v3, :cond_a

    .line 154
    .line 155
    const-string v4, "data"

    .line 156
    .line 157
    sget-object v5, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 158
    .line 159
    invoke-interface {v3, v4, v5}, Lcom/facebook/react/modules/core/DeviceEventManagerModule$RCTDeviceEventEmitter;->emit(Ljava/lang/String;Ljava/lang/Object;)V

    .line 160
    .line 161
    .line 162
    goto :goto_6

    .line 163
    :catchall_0
    move-exception p0

    .line 164
    goto :goto_9

    .line 165
    :cond_a
    const-string v3, "emitter"

    .line 166
    .line 167
    invoke-static {v3}, Lg64;->r(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    throw v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 171
    :catch_2
    :cond_b
    :goto_6
    :try_start_4
    sget-object v3, Lmz7;->a:Llz7;

    .line 172
    .line 173
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    sput-object v3, Lmz7;->g:Lcom/facebook/react/bridge/WritableArray;

    .line 178
    .line 179
    :cond_c
    sget-object v3, Lmz7;->u:Landroid/os/Handler;

    .line 180
    .line 181
    if-eqz v3, :cond_d

    .line 182
    .line 183
    sget-object v4, Lmz7;->E:Lba;

    .line 184
    .line 185
    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 186
    .line 187
    .line 188
    :cond_d
    sput-boolean v0, Lmz7;->D:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 189
    .line 190
    monitor-exit v1

    .line 191
    monitor-enter p0

    .line 192
    :try_start_5
    sget-object v0, Lmz7;->t:Landroid/os/HandlerThread;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 193
    .line 194
    if-eqz v0, :cond_e

    .line 195
    .line 196
    :try_start_6
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 197
    .line 198
    .line 199
    goto :goto_7

    .line 200
    :catchall_1
    move-exception v0

    .line 201
    goto :goto_8

    .line 202
    :catch_3
    :cond_e
    :goto_7
    :try_start_7
    sput-object v2, Lmz7;->t:Landroid/os/HandlerThread;

    .line 203
    .line 204
    sput-object v2, Lmz7;->u:Landroid/os/Handler;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 205
    .line 206
    monitor-exit p0

    .line 207
    return-void

    .line 208
    :goto_8
    monitor-exit p0

    .line 209
    throw v0

    .line 210
    :goto_9
    monitor-exit v1

    .line 211
    throw p0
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
.end method
