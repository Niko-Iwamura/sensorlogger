.class public final Lit/innove/a;
.super Lcom/facebook/react/bridge/BaseActivityEventListener;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lit/innove/a;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Lit/innove/a;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/facebook/react/bridge/BaseActivityEventListener;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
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


# virtual methods
.method public final onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 4

    .line 1
    iget v0, p0, Lit/innove/a;->a:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    const-string v2, "onActivityResult"

    .line 5
    .line 6
    iget-object v3, p0, Lit/innove/a;->b:Ljava/lang/Object;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast v3, Lit/innove/d;

    .line 12
    .line 13
    iget-object v0, v3, Lit/innove/d;->a:Lit/innove/BleManager;

    .line 14
    .line 15
    const-string v3, "RNBleManager_Companion"

    .line 16
    .line 17
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    const/16 v2, 0x21c

    .line 21
    .line 22
    if-eq p2, v2, :cond_0

    .line 23
    .line 24
    invoke-super {p0, p1, p2, p3, p4}, Lcom/facebook/react/bridge/BaseActivityEventListener;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V

    .line 25
    .line 26
    .line 27
    goto/16 :goto_4

    .line 28
    .line 29
    :cond_0
    const/4 p0, 0x0

    .line 30
    if-ne p3, v1, :cond_4

    .line 31
    .line 32
    const-string p1, "Ok activity result"

    .line 33
    .line 34
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    const-string p1, "android.companion.extra.DEVICE"

    .line 38
    .line 39
    invoke-virtual {p4, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    if-eqz p1, :cond_3

    .line 44
    .line 45
    instance-of p2, p1, Landroid/bluetooth/BluetoothDevice;

    .line 46
    .line 47
    if-eqz p2, :cond_1

    .line 48
    .line 49
    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 50
    .line 51
    invoke-virtual {v0, p1}, Lit/innove/BleManager;->savePeripheral(Landroid/bluetooth/BluetoothDevice;)Lit/innove/h;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    goto :goto_0

    .line 56
    :cond_1
    instance-of p2, p1, Landroid/bluetooth/le/ScanResult;

    .line 57
    .line 58
    if-eqz p2, :cond_2

    .line 59
    .line 60
    check-cast p1, Landroid/bluetooth/le/ScanResult;

    .line 61
    .line 62
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {v0, p1}, Lit/innove/BleManager;->savePeripheral(Landroid/bluetooth/BluetoothDevice;)Lit/innove/h;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    goto :goto_0

    .line 71
    :cond_2
    const-string p1, "Unexpected AssociationInfo device!"

    .line 72
    .line 73
    invoke-static {v3, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    move-object p1, p0

    .line 77
    :goto_0
    if-eqz p1, :cond_5

    .line 78
    .line 79
    sget-object p2, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 80
    .line 81
    if-eqz p2, :cond_5

    .line 82
    .line 83
    invoke-virtual {p1}, Lit/innove/h;->a()Lcom/facebook/react/bridge/WritableMap;

    .line 84
    .line 85
    .line 86
    move-result-object p3

    .line 87
    filled-new-array {p0, p3}, [Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p3

    .line 91
    invoke-interface {p2, p3}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    sput-object p0, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 95
    .line 96
    invoke-virtual {p1}, Lit/innove/h;->a()Lcom/facebook/react/bridge/WritableMap;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    invoke-virtual {v0, p2}, Lit/innove/NativeBleManagerSpec;->emitOnCompanionPeripheral(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 101
    .line 102
    .line 103
    goto :goto_2

    .line 104
    :cond_3
    sget-object p1, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 105
    .line 106
    filled-new-array {p0, p0}, [Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    sput-object p0, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 114
    .line 115
    invoke-virtual {v0, p0}, Lit/innove/NativeBleManagerSpec;->emitOnCompanionPeripheral(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 116
    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_4
    const-string p1, "Non-ok activity result"

    .line 120
    .line 121
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    :goto_1
    move-object p1, p0

    .line 125
    :cond_5
    :goto_2
    sget-object p2, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 126
    .line 127
    if-eqz p2, :cond_7

    .line 128
    .line 129
    if-eqz p1, :cond_6

    .line 130
    .line 131
    invoke-virtual {p1}, Lit/innove/h;->a()Lcom/facebook/react/bridge/WritableMap;

    .line 132
    .line 133
    .line 134
    move-result-object p3

    .line 135
    goto :goto_3

    .line 136
    :cond_6
    move-object p3, p0

    .line 137
    :goto_3
    filled-new-array {p0, p3}, [Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p3

    .line 141
    invoke-interface {p2, p3}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    sput-object p0, Lit/innove/d;->c:Lcom/facebook/react/bridge/Callback;

    .line 145
    .line 146
    :cond_7
    if-eqz p1, :cond_8

    .line 147
    .line 148
    invoke-virtual {p1}, Lit/innove/h;->a()Lcom/facebook/react/bridge/WritableMap;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    :cond_8
    invoke-virtual {v0, p0}, Lit/innove/NativeBleManagerSpec;->emitOnCompanionPeripheral(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 153
    .line 154
    .line 155
    :goto_4
    return-void

    .line 156
    :pswitch_0
    check-cast v3, Lit/innove/BleManager;

    .line 157
    .line 158
    const-string p0, "RNBleManager"

    .line 159
    .line 160
    invoke-static {p0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    const/16 p0, 0x21b

    .line 164
    .line 165
    if-ne p2, p0, :cond_a

    .line 166
    .line 167
    invoke-static {v3}, Lit/innove/BleManager;->b(Lit/innove/BleManager;)Lcom/facebook/react/bridge/Callback;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    if-eqz p0, :cond_a

    .line 172
    .line 173
    if-ne p3, v1, :cond_9

    .line 174
    .line 175
    invoke-static {v3}, Lit/innove/BleManager;->b(Lit/innove/BleManager;)Lcom/facebook/react/bridge/Callback;

    .line 176
    .line 177
    .line 178
    move-result-object p0

    .line 179
    const/4 p1, 0x0

    .line 180
    new-array p1, p1, [Ljava/lang/Object;

    .line 181
    .line 182
    invoke-interface {p0, p1}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 183
    .line 184
    .line 185
    goto :goto_5

    .line 186
    :cond_9
    invoke-static {v3}, Lit/innove/BleManager;->b(Lit/innove/BleManager;)Lcom/facebook/react/bridge/Callback;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    const-string p1, "User refused to enable"

    .line 191
    .line 192
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object p1

    .line 196
    invoke-interface {p0, p1}, Lcom/facebook/react/bridge/Callback;->invoke([Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    :goto_5
    invoke-static {v3}, Lit/innove/BleManager;->f(Lit/innove/BleManager;)V

    .line 200
    .line 201
    .line 202
    :cond_a
    return-void

    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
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
.end method
