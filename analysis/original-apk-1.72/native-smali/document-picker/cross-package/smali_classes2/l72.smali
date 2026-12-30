.class public final Ll72;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lm72;


# direct methods
.method public synthetic constructor <init>(Lm72;I)V
    .locals 0

    .line 1
    iput p2, p0, Ll72;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Ll72;->b:Lm72;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 1
    iget v0, p0, Ll72;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/16 v2, 0x1029

    .line 5
    .line 6
    iget-object p0, p0, Ll72;->b:Lm72;

    .line 7
    .line 8
    const/4 v3, 0x1

    .line 9
    const/4 v4, 0x0

    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast p1, Landroid/app/Activity;

    .line 14
    .line 15
    check-cast p2, Law5;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget p1, p2, Law5;->a:I

    .line 24
    .line 25
    iget v0, p2, Law5;->b:I

    .line 26
    .line 27
    iget-object p2, p2, Law5;->c:Landroid/content/Intent;

    .line 28
    .line 29
    if-ne p1, v2, :cond_8

    .line 30
    .line 31
    iget-object p1, p0, Lm72;->a:Lhl6;

    .line 32
    .line 33
    if-nez p1, :cond_0

    .line 34
    .line 35
    goto/16 :goto_6

    .line 36
    .line 37
    :cond_0
    const/4 v2, -0x1

    .line 38
    if-ne v0, v2, :cond_7

    .line 39
    .line 40
    if-eqz p2, :cond_1

    .line 41
    .line 42
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    goto :goto_0

    .line 47
    :catch_0
    move-exception p2

    .line 48
    goto :goto_2

    .line 49
    :cond_1
    move-object v0, v4

    .line 50
    :goto_0
    if-eqz v0, :cond_2

    .line 51
    .line 52
    invoke-static {p0, p2}, Lm72;->a(Lm72;Landroid/content/Intent;)V

    .line 53
    .line 54
    .line 55
    goto :goto_5

    .line 56
    :cond_2
    if-eqz p2, :cond_4

    .line 57
    .line 58
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    if-eqz p2, :cond_4

    .line 63
    .line 64
    invoke-virtual {p0, p2}, Lm72;->b(Landroid/net/Uri;)Lexpo/modules/documentpicker/DocumentInfo;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    new-instance v0, Lexpo/modules/documentpicker/DocumentPickerResult;

    .line 69
    .line 70
    invoke-static {p2}, Lc41;->u(Ljava/lang/Object;)Ljava/util/List;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-direct {v0, v1, p2, v3, v4}, Lexpo/modules/documentpicker/DocumentPickerResult;-><init>(ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 75
    .line 76
    .line 77
    iget-object p2, p0, Lm72;->a:Lhl6;

    .line 78
    .line 79
    if-eqz p2, :cond_3

    .line 80
    .line 81
    invoke-interface {p2, v0}, Lhl6;->resolve(Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    move-object p2, v4

    .line 88
    :goto_1
    if-eqz p2, :cond_4

    .line 89
    .line 90
    goto :goto_5

    .line 91
    :cond_4
    new-instance p2, Lct2;

    .line 92
    .line 93
    invoke-direct {p2}, Lct2;-><init>()V

    .line 94
    .line 95
    .line 96
    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    :goto_2
    instance-of v0, p2, Lexpo/modules/kotlin/exception/CodedException;

    .line 98
    .line 99
    if-eqz v0, :cond_5

    .line 100
    .line 101
    check-cast p2, Lexpo/modules/kotlin/exception/CodedException;

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_5
    instance-of v0, p2, Li31;

    .line 105
    .line 106
    if-eqz v0, :cond_6

    .line 107
    .line 108
    new-instance v0, Lexpo/modules/kotlin/exception/CodedException;

    .line 109
    .line 110
    check-cast p2, Li31;

    .line 111
    .line 112
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 117
    .line 118
    .line 119
    move-result-object p2

    .line 120
    const-string v2, "ERR_UNSPECIFIED_ANDROID_EXCEPTION"

    .line 121
    .line 122
    invoke-direct {v0, v2, v1, p2}, Lexpo/modules/kotlin/exception/CodedException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    :goto_3
    move-object p2, v0

    .line 126
    goto :goto_4

    .line 127
    :cond_6
    new-instance v0, Lexpo/modules/kotlin/exception/UnexpectedException;

    .line 128
    .line 129
    invoke-direct {v0, p2}, Lexpo/modules/kotlin/exception/UnexpectedException;-><init>(Ljava/lang/Throwable;)V

    .line 130
    .line 131
    .line 132
    goto :goto_3

    .line 133
    :goto_4
    invoke-interface {p1, p2}, Lhl6;->g(Lexpo/modules/kotlin/exception/CodedException;)V

    .line 134
    .line 135
    .line 136
    goto :goto_5

    .line 137
    :cond_7
    new-instance p2, Lexpo/modules/documentpicker/DocumentPickerResult;

    .line 138
    .line 139
    const/4 v0, 0x2

    .line 140
    invoke-direct {p2, v3, v4, v0, v4}, Lexpo/modules/documentpicker/DocumentPickerResult;-><init>(ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 141
    .line 142
    .line 143
    invoke-interface {p1, p2}, Lhl6;->resolve(Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    :goto_5
    iput-object v4, p0, Lm72;->a:Lhl6;

    .line 147
    .line 148
    :cond_8
    :goto_6
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 149
    .line 150
    return-object p0

    .line 151
    :pswitch_0
    check-cast p1, [Ljava/lang/Object;

    .line 152
    .line 153
    check-cast p2, Lhl6;

    .line 154
    .line 155
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    .line 157
    .line 158
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 159
    .line 160
    .line 161
    aget-object p1, p1, v1

    .line 162
    .line 163
    check-cast p1, Lexpo/modules/documentpicker/DocumentPickerOptions;

    .line 164
    .line 165
    iget-object v0, p0, Lm72;->a:Lhl6;

    .line 166
    .line 167
    if-nez v0, :cond_b

    .line 168
    .line 169
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getType()Ljava/util/List;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    if-nez v0, :cond_a

    .line 178
    .line 179
    iput-object p2, p0, Lm72;->a:Lhl6;

    .line 180
    .line 181
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getCopyToCacheDirectory()Z

    .line 182
    .line 183
    .line 184
    move-result p2

    .line 185
    iput-boolean p2, p0, Lm72;->b:Z

    .line 186
    .line 187
    new-instance p2, Landroid/content/Intent;

    .line 188
    .line 189
    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    .line 190
    .line 191
    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    const-string v0, "android.intent.category.OPENABLE"

    .line 195
    .line 196
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 197
    .line 198
    .line 199
    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"

    .line 200
    .line 201
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getMultiple()Z

    .line 202
    .line 203
    .line 204
    move-result v4

    .line 205
    invoke-virtual {p2, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 206
    .line 207
    .line 208
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getType()Ljava/util/List;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 213
    .line 214
    .line 215
    move-result v0

    .line 216
    if-le v0, v3, :cond_9

    .line 217
    .line 218
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getType()Ljava/util/List;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    new-array v0, v1, [Ljava/lang/String;

    .line 223
    .line 224
    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    check-cast p1, [Ljava/lang/String;

    .line 229
    .line 230
    const-string v0, "android.intent.extra.MIME_TYPES"

    .line 231
    .line 232
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 233
    .line 234
    .line 235
    const-string p1, "*/*"

    .line 236
    .line 237
    goto :goto_7

    .line 238
    :cond_9
    invoke-virtual {p1}, Lexpo/modules/documentpicker/DocumentPickerOptions;->getType()Ljava/util/List;

    .line 239
    .line 240
    .line 241
    move-result-object p1

    .line 242
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object p1

    .line 246
    check-cast p1, Ljava/lang/String;

    .line 247
    .line 248
    :goto_7
    invoke-virtual {p2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    .line 250
    .line 251
    invoke-virtual {p0}, Lxi5;->getAppContext()Lnj;

    .line 252
    .line 253
    .line 254
    move-result-object p0

    .line 255
    invoke-virtual {p0}, Lnj;->i()Landroid/app/Activity;

    .line 256
    .line 257
    .line 258
    move-result-object p0

    .line 259
    invoke-virtual {p0, p2, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 260
    .line 261
    .line 262
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 263
    .line 264
    return-object p0

    .line 265
    :cond_a
    new-instance p0, Lo72;

    .line 266
    .line 267
    const-string p1, "The \'type\' argument must be a non-empty array."

    .line 268
    .line 269
    invoke-direct {p0, p1, v4}, Lio/github/expo/modules/v2/JavaScriptThrowable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 270
    .line 271
    .line 272
    throw p0

    .line 273
    :cond_b
    new-instance p0, Lf96;

    .line 274
    .line 275
    const-string p1, "Different document picking in progress. Await other document picking first."

    .line 276
    .line 277
    invoke-direct {p0, p1, v4}, Lio/github/expo/modules/v2/JavaScriptThrowable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 278
    .line 279
    .line 280
    throw p0

    .line 281
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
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
