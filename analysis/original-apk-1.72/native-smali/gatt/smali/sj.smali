.class public final synthetic Lsj;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lsj;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lsj;->c:Ljava/lang/Object;

    .line 4
    .line 5
    iput p2, p0, Lsj;->b:I

    .line 6
    .line 7
    iput-object p3, p0, Lsj;->d:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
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

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 13
    iput p4, p0, Lsj;->a:I

    iput-object p1, p0, Lsj;->c:Ljava/lang/Object;

    iput-object p2, p0, Lsj;->d:Ljava/lang/Object;

    iput p3, p0, Lsj;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 33

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lsj;->a:I

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x1

    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Lcom/oney/WebRTCModule/WebRTCModule;

    .line 13
    .line 14
    iget v2, v0, Lsj;->b:I

    .line 15
    .line 16
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lcom/facebook/react/bridge/ReadableMap;

    .line 19
    .line 20
    invoke-static {v1, v2, v0}, Lcom/oney/WebRTCModule/WebRTCModule;->w(Lcom/oney/WebRTCModule/WebRTCModule;ILcom/facebook/react/bridge/ReadableMap;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_0
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Lcom/oney/WebRTCModule/WebRTCModule;

    .line 27
    .line 28
    iget v2, v0, Lsj;->b:I

    .line 29
    .line 30
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Lcom/facebook/react/bridge/Promise;

    .line 33
    .line 34
    invoke-static {v1, v2, v0}, Lcom/oney/WebRTCModule/WebRTCModule;->b(Lcom/oney/WebRTCModule/WebRTCModule;ILcom/facebook/react/bridge/Promise;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_1
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v1, Lcom/mrousavy/camera/frameprocessors/VisionCameraProxy;

    .line 41
    .line 42
    iget v2, v0, Lsj;->b:I

    .line 43
    .line 44
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v0, Lcom/mrousavy/camera/frameprocessors/FrameProcessor;

    .line 47
    .line 48
    invoke-virtual {v1, v2}, Lcom/mrousavy/camera/frameprocessors/VisionCameraProxy;->a(I)Lms0;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-virtual {v1, v0}, Lms0;->setFrameProcessor$react_native_vision_camera_release(Lcom/mrousavy/camera/frameprocessors/FrameProcessor;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_2
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v1, Lmr7;

    .line 59
    .line 60
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast v2, Lik0;

    .line 63
    .line 64
    iget v0, v0, Lsj;->b:I

    .line 65
    .line 66
    invoke-virtual {v1, v0, v2}, Lmr7;->c(ILik0;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :pswitch_3
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v1, Lcom/facebook/react/modules/toast/ToastModule;

    .line 73
    .line 74
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v2, Ljava/lang/String;

    .line 77
    .line 78
    iget v0, v0, Lsj;->b:I

    .line 79
    .line 80
    invoke-static {v1, v2, v0}, Lcom/facebook/react/modules/toast/ToastModule;->a(Lcom/facebook/react/modules/toast/ToastModule;Ljava/lang/String;I)V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :pswitch_4
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v1, Lit/innove/h;

    .line 87
    .line 88
    iget-object v3, v0, Lsj;->d:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast v3, Landroid/bluetooth/BluetoothGatt;

    .line 91
    .line 92
    iget v0, v0, Lsj;->b:I

    .line 93
    .line 94
    iget-object v4, v1, Lit/innove/h;->j:Ljava/util/LinkedList;

    .line 95
    .line 96
    if-nez v3, :cond_0

    .line 97
    .line 98
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 103
    .line 104
    .line 105
    move-result v2

    .line 106
    if-eqz v2, :cond_23

    .line 107
    .line 108
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v2

    .line 112
    check-cast v2, Lcom/facebook/react/bridge/Callback;

    .line 113
    .line 114
    const-string v3, "Error during service retrieval: gatt is null"

    .line 115
    .line 116
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v3

    .line 120
    invoke-interface {v2, v3}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_0
    if-nez v0, :cond_21

    .line 125
    .line 126
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_23

    .line 135
    .line 136
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    check-cast v4, Lcom/facebook/react/bridge/Callback;

    .line 141
    .line 142
    const-string v5, "value"

    .line 143
    .line 144
    const-string v6, "ReadEncrypted"

    .line 145
    .line 146
    const-string v7, "WriteEncrypted"

    .line 147
    .line 148
    const-string v8, "ReadEncryptedMITM"

    .line 149
    .line 150
    const-string v9, "WriteEncryptedMITM"

    .line 151
    .line 152
    const-string v10, "WriteSigned"

    .line 153
    .line 154
    const-string v11, "WriteSignedMITM"

    .line 155
    .line 156
    const-string v12, "permissions"

    .line 157
    .line 158
    const-string v13, "uuid"

    .line 159
    .line 160
    const-string v14, "Read"

    .line 161
    .line 162
    const-string v15, "Write"

    .line 163
    .line 164
    invoke-virtual {v1}, Lit/innove/h;->a()Lcom/facebook/react/bridge/WritableMap;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    move-object/from16 p0, v0

    .line 169
    .line 170
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    move-object/from16 v16, v3

    .line 175
    .line 176
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    move-object/from16 v17, v4

    .line 181
    .line 182
    iget-boolean v4, v1, Lit/innove/h;->e:Z

    .line 183
    .line 184
    if-eqz v4, :cond_20

    .line 185
    .line 186
    invoke-virtual/range {v16 .. v16}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    .line 187
    .line 188
    .line 189
    move-result-object v4

    .line 190
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 191
    .line 192
    .line 193
    move-result-object v4

    .line 194
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 195
    .line 196
    .line 197
    move-result v18

    .line 198
    if-eqz v18, :cond_1f

    .line 199
    .line 200
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v18

    .line 204
    check-cast v18, Landroid/bluetooth/BluetoothGattService;

    .line 205
    .line 206
    move-object/from16 v19, v4

    .line 207
    .line 208
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 209
    .line 210
    .line 211
    move-result-object v4

    .line 212
    invoke-virtual/range {v18 .. v18}, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;

    .line 213
    .line 214
    .line 215
    move-result-object v20

    .line 216
    move-object/from16 v21, v1

    .line 217
    .line 218
    invoke-static/range {v20 .. v20}, Laua;->c(Ljava/util/UUID;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    invoke-interface {v4, v13, v1}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    invoke-virtual/range {v18 .. v18}, Landroid/bluetooth/BluetoothGattService;->getCharacteristics()Ljava/util/List;

    .line 226
    .line 227
    .line 228
    move-result-object v1

    .line 229
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 230
    .line 231
    .line 232
    move-result-object v1

    .line 233
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 234
    .line 235
    .line 236
    move-result v20

    .line 237
    if-eqz v20, :cond_1e

    .line 238
    .line 239
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    move-result-object v20

    .line 243
    check-cast v20, Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 244
    .line 245
    move-object/from16 v22, v1

    .line 246
    .line 247
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    move-object/from16 v23, v2

    .line 252
    .line 253
    const-string v2, "service"

    .line 254
    .line 255
    invoke-virtual/range {v18 .. v18}, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;

    .line 256
    .line 257
    .line 258
    move-result-object v24

    .line 259
    move-object/from16 v25, v0

    .line 260
    .line 261
    invoke-static/range {v24 .. v24}, Laua;->c(Ljava/util/UUID;)Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    invoke-interface {v1, v2, v0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    const-string v0, "characteristic"

    .line 269
    .line 270
    invoke-virtual/range {v20 .. v20}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    .line 271
    .line 272
    .line 273
    move-result-object v2

    .line 274
    invoke-static {v2}, Laua;->c(Ljava/util/UUID;)Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v2

    .line 278
    invoke-interface {v1, v0, v2}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    .line 280
    .line 281
    const-string v0, "properties"

    .line 282
    .line 283
    const-string v2, "ExtendedProperties"

    .line 284
    .line 285
    move-object/from16 v24, v4

    .line 286
    .line 287
    const-string v4, "AuthenticateSignedWrites"

    .line 288
    .line 289
    move-object/from16 v26, v3

    .line 290
    .line 291
    const-string v3, "Indicate"

    .line 292
    .line 293
    move-object/from16 v27, v5

    .line 294
    .line 295
    const-string v5, "Notify"

    .line 296
    .line 297
    move-object/from16 v28, v13

    .line 298
    .line 299
    const-string v13, "WriteWithoutResponse"

    .line 300
    .line 301
    move-object/from16 v29, v12

    .line 302
    .line 303
    const-string v12, "Broadcast"

    .line 304
    .line 305
    move-object/from16 v30, v11

    .line 306
    .line 307
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 308
    .line 309
    .line 310
    move-result-object v11

    .line 311
    move-object/from16 v31, v10

    .line 312
    .line 313
    invoke-virtual/range {v20 .. v20}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    .line 314
    .line 315
    .line 316
    move-result v10

    .line 317
    and-int/lit8 v32, v10, 0x1

    .line 318
    .line 319
    if-eqz v32, :cond_1

    .line 320
    .line 321
    invoke-interface {v11, v12, v12}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    :cond_1
    and-int/lit8 v12, v10, 0x2

    .line 325
    .line 326
    if-eqz v12, :cond_2

    .line 327
    .line 328
    invoke-interface {v11, v14, v14}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    :cond_2
    and-int/lit8 v12, v10, 0x4

    .line 332
    .line 333
    if-eqz v12, :cond_3

    .line 334
    .line 335
    invoke-interface {v11, v13, v13}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    .line 337
    .line 338
    :cond_3
    and-int/lit8 v12, v10, 0x8

    .line 339
    .line 340
    if-eqz v12, :cond_4

    .line 341
    .line 342
    invoke-interface {v11, v15, v15}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    :cond_4
    and-int/lit8 v12, v10, 0x10

    .line 346
    .line 347
    if-eqz v12, :cond_5

    .line 348
    .line 349
    invoke-interface {v11, v5, v5}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    :cond_5
    and-int/lit8 v5, v10, 0x20

    .line 353
    .line 354
    if-eqz v5, :cond_6

    .line 355
    .line 356
    invoke-interface {v11, v3, v3}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    :cond_6
    and-int/lit8 v3, v10, 0x40

    .line 360
    .line 361
    if-eqz v3, :cond_7

    .line 362
    .line 363
    invoke-interface {v11, v4, v4}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    :cond_7
    and-int/lit16 v3, v10, 0x80

    .line 367
    .line 368
    if-eqz v3, :cond_8

    .line 369
    .line 370
    invoke-interface {v11, v2, v2}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    .line 372
    .line 373
    :cond_8
    invoke-interface {v1, v0, v11}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 374
    .line 375
    .line 376
    invoke-virtual/range {v20 .. v20}, Landroid/bluetooth/BluetoothGattCharacteristic;->getPermissions()I

    .line 377
    .line 378
    .line 379
    move-result v0

    .line 380
    if-lez v0, :cond_11

    .line 381
    .line 382
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 383
    .line 384
    .line 385
    move-result-object v0

    .line 386
    invoke-virtual/range {v20 .. v20}, Landroid/bluetooth/BluetoothGattCharacteristic;->getPermissions()I

    .line 387
    .line 388
    .line 389
    move-result v2

    .line 390
    and-int/lit8 v3, v2, 0x1

    .line 391
    .line 392
    if-eqz v3, :cond_9

    .line 393
    .line 394
    invoke-interface {v0, v14, v14}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    .line 396
    .line 397
    :cond_9
    and-int/lit8 v3, v2, 0x10

    .line 398
    .line 399
    if-eqz v3, :cond_a

    .line 400
    .line 401
    invoke-interface {v0, v15, v15}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    .line 403
    .line 404
    :cond_a
    and-int/lit8 v3, v2, 0x2

    .line 405
    .line 406
    if-eqz v3, :cond_b

    .line 407
    .line 408
    invoke-interface {v0, v6, v6}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    :cond_b
    and-int/lit8 v3, v2, 0x20

    .line 412
    .line 413
    if-eqz v3, :cond_c

    .line 414
    .line 415
    invoke-interface {v0, v7, v7}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    .line 417
    .line 418
    :cond_c
    and-int/lit8 v3, v2, 0x4

    .line 419
    .line 420
    if-eqz v3, :cond_d

    .line 421
    .line 422
    invoke-interface {v0, v8, v8}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    .line 424
    .line 425
    :cond_d
    and-int/lit8 v3, v2, 0x40

    .line 426
    .line 427
    if-eqz v3, :cond_e

    .line 428
    .line 429
    invoke-interface {v0, v9, v9}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    .line 431
    .line 432
    :cond_e
    and-int/lit16 v3, v2, 0x80

    .line 433
    .line 434
    if-eqz v3, :cond_f

    .line 435
    .line 436
    move-object/from16 v3, v31

    .line 437
    .line 438
    invoke-interface {v0, v3, v3}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    goto :goto_4

    .line 442
    :cond_f
    move-object/from16 v3, v31

    .line 443
    .line 444
    :goto_4
    and-int/lit16 v2, v2, 0x100

    .line 445
    .line 446
    if-eqz v2, :cond_10

    .line 447
    .line 448
    move-object/from16 v2, v30

    .line 449
    .line 450
    invoke-interface {v0, v2, v2}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    .line 452
    .line 453
    :goto_5
    move-object/from16 v4, v29

    .line 454
    .line 455
    goto :goto_6

    .line 456
    :cond_10
    move-object/from16 v2, v30

    .line 457
    .line 458
    goto :goto_5

    .line 459
    :goto_6
    invoke-interface {v1, v4, v0}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 460
    .line 461
    .line 462
    goto :goto_7

    .line 463
    :cond_11
    move-object/from16 v4, v29

    .line 464
    .line 465
    move-object/from16 v2, v30

    .line 466
    .line 467
    move-object/from16 v3, v31

    .line 468
    .line 469
    :goto_7
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    .line 470
    .line 471
    .line 472
    move-result-object v0

    .line 473
    invoke-virtual/range {v20 .. v20}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptors()Ljava/util/List;

    .line 474
    .line 475
    .line 476
    move-result-object v5

    .line 477
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 478
    .line 479
    .line 480
    move-result-object v5

    .line 481
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 482
    .line 483
    .line 484
    move-result v10

    .line 485
    if-eqz v10, :cond_1c

    .line 486
    .line 487
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 488
    .line 489
    .line 490
    move-result-object v10

    .line 491
    check-cast v10, Landroid/bluetooth/BluetoothGattDescriptor;

    .line 492
    .line 493
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 494
    .line 495
    .line 496
    move-result-object v11

    .line 497
    invoke-virtual {v10}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    .line 498
    .line 499
    .line 500
    move-result-object v12

    .line 501
    invoke-static {v12}, Laua;->c(Ljava/util/UUID;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v12

    .line 505
    move-object/from16 v13, v28

    .line 506
    .line 507
    invoke-interface {v11, v13, v12}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    .line 509
    .line 510
    invoke-virtual {v10}, Landroid/bluetooth/BluetoothGattDescriptor;->getValue()[B

    .line 511
    .line 512
    .line 513
    move-result-object v12

    .line 514
    if-eqz v12, :cond_12

    .line 515
    .line 516
    invoke-virtual {v10}, Landroid/bluetooth/BluetoothGattDescriptor;->getValue()[B

    .line 517
    .line 518
    .line 519
    move-result-object v12

    .line 520
    move-object/from16 v20, v5

    .line 521
    .line 522
    const/4 v5, 0x2

    .line 523
    invoke-static {v12, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 524
    .line 525
    .line 526
    move-result-object v5

    .line 527
    move-object/from16 v12, v27

    .line 528
    .line 529
    invoke-interface {v11, v12, v5}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    .line 531
    .line 532
    goto :goto_9

    .line 533
    :cond_12
    move-object/from16 v20, v5

    .line 534
    .line 535
    move-object/from16 v12, v27

    .line 536
    .line 537
    const/4 v5, 0x0

    .line 538
    invoke-interface {v11, v12, v5}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    .line 540
    .line 541
    :goto_9
    invoke-virtual {v10}, Landroid/bluetooth/BluetoothGattDescriptor;->getPermissions()I

    .line 542
    .line 543
    .line 544
    move-result v5

    .line 545
    if-lez v5, :cond_1b

    .line 546
    .line 547
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 548
    .line 549
    .line 550
    move-result-object v5

    .line 551
    invoke-virtual {v10}, Landroid/bluetooth/BluetoothGattDescriptor;->getPermissions()I

    .line 552
    .line 553
    .line 554
    move-result v10

    .line 555
    and-int/lit8 v27, v10, 0x1

    .line 556
    .line 557
    if-eqz v27, :cond_13

    .line 558
    .line 559
    invoke-interface {v5, v14, v14}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    .line 561
    .line 562
    :cond_13
    and-int/lit8 v27, v10, 0x10

    .line 563
    .line 564
    if-eqz v27, :cond_14

    .line 565
    .line 566
    invoke-interface {v5, v15, v15}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 567
    .line 568
    .line 569
    :cond_14
    and-int/lit8 v27, v10, 0x2

    .line 570
    .line 571
    if-eqz v27, :cond_15

    .line 572
    .line 573
    invoke-interface {v5, v6, v6}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    .line 575
    .line 576
    :cond_15
    and-int/lit8 v27, v10, 0x20

    .line 577
    .line 578
    if-eqz v27, :cond_16

    .line 579
    .line 580
    invoke-interface {v5, v7, v7}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    .line 582
    .line 583
    :cond_16
    and-int/lit8 v27, v10, 0x4

    .line 584
    .line 585
    if-eqz v27, :cond_17

    .line 586
    .line 587
    invoke-interface {v5, v8, v8}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    .line 589
    .line 590
    :cond_17
    and-int/lit8 v27, v10, 0x40

    .line 591
    .line 592
    if-eqz v27, :cond_18

    .line 593
    .line 594
    invoke-interface {v5, v9, v9}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    .line 596
    .line 597
    :cond_18
    move-object/from16 v27, v6

    .line 598
    .line 599
    and-int/lit16 v6, v10, 0x80

    .line 600
    .line 601
    if-eqz v6, :cond_19

    .line 602
    .line 603
    invoke-interface {v5, v3, v3}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    .line 605
    .line 606
    :cond_19
    and-int/lit16 v6, v10, 0x100

    .line 607
    .line 608
    if-eqz v6, :cond_1a

    .line 609
    .line 610
    invoke-interface {v5, v2, v2}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    .line 612
    .line 613
    :cond_1a
    invoke-interface {v11, v4, v5}, Lcom/facebook/react/bridge/WritableMap;->putMap(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)V

    .line 614
    .line 615
    .line 616
    goto :goto_a

    .line 617
    :cond_1b
    move-object/from16 v27, v6

    .line 618
    .line 619
    :goto_a
    invoke-interface {v0, v11}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 620
    .line 621
    .line 622
    move-object/from16 v28, v13

    .line 623
    .line 624
    move-object/from16 v5, v20

    .line 625
    .line 626
    move-object/from16 v6, v27

    .line 627
    .line 628
    move-object/from16 v27, v12

    .line 629
    .line 630
    goto/16 :goto_8

    .line 631
    .line 632
    :cond_1c
    move-object/from16 v12, v27

    .line 633
    .line 634
    move-object/from16 v13, v28

    .line 635
    .line 636
    move-object/from16 v27, v6

    .line 637
    .line 638
    invoke-interface {v0}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    .line 639
    .line 640
    .line 641
    move-result v5

    .line 642
    if-lez v5, :cond_1d

    .line 643
    .line 644
    const-string v5, "descriptors"

    .line 645
    .line 646
    invoke-interface {v1, v5, v0}, Lcom/facebook/react/bridge/WritableMap;->putArray(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    .line 647
    .line 648
    .line 649
    :cond_1d
    move-object/from16 v0, v26

    .line 650
    .line 651
    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 652
    .line 653
    .line 654
    move-object v11, v2

    .line 655
    move-object v10, v3

    .line 656
    move-object v5, v12

    .line 657
    move-object/from16 v1, v22

    .line 658
    .line 659
    move-object/from16 v2, v23

    .line 660
    .line 661
    move-object/from16 v6, v27

    .line 662
    .line 663
    move-object v3, v0

    .line 664
    move-object v12, v4

    .line 665
    move-object/from16 v4, v24

    .line 666
    .line 667
    move-object/from16 v0, v25

    .line 668
    .line 669
    goto/16 :goto_3

    .line 670
    .line 671
    :cond_1e
    move-object v1, v5

    .line 672
    move-object v5, v4

    .line 673
    move-object v4, v12

    .line 674
    move-object v12, v1

    .line 675
    move-object v1, v0

    .line 676
    move-object/from16 v23, v2

    .line 677
    .line 678
    move-object v0, v3

    .line 679
    move-object/from16 v27, v6

    .line 680
    .line 681
    move-object v3, v10

    .line 682
    move-object v2, v11

    .line 683
    invoke-interface {v1, v5}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 684
    .line 685
    .line 686
    move-object v5, v12

    .line 687
    move-object/from16 v2, v23

    .line 688
    .line 689
    move-object v3, v0

    .line 690
    move-object v0, v1

    .line 691
    move-object v12, v4

    .line 692
    move-object/from16 v4, v19

    .line 693
    .line 694
    move-object/from16 v1, v21

    .line 695
    .line 696
    goto/16 :goto_2

    .line 697
    .line 698
    :cond_1f
    move-object/from16 v21, v1

    .line 699
    .line 700
    move-object/from16 v23, v2

    .line 701
    .line 702
    move-object v1, v0

    .line 703
    move-object v0, v3

    .line 704
    const-string v2, "services"

    .line 705
    .line 706
    move-object/from16 v3, v23

    .line 707
    .line 708
    invoke-interface {v3, v2, v1}, Lcom/facebook/react/bridge/WritableMap;->putArray(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    .line 709
    .line 710
    .line 711
    const-string v1, "characteristics"

    .line 712
    .line 713
    invoke-interface {v3, v1, v0}, Lcom/facebook/react/bridge/WritableMap;->putArray(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    .line 714
    .line 715
    .line 716
    :goto_b
    const/4 v5, 0x0

    .line 717
    goto :goto_c

    .line 718
    :cond_20
    move-object/from16 v21, v1

    .line 719
    .line 720
    move-object v3, v2

    .line 721
    goto :goto_b

    .line 722
    :goto_c
    filled-new-array {v5, v3}, [Ljava/lang/Object;

    .line 723
    .line 724
    .line 725
    move-result-object v0

    .line 726
    move-object/from16 v4, v17

    .line 727
    .line 728
    invoke-interface {v4, v0}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 729
    .line 730
    .line 731
    move-object/from16 v0, p0

    .line 732
    .line 733
    move-object/from16 v3, v16

    .line 734
    .line 735
    move-object/from16 v1, v21

    .line 736
    .line 737
    goto/16 :goto_1

    .line 738
    .line 739
    :cond_21
    move-object/from16 v21, v1

    .line 740
    .line 741
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 742
    .line 743
    .line 744
    move-result-object v0

    .line 745
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 746
    .line 747
    .line 748
    move-result v1

    .line 749
    if-eqz v1, :cond_22

    .line 750
    .line 751
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 752
    .line 753
    .line 754
    move-result-object v1

    .line 755
    check-cast v1, Lcom/facebook/react/bridge/Callback;

    .line 756
    .line 757
    const-string v2, "Error during service retrieval."

    .line 758
    .line 759
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 760
    .line 761
    .line 762
    move-result-object v2

    .line 763
    invoke-interface {v1, v2}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 764
    .line 765
    .line 766
    goto :goto_d

    .line 767
    :cond_22
    move-object/from16 v1, v21

    .line 768
    .line 769
    :cond_23
    iget-object v0, v1, Lit/innove/h;->j:Ljava/util/LinkedList;

    .line 770
    .line 771
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 772
    .line 773
    .line 774
    invoke-virtual {v1}, Lit/innove/h;->d()V

    .line 775
    .line 776
    .line 777
    return-void

    .line 778
    :pswitch_5
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 779
    .line 780
    check-cast v1, Lit/innove/h;

    .line 781
    .line 782
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 783
    .line 784
    check-cast v2, Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 785
    .line 786
    iget v0, v0, Lsj;->b:I

    .line 787
    .line 788
    iget-object v4, v1, Lit/innove/h;->o:Ljava/util/LinkedList;

    .line 789
    .line 790
    iget-object v5, v1, Lit/innove/h;->u:Ljava/util/ArrayList;

    .line 791
    .line 792
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 793
    .line 794
    .line 795
    move-result v6

    .line 796
    if-lez v6, :cond_24

    .line 797
    .line 798
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 799
    .line 800
    .line 801
    move-result-object v0

    .line 802
    check-cast v0, [B

    .line 803
    .line 804
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 805
    .line 806
    .line 807
    const/4 v5, 0x0

    .line 808
    invoke-virtual {v1, v2, v0, v5}, Lit/innove/h;->e(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/facebook/react/bridge/Callback;)Z

    .line 809
    .line 810
    .line 811
    goto :goto_11

    .line 812
    :cond_24
    if-eqz v0, :cond_28

    .line 813
    .line 814
    const/16 v3, 0x89

    .line 815
    .line 816
    if-eq v0, v3, :cond_27

    .line 817
    .line 818
    const/4 v3, 0x5

    .line 819
    if-ne v0, v3, :cond_25

    .line 820
    .line 821
    goto :goto_f

    .line 822
    :cond_25
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 823
    .line 824
    .line 825
    move-result-object v3

    .line 826
    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 827
    .line 828
    .line 829
    move-result v5

    .line 830
    if-eqz v5, :cond_26

    .line 831
    .line 832
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 833
    .line 834
    .line 835
    move-result-object v5

    .line 836
    check-cast v5, Lcom/facebook/react/bridge/Callback;

    .line 837
    .line 838
    new-instance v6, Ljava/lang/StringBuilder;

    .line 839
    .line 840
    const-string v7, "Error writing "

    .line 841
    .line 842
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 843
    .line 844
    .line 845
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    .line 846
    .line 847
    .line 848
    move-result-object v7

    .line 849
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 850
    .line 851
    .line 852
    const-string v7, " status="

    .line 853
    .line 854
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 855
    .line 856
    .line 857
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 858
    .line 859
    .line 860
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 861
    .line 862
    .line 863
    move-result-object v6

    .line 864
    const/4 v7, 0x0

    .line 865
    filled-new-array {v6, v7}, [Ljava/lang/Object;

    .line 866
    .line 867
    .line 868
    move-result-object v6

    .line 869
    invoke-interface {v5, v6}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 870
    .line 871
    .line 872
    goto :goto_e

    .line 873
    :cond_26
    invoke-virtual {v4}, Ljava/util/LinkedList;->clear()V

    .line 874
    .line 875
    .line 876
    goto :goto_11

    .line 877
    :cond_27
    :goto_f
    const-string v0, "RNBleManager"

    .line 878
    .line 879
    const-string v1, "Write needs bonding"

    .line 880
    .line 881
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    .line 883
    .line 884
    goto :goto_12

    .line 885
    :cond_28
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 886
    .line 887
    .line 888
    move-result v0

    .line 889
    if-nez v0, :cond_2a

    .line 890
    .line 891
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 892
    .line 893
    .line 894
    move-result-object v0

    .line 895
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 896
    .line 897
    .line 898
    move-result v2

    .line 899
    if-eqz v2, :cond_29

    .line 900
    .line 901
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 902
    .line 903
    .line 904
    move-result-object v2

    .line 905
    check-cast v2, Lcom/facebook/react/bridge/Callback;

    .line 906
    .line 907
    new-array v5, v3, [Ljava/lang/Object;

    .line 908
    .line 909
    invoke-interface {v2, v5}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 910
    .line 911
    .line 912
    goto :goto_10

    .line 913
    :cond_29
    invoke-virtual {v4}, Ljava/util/LinkedList;->clear()V

    .line 914
    .line 915
    .line 916
    :cond_2a
    :goto_11
    invoke-virtual {v1}, Lit/innove/h;->d()V

    .line 917
    .line 918
    .line 919
    :goto_12
    return-void

    .line 920
    :pswitch_6
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 921
    .line 922
    check-cast v1, Lsd5;

    .line 923
    .line 924
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 925
    .line 926
    check-cast v2, Landroid/util/Pair;

    .line 927
    .line 928
    iget v0, v0, Lsj;->b:I

    .line 929
    .line 930
    iget-object v1, v1, Lsd5;->b:Lvd5;

    .line 931
    .line 932
    iget-object v1, v1, Lvd5;->i:Ljava/lang/Object;

    .line 933
    .line 934
    check-cast v1, Ler1;

    .line 935
    .line 936
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 937
    .line 938
    check-cast v3, Ljava/lang/Integer;

    .line 939
    .line 940
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 941
    .line 942
    .line 943
    move-result v3

    .line 944
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 945
    .line 946
    check-cast v2, Lfd5;

    .line 947
    .line 948
    invoke-virtual {v1, v3, v2, v0}, Ler1;->n(ILfd5;I)V

    .line 949
    .line 950
    .line 951
    return-void

    .line 952
    :pswitch_7
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 953
    .line 954
    check-cast v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 955
    .line 956
    iget v2, v0, Lsj;->b:I

    .line 957
    .line 958
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 959
    .line 960
    check-cast v0, Lps4;

    .line 961
    .line 962
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 963
    .line 964
    .line 965
    move-result-object v1

    .line 966
    :cond_2b
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 967
    .line 968
    .line 969
    move-result v3

    .line 970
    if-eqz v3, :cond_2d

    .line 971
    .line 972
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 973
    .line 974
    .line 975
    move-result-object v3

    .line 976
    check-cast v3, Lrs4;

    .line 977
    .line 978
    iget-boolean v5, v3, Lrs4;->d:Z

    .line 979
    .line 980
    if-nez v5, :cond_2b

    .line 981
    .line 982
    const/4 v5, -0x1

    .line 983
    if-eq v2, v5, :cond_2c

    .line 984
    .line 985
    iget-object v5, v3, Lrs4;->b:Lk70;

    .line 986
    .line 987
    invoke-virtual {v5, v2}, Lk70;->b(I)V

    .line 988
    .line 989
    .line 990
    :cond_2c
    iput-boolean v4, v3, Lrs4;->c:Z

    .line 991
    .line 992
    iget-object v3, v3, Lrs4;->a:Ljava/lang/Object;

    .line 993
    .line 994
    invoke-interface {v0, v3}, Lps4;->invoke(Ljava/lang/Object;)V

    .line 995
    .line 996
    .line 997
    goto :goto_13

    .line 998
    :cond_2d
    return-void

    .line 999
    :pswitch_8
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1000
    .line 1001
    check-cast v1, Lrb;

    .line 1002
    .line 1003
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 1004
    .line 1005
    check-cast v2, Lik0;

    .line 1006
    .line 1007
    iget v0, v0, Lsj;->b:I

    .line 1008
    .line 1009
    iget-object v5, v1, Lrb;->c:Ljava/lang/Object;

    .line 1010
    .line 1011
    check-cast v5, Ltl0;

    .line 1012
    .line 1013
    iget-boolean v6, v1, Lrb;->b:Z

    .line 1014
    .line 1015
    if-nez v6, :cond_2e

    .line 1016
    .line 1017
    iget-object v0, v1, Lrb;->a:Ljava/lang/Object;

    .line 1018
    .line 1019
    check-cast v0, Lad3;

    .line 1020
    .line 1021
    iget-object v6, v0, Lad3;->c:Ljava/lang/Object;

    .line 1022
    .line 1023
    monitor-enter v6

    .line 1024
    :try_start_0
    iput v3, v0, Lad3;->b:I

    .line 1025
    .line 1026
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1027
    new-instance v0, Ltp0;

    .line 1028
    .line 1029
    const-string v1, "Camera is not active."

    .line 1030
    .line 1031
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 1032
    .line 1033
    .line 1034
    invoke-virtual {v2, v0}, Lik0;->c(Ljava/lang/Throwable;)Z

    .line 1035
    .line 1036
    .line 1037
    goto :goto_15

    .line 1038
    :catchall_0
    move-exception v0

    .line 1039
    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1040
    throw v0

    .line 1041
    :cond_2e
    invoke-virtual {v1}, Lrb;->a()V

    .line 1042
    .line 1043
    .line 1044
    iget-object v6, v1, Lrb;->e:Ljava/lang/Object;

    .line 1045
    .line 1046
    check-cast v6, Lik0;

    .line 1047
    .line 1048
    if-nez v6, :cond_2f

    .line 1049
    .line 1050
    move v6, v4

    .line 1051
    goto :goto_14

    .line 1052
    :cond_2f
    move v6, v3

    .line 1053
    :goto_14
    const-string v7, "mRunningCompleter should be null when starting set a new exposure compensation value"

    .line 1054
    .line 1055
    invoke-static {v7, v6}, Lbib;->g(Ljava/lang/String;Z)V

    .line 1056
    .line 1057
    .line 1058
    iget-object v6, v1, Lrb;->f:Ljava/lang/Object;

    .line 1059
    .line 1060
    check-cast v6, Ldr2;

    .line 1061
    .line 1062
    if-nez v6, :cond_30

    .line 1063
    .line 1064
    move v3, v4

    .line 1065
    :cond_30
    const-string v4, "mRunningCaptureResultListener should be null when starting set a new exposure compensation value"

    .line 1066
    .line 1067
    invoke-static {v4, v3}, Lbib;->g(Ljava/lang/String;Z)V

    .line 1068
    .line 1069
    .line 1070
    new-instance v3, Ldr2;

    .line 1071
    .line 1072
    invoke-direct {v3, v0, v2}, Ldr2;-><init>(ILik0;)V

    .line 1073
    .line 1074
    .line 1075
    iput-object v3, v1, Lrb;->f:Ljava/lang/Object;

    .line 1076
    .line 1077
    iput-object v2, v1, Lrb;->e:Ljava/lang/Object;

    .line 1078
    .line 1079
    invoke-virtual {v5, v3}, Ltl0;->p(Lsl0;)V

    .line 1080
    .line 1081
    .line 1082
    invoke-virtual {v5}, Ltl0;->C()J

    .line 1083
    .line 1084
    .line 1085
    :goto_15
    return-void

    .line 1086
    :pswitch_9
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1087
    .line 1088
    check-cast v1, Lia2;

    .line 1089
    .line 1090
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 1091
    .line 1092
    check-cast v2, Lja2;

    .line 1093
    .line 1094
    iget v0, v0, Lsj;->b:I

    .line 1095
    .line 1096
    iget v3, v1, Lia2;->a:I

    .line 1097
    .line 1098
    iget-object v1, v1, Lia2;->b:Lfd5;

    .line 1099
    .line 1100
    invoke-interface {v2, v3, v1, v0}, Lja2;->n(ILfd5;I)V

    .line 1101
    .line 1102
    .line 1103
    return-void

    .line 1104
    :pswitch_a
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1105
    .line 1106
    check-cast v1, Lun0;

    .line 1107
    .line 1108
    iget v2, v0, Lsj;->b:I

    .line 1109
    .line 1110
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 1111
    .line 1112
    iget-object v1, v1, Lun0;->c:Ljava/lang/Object;

    .line 1113
    .line 1114
    check-cast v1, Lik6;

    .line 1115
    .line 1116
    invoke-interface {v1, v2, v0}, Lik6;->h(ILjava/lang/Object;)V

    .line 1117
    .line 1118
    .line 1119
    return-void

    .line 1120
    :pswitch_b
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1121
    .line 1122
    check-cast v1, Lcm0;

    .line 1123
    .line 1124
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 1125
    .line 1126
    check-cast v2, Landroid/hardware/camera2/CameraDevice;

    .line 1127
    .line 1128
    iget v0, v0, Lsj;->b:I

    .line 1129
    .line 1130
    iget-object v1, v1, Lcm0;->b:Ljava/lang/Object;

    .line 1131
    .line 1132
    check-cast v1, Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 1133
    .line 1134
    invoke-virtual {v1, v2, v0}, Landroid/hardware/camera2/CameraDevice$StateCallback;->onError(Landroid/hardware/camera2/CameraDevice;I)V

    .line 1135
    .line 1136
    .line 1137
    return-void

    .line 1138
    :pswitch_c
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1139
    .line 1140
    check-cast v1, Lrl0;

    .line 1141
    .line 1142
    iget-object v2, v0, Lsj;->d:Ljava/lang/Object;

    .line 1143
    .line 1144
    check-cast v2, Landroid/hardware/camera2/CameraCaptureSession;

    .line 1145
    .line 1146
    iget v0, v0, Lsj;->b:I

    .line 1147
    .line 1148
    iget-object v1, v1, Lrl0;->b:Ljava/lang/Object;

    .line 1149
    .line 1150
    check-cast v1, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 1151
    .line 1152
    invoke-virtual {v1, v2, v0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureSequenceAborted(Landroid/hardware/camera2/CameraCaptureSession;I)V

    .line 1153
    .line 1154
    .line 1155
    return-void

    .line 1156
    :pswitch_d
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1157
    .line 1158
    check-cast v1, Lco0;

    .line 1159
    .line 1160
    iget v2, v0, Lsj;->b:I

    .line 1161
    .line 1162
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 1163
    .line 1164
    check-cast v0, Loo0;

    .line 1165
    .line 1166
    invoke-virtual {v1, v2, v0}, Lco0;->b(ILoo0;)V

    .line 1167
    .line 1168
    .line 1169
    return-void

    .line 1170
    :pswitch_e
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1171
    .line 1172
    check-cast v1, Lco0;

    .line 1173
    .line 1174
    iget v2, v0, Lsj;->b:I

    .line 1175
    .line 1176
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 1177
    .line 1178
    check-cast v0, Ljo0;

    .line 1179
    .line 1180
    invoke-virtual {v1, v2, v0}, Lco0;->c(ILjo0;)V

    .line 1181
    .line 1182
    .line 1183
    return-void

    .line 1184
    :pswitch_f
    iget-object v1, v0, Lsj;->c:Ljava/lang/Object;

    .line 1185
    .line 1186
    check-cast v1, Lxj;

    .line 1187
    .line 1188
    iget v2, v0, Lsj;->b:I

    .line 1189
    .line 1190
    iget-object v0, v0, Lsj;->d:Ljava/lang/Object;

    .line 1191
    .line 1192
    check-cast v0, Landroid/content/IntentSender$SendIntentException;

    .line 1193
    .line 1194
    new-instance v4, Landroid/content/Intent;

    .line 1195
    .line 1196
    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 1197
    .line 1198
    .line 1199
    const-string v5, "androidx.activity.result.contract.action.INTENT_SENDER_REQUEST"

    .line 1200
    .line 1201
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1202
    .line 1203
    .line 1204
    move-result-object v4

    .line 1205
    const-string v5, "androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION"

    .line 1206
    .line 1207
    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1208
    .line 1209
    .line 1210
    move-result-object v0

    .line 1211
    invoke-virtual {v1, v2, v3, v0}, Lxj;->g(IILandroid/content/Intent;)V

    .line 1212
    .line 1213
    .line 1214
    return-void

    .line 1215
    :pswitch_data_0
    .packed-switch 0x0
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
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    .line 1504
    .line 1505
    .line 1506
    .line 1507
    .line 1508
    .line 1509
    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    .line 1515
    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    .line 1530
    .line 1531
    .line 1532
    .line 1533
    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    .line 1539
    .line 1540
    .line 1541
    .line 1542
    .line 1543
    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    .line 1832
    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    .line 1838
    .line 1839
    .line 1840
    .line 1841
    .line 1842
    .line 1843
    .line 1844
    .line 1845
    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    .line 1940
    .line 1941
    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
    .line 2021
    .line 2022
    .line 2023
    .line 2024
    .line 2025
    .line 2026
    .line 2027
    .line 2028
    .line 2029
    .line 2030
    .line 2031
    .line 2032
    .line 2033
    .line 2034
    .line 2035
    .line 2036
    .line 2037
    .line 2038
    .line 2039
    .line 2040
    .line 2041
    .line 2042
    .line 2043
    .line 2044
    .line 2045
    .line 2046
    .line 2047
    .line 2048
    .line 2049
    .line 2050
    .line 2051
    .line 2052
    .line 2053
    .line 2054
    .line 2055
    .line 2056
    .line 2057
    .line 2058
    .line 2059
    .line 2060
    .line 2061
    .line 2062
    .line 2063
    .line 2064
    .line 2065
    .line 2066
    .line 2067
    .line 2068
    .line 2069
    .line 2070
.end method
