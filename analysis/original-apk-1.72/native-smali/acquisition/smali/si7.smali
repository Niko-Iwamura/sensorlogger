.class public final Lsi7;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 9
    const/4 v0, 0x1

    iput v0, p0, Lsi7;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lsi7;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Lsi7;->b:Ljava/lang/Object;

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
.end method


# virtual methods
.method public a()Lf28;
    .locals 4

    .line 1
    iget-object v0, p0, Lsi7;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ls74;

    .line 4
    .line 5
    new-instance v1, Lf28;

    .line 6
    .line 7
    invoke-direct {v1}, Lf28;-><init>()V

    .line 8
    .line 9
    .line 10
    iget-object v0, v0, Ls74;->a:Landroidx/work/impl/WorkDatabase_Impl;

    .line 11
    .line 12
    new-instance v2, Lv5;

    .line 13
    .line 14
    const-string v3, "SELECT * FROM room_table_modification_log WHERE invalidated = 1;"

    .line 15
    .line 16
    invoke-direct {v2, v3}, Lv5;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v2}, Landroidx/work/impl/WorkDatabase;->m(Ljo8;)Landroid/database/Cursor;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    :goto_0
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_0

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v1, v2}, Lf28;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 45
    .line 46
    .line 47
    invoke-static {v1}, Lm28;->a(Lf28;)Lf28;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    iget-object v1, v0, Lf28;->a:Lv15;

    .line 52
    .line 53
    invoke-virtual {v1}, Lv15;->isEmpty()Z

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    if-nez v1, :cond_3

    .line 58
    .line 59
    iget-object v1, p0, Lsi7;->b:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v1, Ls74;

    .line 62
    .line 63
    iget-object v1, v1, Ls74;->g:Lkd3;

    .line 64
    .line 65
    const/4 v2, 0x0

    .line 66
    const-string v3, "Required value was null."

    .line 67
    .line 68
    if-eqz v1, :cond_2

    .line 69
    .line 70
    iget-object p0, p0, Lsi7;->b:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast p0, Ls74;

    .line 73
    .line 74
    iget-object p0, p0, Ls74;->g:Lkd3;

    .line 75
    .line 76
    if-eqz p0, :cond_1

    .line 77
    .line 78
    invoke-virtual {p0}, Lkd3;->c()I

    .line 79
    .line 80
    .line 81
    return-object v0

    .line 82
    :cond_1
    invoke-static {v3}, Lxe0;->n(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    return-object v2

    .line 86
    :cond_2
    invoke-static {v3}, Lzm7;->l(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    return-object v2

    .line 90
    :cond_3
    return-object v0

    .line 91
    :goto_1
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 92
    :catchall_1
    move-exception v1

    .line 93
    invoke-static {v0, p0}, Lmhb;->b(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 94
    .line 95
    .line 96
    throw v1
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
.end method

.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Lsi7;->a:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, 0x2

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x0

    .line 9
    const/4 v6, 0x1

    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Lo25;

    .line 16
    .line 17
    invoke-virtual {v0}, Lo25;->o()V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_0
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Lot4;

    .line 24
    .line 25
    invoke-interface {v0}, Lot4;->a()V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_1
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v0, Lat4;

    .line 32
    .line 33
    iget-object v2, v0, Lat4;->a:Ljava/lang/Object;

    .line 34
    .line 35
    monitor-enter v2

    .line 36
    :try_start_0
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v0, Lat4;

    .line 39
    .line 40
    iget-object v0, v0, Lat4;->f:Ljava/lang/Object;

    .line 41
    .line 42
    iget-object v3, v1, Lsi7;->b:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v3, Lat4;

    .line 45
    .line 46
    sget-object v4, Lat4;->k:Ljava/lang/Object;

    .line 47
    .line 48
    iput-object v4, v3, Lat4;->f:Ljava/lang/Object;

    .line 49
    .line 50
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    iget-object v1, v1, Lsi7;->b:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v1, Lat4;

    .line 54
    .line 55
    invoke-virtual {v1, v0}, Lat4;->j(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :catchall_0
    move-exception v0

    .line 60
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    throw v0

    .line 62
    :pswitch_2
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v0, Lqr4;

    .line 65
    .line 66
    iput-object v4, v0, Lqr4;->b:Ljava/util/ArrayList;

    .line 67
    .line 68
    iput-object v4, v0, Lqr4;->a:Ljava/util/ArrayList;

    .line 69
    .line 70
    return-void

    .line 71
    :pswitch_3
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v0, Ls74;

    .line 74
    .line 75
    iget-object v0, v0, Ls74;->a:Landroidx/work/impl/WorkDatabase_Impl;

    .line 76
    .line 77
    iget-object v0, v0, Landroidx/work/impl/WorkDatabase;->h:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    .line 85
    .line 86
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 87
    .line 88
    .line 89
    :try_start_2
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Ls74;

    .line 92
    .line 93
    invoke-virtual {v0}, Ls74;->a()Z

    .line 94
    .line 95
    .line 96
    move-result v0
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 97
    if-nez v0, :cond_0

    .line 98
    .line 99
    :goto_0
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 100
    .line 101
    .line 102
    goto/16 :goto_7

    .line 103
    .line 104
    :cond_0
    :try_start_3
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast v0, Ls74;

    .line 107
    .line 108
    iget-object v0, v0, Ls74;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 109
    .line 110
    invoke-virtual {v0, v6, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-nez v0, :cond_1

    .line 115
    .line 116
    goto :goto_0

    .line 117
    :cond_1
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v0, Ls74;

    .line 120
    .line 121
    iget-object v0, v0, Ls74;->a:Landroidx/work/impl/WorkDatabase_Impl;

    .line 122
    .line 123
    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->h()Lho8;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-interface {v0}, Lho8;->V()Ldd3;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-virtual {v0}, Ldd3;->z()Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    if-eqz v0, :cond_2

    .line 136
    .line 137
    goto :goto_0

    .line 138
    :cond_2
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v0, Ls74;

    .line 141
    .line 142
    iget-object v0, v0, Ls74;->a:Landroidx/work/impl/WorkDatabase_Impl;

    .line 143
    .line 144
    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->h()Lho8;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-interface {v0}, Lho8;->V()Ldd3;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    invoke-virtual {v3}, Ldd3;->f()V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 153
    .line 154
    .line 155
    :try_start_4
    invoke-virtual {v1}, Lsi7;->a()Lf28;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    invoke-virtual {v3}, Ldd3;->R()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 160
    .line 161
    .line 162
    :try_start_5
    invoke-virtual {v3}, Ldd3;->j()V
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 163
    .line 164
    .line 165
    :goto_1
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 166
    .line 167
    .line 168
    goto :goto_4

    .line 169
    :catchall_1
    move-exception v0

    .line 170
    goto :goto_8

    .line 171
    :catch_0
    move-exception v0

    .line 172
    goto :goto_2

    .line 173
    :catch_1
    move-exception v0

    .line 174
    goto :goto_3

    .line 175
    :catchall_2
    move-exception v0

    .line 176
    :try_start_6
    invoke-virtual {v3}, Ldd3;->j()V

    .line 177
    .line 178
    .line 179
    throw v0
    :try_end_6
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 180
    :goto_2
    :try_start_7
    const-string v3, "ROOM"

    .line 181
    .line 182
    const-string v4, "Cannot run invalidation tracker. Is the db closed?"

    .line 183
    .line 184
    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    .line 186
    .line 187
    sget-object v0, Laf2;->a:Laf2;

    .line 188
    .line 189
    goto :goto_1

    .line 190
    :goto_3
    const-string v3, "ROOM"

    .line 191
    .line 192
    const-string v4, "Cannot run invalidation tracker. Is the db closed?"

    .line 193
    .line 194
    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    .line 196
    .line 197
    sget-object v0, Laf2;->a:Laf2;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 198
    .line 199
    goto :goto_1

    .line 200
    :goto_4
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    if-nez v2, :cond_4

    .line 205
    .line 206
    iget-object v1, v1, Lsi7;->b:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v1, Ls74;

    .line 209
    .line 210
    iget-object v2, v1, Ls74;->i:Ljs7;

    .line 211
    .line 212
    monitor-enter v2

    .line 213
    :try_start_8
    iget-object v1, v1, Ls74;->i:Ljs7;

    .line 214
    .line 215
    invoke-virtual {v1}, Ljs7;->iterator()Ljava/util/Iterator;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    :goto_5
    move-object v3, v1

    .line 220
    check-cast v3, Lfs7;

    .line 221
    .line 222
    invoke-virtual {v3}, Lfs7;->hasNext()Z

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    if-eqz v4, :cond_3

    .line 227
    .line 228
    invoke-virtual {v3}, Lfs7;->next()Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v3

    .line 232
    check-cast v3, Ljava/util/Map$Entry;

    .line 233
    .line 234
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    move-result-object v3

    .line 238
    check-cast v3, Lr74;

    .line 239
    .line 240
    invoke-virtual {v3, v0}, Lr74;->a(Ljava/util/Set;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 241
    .line 242
    .line 243
    goto :goto_5

    .line 244
    :catchall_3
    move-exception v0

    .line 245
    goto :goto_6

    .line 246
    :cond_3
    monitor-exit v2

    .line 247
    goto :goto_7

    .line 248
    :goto_6
    monitor-exit v2

    .line 249
    throw v0

    .line 250
    :cond_4
    :goto_7
    return-void

    .line 251
    :goto_8
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 252
    .line 253
    .line 254
    throw v0

    .line 255
    :pswitch_4
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 256
    .line 257
    check-cast v0, Ld0a;

    .line 258
    .line 259
    iget-object v1, v0, Ld0a;->d:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v1, Lln3;

    .line 262
    .line 263
    iget-object v2, v1, Lln3;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 264
    .line 265
    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v2

    .line 269
    if-eqz v2, :cond_5

    .line 270
    .line 271
    iget-object v0, v0, Ld0a;->b:Ljava/lang/Object;

    .line 272
    .line 273
    check-cast v0, Landroid/os/Handler;

    .line 274
    .line 275
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 276
    .line 277
    .line 278
    :cond_5
    return-void

    .line 279
    :pswitch_5
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 280
    .line 281
    check-cast v0, Lfs4;

    .line 282
    .line 283
    invoke-interface {v0, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 284
    .line 285
    .line 286
    return-void

    .line 287
    :pswitch_6
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 288
    .line 289
    check-cast v0, Lnt2;

    .line 290
    .line 291
    invoke-virtual {v0}, Lnt2;->invalidateSelf()V

    .line 292
    .line 293
    .line 294
    return-void

    .line 295
    :pswitch_7
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 296
    .line 297
    check-cast v0, Lab3;

    .line 298
    .line 299
    invoke-virtual {v0, v6}, Lab3;->A(Z)Z

    .line 300
    .line 301
    .line 302
    return-void

    .line 303
    :pswitch_8
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 304
    .line 305
    check-cast v0, Lxv1;

    .line 306
    .line 307
    iget-object v1, v0, Lxv1;->b:Ljava/util/ArrayList;

    .line 308
    .line 309
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 310
    .line 311
    .line 312
    move-result v1

    .line 313
    if-nez v1, :cond_6

    .line 314
    .line 315
    invoke-virtual {v0}, Lxv1;->e()V

    .line 316
    .line 317
    .line 318
    :cond_6
    return-void

    .line 319
    :pswitch_9
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 320
    .line 321
    check-cast v0, Lvv2;

    .line 322
    .line 323
    iget-object v1, v0, Lvv2;->z:Landroid/animation/ValueAnimator;

    .line 324
    .line 325
    iget v4, v0, Lvv2;->A:I

    .line 326
    .line 327
    if-eq v4, v6, :cond_7

    .line 328
    .line 329
    if-eq v4, v3, :cond_8

    .line 330
    .line 331
    goto :goto_9

    .line 332
    :cond_7
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 333
    .line 334
    .line 335
    :cond_8
    iput v2, v0, Lvv2;->A:I

    .line 336
    .line 337
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    check-cast v0, Ljava/lang/Float;

    .line 342
    .line 343
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 344
    .line 345
    .line 346
    move-result v0

    .line 347
    new-array v2, v3, [F

    .line 348
    .line 349
    aput v0, v2, v5

    .line 350
    .line 351
    const/4 v0, 0x0

    .line 352
    aput v0, v2, v6

    .line 353
    .line 354
    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 355
    .line 356
    .line 357
    const-wide/16 v2, 0x1f4

    .line 358
    .line 359
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 363
    .line 364
    .line 365
    :goto_9
    return-void

    .line 366
    :pswitch_a
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 367
    .line 368
    check-cast v0, Ljava/io/File;

    .line 369
    .line 370
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 371
    .line 372
    .line 373
    move-result-object v0

    .line 374
    if-nez v0, :cond_9

    .line 375
    .line 376
    goto :goto_b

    .line 377
    :cond_9
    array-length v1, v0

    .line 378
    :goto_a
    if-ge v5, v1, :cond_a

    .line 379
    .line 380
    aget-object v2, v0, v5

    .line 381
    .line 382
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 383
    .line 384
    .line 385
    add-int/lit8 v5, v5, 0x1

    .line 386
    .line 387
    goto :goto_a

    .line 388
    :cond_a
    :goto_b
    return-void

    .line 389
    :pswitch_b
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 390
    .line 391
    check-cast v0, Landroid/content/Context;

    .line 392
    .line 393
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 394
    .line 395
    .line 396
    move-result-object v0

    .line 397
    const-string v1, "fast-image-cache-limits"

    .line 398
    .line 399
    invoke-virtual {v0, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 400
    .line 401
    .line 402
    return-void

    .line 403
    :pswitch_c
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 404
    .line 405
    check-cast v0, Lsa2;

    .line 406
    .line 407
    iput-object v4, v0, Lsa2;->l:Lsi7;

    .line 408
    .line 409
    invoke-virtual {v0}, Lsa2;->drawableStateChanged()V

    .line 410
    .line 411
    .line 412
    return-void

    .line 413
    :pswitch_d
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 414
    .line 415
    check-cast v0, Lx92;

    .line 416
    .line 417
    iget-object v1, v0, Lx92;->d:Ly92;

    .line 418
    .line 419
    iget-object v3, v0, Lx92;->b:Lso9;

    .line 420
    .line 421
    iget v3, v3, Lso9;->o:I

    .line 422
    .line 423
    iget v4, v0, Lx92;->a:I

    .line 424
    .line 425
    if-ne v4, v2, :cond_b

    .line 426
    .line 427
    move v7, v6

    .line 428
    goto :goto_c

    .line 429
    :cond_b
    move v7, v5

    .line 430
    :goto_c
    const/4 v8, 0x5

    .line 431
    if-eqz v7, :cond_d

    .line 432
    .line 433
    invoke-virtual {v1, v2}, Ly92;->d(I)Landroid/view/View;

    .line 434
    .line 435
    .line 436
    move-result-object v9

    .line 437
    if-eqz v9, :cond_c

    .line 438
    .line 439
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    .line 440
    .line 441
    .line 442
    move-result v10

    .line 443
    neg-int v10, v10

    .line 444
    goto :goto_d

    .line 445
    :cond_c
    move v10, v5

    .line 446
    :goto_d
    add-int/2addr v10, v3

    .line 447
    goto :goto_e

    .line 448
    :cond_d
    invoke-virtual {v1, v8}, Ly92;->d(I)Landroid/view/View;

    .line 449
    .line 450
    .line 451
    move-result-object v9

    .line 452
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 453
    .line 454
    .line 455
    move-result v10

    .line 456
    sub-int/2addr v10, v3

    .line 457
    :goto_e
    if-eqz v9, :cond_13

    .line 458
    .line 459
    if-eqz v7, :cond_e

    .line 460
    .line 461
    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    .line 462
    .line 463
    .line 464
    move-result v3

    .line 465
    if-lt v3, v10, :cond_f

    .line 466
    .line 467
    :cond_e
    if-nez v7, :cond_13

    .line 468
    .line 469
    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    .line 470
    .line 471
    .line 472
    move-result v3

    .line 473
    if-le v3, v10, :cond_13

    .line 474
    .line 475
    :cond_f
    invoke-virtual {v1, v9}, Ly92;->f(Landroid/view/View;)I

    .line 476
    .line 477
    .line 478
    move-result v3

    .line 479
    if-nez v3, :cond_13

    .line 480
    .line 481
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 482
    .line 483
    .line 484
    move-result-object v3

    .line 485
    check-cast v3, Lv92;

    .line 486
    .line 487
    iget-object v0, v0, Lx92;->b:Lso9;

    .line 488
    .line 489
    invoke-virtual {v9}, Landroid/view/View;->getTop()I

    .line 490
    .line 491
    .line 492
    move-result v7

    .line 493
    invoke-virtual {v0, v9, v10, v7}, Lso9;->s(Landroid/view/View;II)Z

    .line 494
    .line 495
    .line 496
    iput-boolean v6, v3, Lv92;->c:Z

    .line 497
    .line 498
    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 499
    .line 500
    .line 501
    if-ne v4, v2, :cond_10

    .line 502
    .line 503
    move v2, v8

    .line 504
    :cond_10
    invoke-virtual {v1, v2}, Ly92;->d(I)Landroid/view/View;

    .line 505
    .line 506
    .line 507
    move-result-object v0

    .line 508
    if-eqz v0, :cond_11

    .line 509
    .line 510
    invoke-virtual {v1, v0}, Ly92;->b(Landroid/view/View;)V

    .line 511
    .line 512
    .line 513
    :cond_11
    iget-boolean v0, v1, Ly92;->q:Z

    .line 514
    .line 515
    if-nez v0, :cond_13

    .line 516
    .line 517
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 518
    .line 519
    .line 520
    move-result-wide v7

    .line 521
    const/4 v13, 0x0

    .line 522
    const/4 v14, 0x0

    .line 523
    const/4 v11, 0x3

    .line 524
    const/4 v12, 0x0

    .line 525
    move-wide v9, v7

    .line 526
    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 527
    .line 528
    .line 529
    move-result-object v0

    .line 530
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 531
    .line 532
    .line 533
    move-result v2

    .line 534
    :goto_f
    if-ge v5, v2, :cond_12

    .line 535
    .line 536
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 537
    .line 538
    .line 539
    move-result-object v3

    .line 540
    invoke-virtual {v3, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 541
    .line 542
    .line 543
    add-int/lit8 v5, v5, 0x1

    .line 544
    .line 545
    goto :goto_f

    .line 546
    :cond_12
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 547
    .line 548
    .line 549
    iput-boolean v6, v1, Ly92;->q:Z

    .line 550
    .line 551
    :cond_13
    return-void

    .line 552
    :pswitch_e
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 553
    .line 554
    check-cast v0, Lr32;

    .line 555
    .line 556
    iget-object v1, v0, Lr32;->k1:Lo32;

    .line 557
    .line 558
    iget-object v0, v0, Lr32;->s1:Landroid/app/Dialog;

    .line 559
    .line 560
    invoke-virtual {v1, v0}, Lo32;->onDismiss(Landroid/content/DialogInterface;)V

    .line 561
    .line 562
    .line 563
    return-void

    .line 564
    :pswitch_f
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 565
    .line 566
    check-cast v0, Ljx1;

    .line 567
    .line 568
    iget-object v2, v0, Ljx1;->b:Ljava/lang/Object;

    .line 569
    .line 570
    monitor-enter v2

    .line 571
    :try_start_9
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 572
    .line 573
    check-cast v0, Ljx1;

    .line 574
    .line 575
    iget-object v3, v0, Ljx1;->e:Ljava/lang/Object;

    .line 576
    .line 577
    check-cast v3, Ljava/util/ArrayList;

    .line 578
    .line 579
    iget-object v4, v0, Ljx1;->d:Ljava/lang/Object;

    .line 580
    .line 581
    check-cast v4, Ljava/util/ArrayList;

    .line 582
    .line 583
    iput-object v4, v0, Ljx1;->e:Ljava/lang/Object;

    .line 584
    .line 585
    iput-object v3, v0, Ljx1;->d:Ljava/lang/Object;

    .line 586
    .line 587
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 588
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 589
    .line 590
    .line 591
    move-result v0

    .line 592
    :goto_10
    iget-object v2, v1, Lsi7;->b:Ljava/lang/Object;

    .line 593
    .line 594
    check-cast v2, Ljx1;

    .line 595
    .line 596
    iget-object v2, v2, Ljx1;->e:Ljava/lang/Object;

    .line 597
    .line 598
    check-cast v2, Ljava/util/ArrayList;

    .line 599
    .line 600
    if-ge v5, v0, :cond_14

    .line 601
    .line 602
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 603
    .line 604
    .line 605
    move-result-object v2

    .line 606
    check-cast v2, Lw0;

    .line 607
    .line 608
    invoke-virtual {v2}, Lw0;->m()V

    .line 609
    .line 610
    .line 611
    add-int/lit8 v5, v5, 0x1

    .line 612
    .line 613
    goto :goto_10

    .line 614
    :cond_14
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 615
    .line 616
    .line 617
    return-void

    .line 618
    :catchall_4
    move-exception v0

    .line 619
    :try_start_a
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 620
    throw v0

    .line 621
    :pswitch_10
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 622
    .line 623
    check-cast v0, Ldv1;

    .line 624
    .line 625
    iget-object v1, v0, Ldv1;->c:Lit/innove/e;

    .line 626
    .line 627
    invoke-virtual {v1}, Lit/innove/i;->a()Landroid/bluetooth/BluetoothAdapter;

    .line 628
    .line 629
    .line 630
    move-result-object v2

    .line 631
    iget-object v3, v1, Lit/innove/i;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 632
    .line 633
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    .line 634
    .line 635
    .line 636
    move-result v3

    .line 637
    iget v0, v0, Ldv1;->a:I

    .line 638
    .line 639
    if-ne v3, v0, :cond_17

    .line 640
    .line 641
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    .line 642
    .line 643
    .line 644
    move-result v0

    .line 645
    const/16 v3, 0xc

    .line 646
    .line 647
    if-ne v0, v3, :cond_16

    .line 648
    .line 649
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    .line 650
    .line 651
    .line 652
    move-result-object v0

    .line 653
    if-eqz v0, :cond_15

    .line 654
    .line 655
    iget-object v2, v1, Lit/innove/e;->f:Lev1;

    .line 656
    .line 657
    invoke-virtual {v0, v2}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 658
    .line 659
    .line 660
    :cond_15
    iput-boolean v5, v1, Lit/innove/e;->e:Z

    .line 661
    .line 662
    :cond_16
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 663
    .line 664
    .line 665
    move-result-object v0

    .line 666
    const-string v2, "status"

    .line 667
    .line 668
    const/16 v3, 0xa

    .line 669
    .line 670
    invoke-interface {v0, v2, v3}, Lcom/facebook/react/bridge/WritableMap;->putInt(Ljava/lang/String;I)V

    .line 671
    .line 672
    .line 673
    iget-object v1, v1, Lit/innove/i;->c:Lit/innove/BleManager;

    .line 674
    .line 675
    invoke-virtual {v1, v0}, Lit/innove/NativeBleManagerSpec;->emitOnStopScan(Lcom/facebook/react/bridge/ReadableMap;)V

    .line 676
    .line 677
    .line 678
    :cond_17
    return-void

    .line 679
    :pswitch_11
    const-string v0, "e"

    .line 680
    .line 681
    const-string v2, "Attempting to drain the message queue after 100ms"

    .line 682
    .line 683
    invoke-static {v0, v2}, Lls2;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    .line 685
    .line 686
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 687
    .line 688
    check-cast v0, Lcom/facebook/react/devsupport/e;

    .line 689
    .line 690
    invoke-virtual {v0}, Lcom/facebook/react/devsupport/e;->c()V

    .line 691
    .line 692
    .line 693
    return-void

    .line 694
    :pswitch_12
    const-string v2, "%s: worker finished; %d workers left"

    .line 695
    .line 696
    const-class v3, Lhv1;

    .line 697
    .line 698
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 699
    .line 700
    move-object v1, v0

    .line 701
    check-cast v1, Lhv1;

    .line 702
    .line 703
    iget-object v4, v1, Lhv1;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 704
    .line 705
    iget-object v5, v1, Lhv1;->a:Ljava/lang/String;

    .line 706
    .line 707
    iget-object v6, v1, Lhv1;->d:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 708
    .line 709
    :try_start_b
    invoke-virtual {v6}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    .line 710
    .line 711
    .line 712
    move-result-object v0

    .line 713
    check-cast v0, Ljava/lang/Runnable;

    .line 714
    .line 715
    if-eqz v0, :cond_18

    .line 716
    .line 717
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 718
    .line 719
    .line 720
    goto :goto_11

    .line 721
    :catchall_5
    move-exception v0

    .line 722
    goto :goto_13

    .line 723
    :cond_18
    sget v0, Lhv1;->h:I

    .line 724
    .line 725
    const-string v0, "%s: Worker has nothing to run"

    .line 726
    .line 727
    invoke-static {v0, v5, v3}, Lls2;->n(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 728
    .line 729
    .line 730
    :goto_11
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 731
    .line 732
    .line 733
    move-result v0

    .line 734
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    .line 735
    .line 736
    .line 737
    move-result v4

    .line 738
    if-nez v4, :cond_19

    .line 739
    .line 740
    invoke-virtual {v1}, Lhv1;->f()V

    .line 741
    .line 742
    .line 743
    goto :goto_12

    .line 744
    :cond_19
    sget v1, Lhv1;->h:I

    .line 745
    .line 746
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 747
    .line 748
    .line 749
    move-result-object v0

    .line 750
    invoke-static {v3, v2, v5, v0}, Lls2;->l(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 751
    .line 752
    .line 753
    :goto_12
    return-void

    .line 754
    :goto_13
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 755
    .line 756
    .line 757
    move-result v4

    .line 758
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    .line 759
    .line 760
    .line 761
    move-result v6

    .line 762
    if-nez v6, :cond_1a

    .line 763
    .line 764
    invoke-virtual {v1}, Lhv1;->f()V

    .line 765
    .line 766
    .line 767
    goto :goto_14

    .line 768
    :cond_1a
    sget v1, Lhv1;->h:I

    .line 769
    .line 770
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 771
    .line 772
    .line 773
    move-result-object v1

    .line 774
    invoke-static {v3, v2, v5, v1}, Lls2;->l(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 775
    .line 776
    .line 777
    :goto_14
    throw v0

    .line 778
    :pswitch_13
    :try_start_c
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 779
    .line 780
    check-cast v0, Ly71;

    .line 781
    .line 782
    invoke-static {v0}, Ly71;->g(Ly71;)V
    :try_end_c
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_c} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_2

    .line 783
    .line 784
    .line 785
    goto :goto_17

    .line 786
    :catch_2
    move-exception v0

    .line 787
    goto :goto_15

    .line 788
    :catch_3
    move-exception v0

    .line 789
    goto :goto_16

    .line 790
    :goto_15
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 791
    .line 792
    .line 793
    move-result-object v1

    .line 794
    const-string v2, "Attempt to invoke virtual method \'android.os.Handler android.app.FragmentHostCallback.getHandler()\' on a null object reference"

    .line 795
    .line 796
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 797
    .line 798
    .line 799
    move-result v1

    .line 800
    if-eqz v1, :cond_1b

    .line 801
    .line 802
    goto :goto_17

    .line 803
    :cond_1b
    throw v0

    .line 804
    :goto_16
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 805
    .line 806
    .line 807
    move-result-object v1

    .line 808
    const-string v2, "Can not perform this action after onSaveInstanceState"

    .line 809
    .line 810
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 811
    .line 812
    .line 813
    move-result v1

    .line 814
    if-eqz v1, :cond_1c

    .line 815
    .line 816
    :goto_17
    return-void

    .line 817
    :cond_1c
    throw v0

    .line 818
    :pswitch_14
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 819
    .line 820
    check-cast v0, Lsr0;

    .line 821
    .line 822
    iget-object v0, v0, Lsr0;->q:Lzp4;

    .line 823
    .line 824
    sget-object v1, Lgp4;->a:Lgp4;

    .line 825
    .line 826
    const-string v2, "setCurrentState"

    .line 827
    .line 828
    invoke-virtual {v0, v2}, Lzp4;->Z0(Ljava/lang/String;)V

    .line 829
    .line 830
    .line 831
    invoke-virtual {v0, v1}, Lzp4;->b1(Lgp4;)V

    .line 832
    .line 833
    .line 834
    return-void

    .line 835
    :pswitch_15
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 836
    .line 837
    check-cast v0, Lkb0;

    .line 838
    .line 839
    iput-boolean v5, v0, Lkb0;->c:Z

    .line 840
    .line 841
    iget-object v1, v0, Lkb0;->e:Ljava/lang/Object;

    .line 842
    .line 843
    check-cast v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 844
    .line 845
    iget-object v2, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->O:Lso9;

    .line 846
    .line 847
    if-eqz v2, :cond_1d

    .line 848
    .line 849
    invoke-virtual {v2}, Lso9;->g()Z

    .line 850
    .line 851
    .line 852
    move-result v2

    .line 853
    if-eqz v2, :cond_1d

    .line 854
    .line 855
    iget v1, v0, Lkb0;->b:I

    .line 856
    .line 857
    invoke-virtual {v0, v1}, Lkb0;->e(I)V

    .line 858
    .line 859
    .line 860
    goto :goto_18

    .line 861
    :cond_1d
    iget v2, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->N:I

    .line 862
    .line 863
    if-ne v2, v3, :cond_1e

    .line 864
    .line 865
    iget v0, v0, Lkb0;->b:I

    .line 866
    .line 867
    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->Q(I)V

    .line 868
    .line 869
    .line 870
    :cond_1e
    :goto_18
    return-void

    .line 871
    :pswitch_16
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 872
    .line 873
    check-cast v0, Les4;

    .line 874
    .line 875
    iget-object v2, v0, Les4;->c:Lsa2;

    .line 876
    .line 877
    iget-object v3, v0, Les4;->a:Ltu;

    .line 878
    .line 879
    iget-boolean v4, v0, Les4;->o:Z

    .line 880
    .line 881
    if-nez v4, :cond_1f

    .line 882
    .line 883
    goto/16 :goto_1a

    .line 884
    .line 885
    :cond_1f
    iget-boolean v4, v0, Les4;->m:Z

    .line 886
    .line 887
    if-eqz v4, :cond_20

    .line 888
    .line 889
    iput-boolean v5, v0, Les4;->m:Z

    .line 890
    .line 891
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 892
    .line 893
    .line 894
    move-result-wide v6

    .line 895
    iput-wide v6, v3, Ltu;->e:J

    .line 896
    .line 897
    const-wide/16 v8, -0x1

    .line 898
    .line 899
    iput-wide v8, v3, Ltu;->g:J

    .line 900
    .line 901
    iput-wide v6, v3, Ltu;->f:J

    .line 902
    .line 903
    const/high16 v4, 0x3f000000    # 0.5f

    .line 904
    .line 905
    iput v4, v3, Ltu;->h:F

    .line 906
    .line 907
    :cond_20
    iget-wide v6, v3, Ltu;->g:J

    .line 908
    .line 909
    const-wide/16 v8, 0x0

    .line 910
    .line 911
    cmp-long v4, v6, v8

    .line 912
    .line 913
    if-lez v4, :cond_21

    .line 914
    .line 915
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 916
    .line 917
    .line 918
    move-result-wide v6

    .line 919
    iget-wide v10, v3, Ltu;->g:J

    .line 920
    .line 921
    iget v4, v3, Ltu;->i:I

    .line 922
    .line 923
    int-to-long v12, v4

    .line 924
    add-long/2addr v10, v12

    .line 925
    cmp-long v4, v6, v10

    .line 926
    .line 927
    if-lez v4, :cond_21

    .line 928
    .line 929
    goto :goto_19

    .line 930
    :cond_21
    invoke-virtual {v0}, Les4;->e()Z

    .line 931
    .line 932
    .line 933
    move-result v4

    .line 934
    if-nez v4, :cond_22

    .line 935
    .line 936
    :goto_19
    iput-boolean v5, v0, Les4;->o:Z

    .line 937
    .line 938
    goto :goto_1a

    .line 939
    :cond_22
    iget-boolean v4, v0, Les4;->n:Z

    .line 940
    .line 941
    if-eqz v4, :cond_23

    .line 942
    .line 943
    iput-boolean v5, v0, Les4;->n:Z

    .line 944
    .line 945
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 946
    .line 947
    .line 948
    move-result-wide v10

    .line 949
    const/16 v16, 0x0

    .line 950
    .line 951
    const/16 v17, 0x0

    .line 952
    .line 953
    const/4 v14, 0x3

    .line 954
    const/4 v15, 0x0

    .line 955
    move-wide v12, v10

    .line 956
    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 957
    .line 958
    .line 959
    move-result-object v4

    .line 960
    invoke-virtual {v2, v4}, Lsa2;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 961
    .line 962
    .line 963
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 964
    .line 965
    .line 966
    :cond_23
    iget-wide v4, v3, Ltu;->f:J

    .line 967
    .line 968
    cmp-long v4, v4, v8

    .line 969
    .line 970
    if-eqz v4, :cond_24

    .line 971
    .line 972
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 973
    .line 974
    .line 975
    move-result-wide v4

    .line 976
    invoke-virtual {v3, v4, v5}, Ltu;->a(J)F

    .line 977
    .line 978
    .line 979
    move-result v6

    .line 980
    const/high16 v7, -0x3f800000    # -4.0f

    .line 981
    .line 982
    mul-float/2addr v7, v6

    .line 983
    mul-float/2addr v7, v6

    .line 984
    const/high16 v8, 0x40800000    # 4.0f

    .line 985
    .line 986
    mul-float/2addr v6, v8

    .line 987
    add-float/2addr v6, v7

    .line 988
    iget-wide v7, v3, Ltu;->f:J

    .line 989
    .line 990
    sub-long v7, v4, v7

    .line 991
    .line 992
    iput-wide v4, v3, Ltu;->f:J

    .line 993
    .line 994
    long-to-float v4, v7

    .line 995
    mul-float/2addr v4, v6

    .line 996
    iget v3, v3, Ltu;->d:F

    .line 997
    .line 998
    mul-float/2addr v4, v3

    .line 999
    float-to-int v3, v4

    .line 1000
    iget-object v0, v0, Les4;->q:Lsa2;

    .line 1001
    .line 1002
    invoke-virtual {v0, v3}, Landroid/widget/AbsListView;->scrollListBy(I)V

    .line 1003
    .line 1004
    .line 1005
    sget-object v0, Lqo9;->a:Ljava/util/WeakHashMap;

    .line 1006
    .line 1007
    invoke-virtual {v2, v1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1008
    .line 1009
    .line 1010
    goto :goto_1a

    .line 1011
    :cond_24
    const-string v0, "Cannot compute scroll delta before calling start()"

    .line 1012
    .line 1013
    invoke-static {v0}, Ljn2;->i(Ljava/lang/String;)V

    .line 1014
    .line 1015
    .line 1016
    :goto_1a
    return-void

    .line 1017
    :pswitch_17
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1018
    .line 1019
    move-object v2, v0

    .line 1020
    check-cast v2, Ltd;

    .line 1021
    .line 1022
    monitor-enter v2

    .line 1023
    :try_start_d
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1024
    .line 1025
    check-cast v0, Ltd;

    .line 1026
    .line 1027
    iput-boolean v5, v0, Ltd;->d:Z

    .line 1028
    .line 1029
    iget-object v3, v0, Ltd;->b:Lcom/facebook/common/time/RealtimeSinceBootClock;

    .line 1030
    .line 1031
    invoke-interface {v3}, Lsj5;->now()J

    .line 1032
    .line 1033
    .line 1034
    move-result-wide v3

    .line 1035
    iget-wide v7, v0, Ltd;->e:J
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 1036
    .line 1037
    sub-long/2addr v3, v7

    .line 1038
    const-wide/16 v7, 0x7d0

    .line 1039
    .line 1040
    cmp-long v0, v3, v7

    .line 1041
    .line 1042
    if-lez v0, :cond_25

    .line 1043
    .line 1044
    move v5, v6

    .line 1045
    :cond_25
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1046
    .line 1047
    check-cast v0, Ltd;

    .line 1048
    .line 1049
    if-eqz v5, :cond_27

    .line 1050
    .line 1051
    :try_start_e
    iget-object v0, v0, Ltd;->f:Lg80;

    .line 1052
    .line 1053
    iget-boolean v1, v0, Lg80;->e:Z

    .line 1054
    .line 1055
    if-eqz v1, :cond_26

    .line 1056
    .line 1057
    iget-object v0, v0, Lg80;->f:Lu80;

    .line 1058
    .line 1059
    if-eqz v0, :cond_28

    .line 1060
    .line 1061
    invoke-interface {v0}, Lu80;->onStop()V

    .line 1062
    .line 1063
    .line 1064
    goto :goto_1b

    .line 1065
    :cond_26
    invoke-virtual {v0}, Lg80;->a()V

    .line 1066
    .line 1067
    .line 1068
    goto :goto_1b

    .line 1069
    :catchall_6
    move-exception v0

    .line 1070
    goto :goto_1c

    .line 1071
    :cond_27
    invoke-virtual {v0}, Ltd;->e()V

    .line 1072
    .line 1073
    .line 1074
    :cond_28
    :goto_1b
    monitor-exit v2

    .line 1075
    return-void

    .line 1076
    :goto_1c
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 1077
    throw v0

    .line 1078
    :pswitch_18
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1079
    .line 1080
    check-cast v0, Ldd;

    .line 1081
    .line 1082
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    .line 1083
    .line 1084
    .line 1085
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 1086
    .line 1087
    .line 1088
    return-void

    .line 1089
    :pswitch_19
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1090
    .line 1091
    check-cast v0, Lrb;

    .line 1092
    .line 1093
    iget-boolean v1, v0, Lrb;->b:Z

    .line 1094
    .line 1095
    if-nez v1, :cond_29

    .line 1096
    .line 1097
    goto :goto_1d

    .line 1098
    :cond_29
    new-instance v1, Landroid/content/Intent;

    .line 1099
    .line 1100
    const-string v2, "com.amazon.tv.networkmonitor.CONNECTIVITY_CHECK"

    .line 1101
    .line 1102
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1103
    .line 1104
    .line 1105
    iget-object v2, v0, Lrb;->a:Ljava/lang/Object;

    .line 1106
    .line 1107
    check-cast v2, Landroid/content/Context;

    .line 1108
    .line 1109
    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 1110
    .line 1111
    .line 1112
    iget-object v1, v0, Lrb;->f:Ljava/lang/Object;

    .line 1113
    .line 1114
    check-cast v1, Landroid/os/Handler;

    .line 1115
    .line 1116
    iget-object v0, v0, Lrb;->e:Ljava/lang/Object;

    .line 1117
    .line 1118
    check-cast v0, Lsi7;

    .line 1119
    .line 1120
    const-wide/16 v2, 0x2710

    .line 1121
    .line 1122
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1123
    .line 1124
    .line 1125
    :goto_1d
    return-void

    .line 1126
    :pswitch_1a
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1127
    .line 1128
    check-cast v0, Lj7;

    .line 1129
    .line 1130
    :goto_1e
    iget-boolean v1, v0, Lj7;->e:Z

    .line 1131
    .line 1132
    if-nez v1, :cond_2a

    .line 1133
    .line 1134
    :try_start_f
    iget-object v1, v0, Lj7;->c:Ljava/lang/ref/ReferenceQueue;

    .line 1135
    .line 1136
    invoke-virtual {v1}, Ljava/lang/ref/ReferenceQueue;->remove()Ljava/lang/ref/Reference;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v1

    .line 1140
    check-cast v1, Li7;

    .line 1141
    .line 1142
    invoke-virtual {v0, v1}, Lj7;->b(Li7;)V
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_f} :catch_4

    .line 1143
    .line 1144
    .line 1145
    goto :goto_1e

    .line 1146
    :catch_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v1

    .line 1150
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 1151
    .line 1152
    .line 1153
    goto :goto_1e

    .line 1154
    :cond_2a
    return-void

    .line 1155
    :pswitch_1b
    const-string v0, "Timed out (timeout delayed by "

    .line 1156
    .line 1157
    iget-object v2, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1158
    .line 1159
    check-cast v2, Lska;

    .line 1160
    .line 1161
    if-nez v2, :cond_2b

    .line 1162
    .line 1163
    goto/16 :goto_23

    .line 1164
    .line 1165
    :cond_2b
    iget-object v3, v2, Lska;->h:Ldka;

    .line 1166
    .line 1167
    if-eqz v3, :cond_33

    .line 1168
    .line 1169
    iput-object v4, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1170
    .line 1171
    invoke-interface {v3}, Ljava/util/concurrent/Future;->isDone()Z

    .line 1172
    .line 1173
    .line 1174
    move-result v1

    .line 1175
    if-eqz v1, :cond_2f

    .line 1176
    .line 1177
    iget-object v0, v2, Lpha;->a:Ljava/lang/Object;

    .line 1178
    .line 1179
    if-nez v0, :cond_2e

    .line 1180
    .line 1181
    invoke-interface {v3}, Ljava/util/concurrent/Future;->isDone()Z

    .line 1182
    .line 1183
    .line 1184
    move-result v0

    .line 1185
    if-eqz v0, :cond_2c

    .line 1186
    .line 1187
    invoke-static {v3}, Lska;->g(Ldka;)Ljava/lang/Object;

    .line 1188
    .line 1189
    .line 1190
    move-result-object v0

    .line 1191
    sget-object v1, Lpha;->g:Lf4b;

    .line 1192
    .line 1193
    invoke-virtual {v1, v2, v4, v0}, Lf4b;->i(Lpha;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1194
    .line 1195
    .line 1196
    move-result v0

    .line 1197
    if-eqz v0, :cond_33

    .line 1198
    .line 1199
    invoke-static {v2}, Lska;->i(Lska;)V

    .line 1200
    .line 1201
    .line 1202
    goto/16 :goto_23

    .line 1203
    .line 1204
    :cond_2c
    new-instance v1, Ldha;

    .line 1205
    .line 1206
    invoke-direct {v1, v2, v3}, Ldha;-><init>(Lska;Ldka;)V

    .line 1207
    .line 1208
    .line 1209
    sget-object v0, Lpha;->g:Lf4b;

    .line 1210
    .line 1211
    invoke-virtual {v0, v2, v4, v1}, Lf4b;->i(Lpha;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1212
    .line 1213
    .line 1214
    move-result v0

    .line 1215
    if-eqz v0, :cond_2d

    .line 1216
    .line 1217
    :try_start_10
    sget-object v0, Loia;->a:Loia;

    .line 1218
    .line 1219
    invoke-interface {v3, v1, v0}, Ldka;->j(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 1220
    .line 1221
    .line 1222
    goto/16 :goto_23

    .line 1223
    .line 1224
    :catchall_7
    move-exception v0

    .line 1225
    :try_start_11
    new-instance v3, Lfha;

    .line 1226
    .line 1227
    invoke-direct {v3, v0}, Lfha;-><init>(Ljava/lang/Throwable;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_5
    .catch Ljava/lang/Error; {:try_start_11 .. :try_end_11} :catch_5

    .line 1228
    .line 1229
    .line 1230
    goto :goto_1f

    .line 1231
    :catch_5
    sget-object v3, Lfha;->b:Lfha;

    .line 1232
    .line 1233
    :goto_1f
    sget-object v0, Lpha;->g:Lf4b;

    .line 1234
    .line 1235
    invoke-virtual {v0, v2, v1, v3}, Lf4b;->i(Lpha;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1236
    .line 1237
    .line 1238
    goto/16 :goto_23

    .line 1239
    .line 1240
    :cond_2d
    iget-object v0, v2, Lpha;->a:Ljava/lang/Object;

    .line 1241
    .line 1242
    :cond_2e
    instance-of v1, v0, Lcha;

    .line 1243
    .line 1244
    if-eqz v1, :cond_33

    .line 1245
    .line 1246
    check-cast v0, Lcha;

    .line 1247
    .line 1248
    iget-boolean v0, v0, Lcha;->a:Z

    .line 1249
    .line 1250
    invoke-interface {v3, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1251
    .line 1252
    .line 1253
    goto/16 :goto_23

    .line 1254
    .line 1255
    :cond_2f
    :try_start_12
    iget-object v1, v2, Lska;->i:Ljava/util/concurrent/ScheduledFuture;

    .line 1256
    .line 1257
    iput-object v4, v2, Lska;->i:Ljava/util/concurrent/ScheduledFuture;

    .line 1258
    .line 1259
    const-string v5, "Timed out"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 1260
    .line 1261
    if-eqz v1, :cond_30

    .line 1262
    .line 1263
    :try_start_13
    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 1264
    .line 1265
    invoke-interface {v1, v7}, Ljava/util/concurrent/Delayed;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    .line 1266
    .line 1267
    .line 1268
    move-result-wide v7

    .line 1269
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    .line 1270
    .line 1271
    .line 1272
    move-result-wide v7

    .line 1273
    const-wide/16 v9, 0xa

    .line 1274
    .line 1275
    cmp-long v1, v7, v9

    .line 1276
    .line 1277
    if-lez v1, :cond_30

    .line 1278
    .line 1279
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1280
    .line 1281
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1282
    .line 1283
    .line 1284
    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1285
    .line 1286
    .line 1287
    const-string v0, " ms after scheduled time)"

    .line 1288
    .line 1289
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1290
    .line 1291
    .line 1292
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1293
    .line 1294
    .line 1295
    move-result-object v5

    .line 1296
    goto :goto_20

    .line 1297
    :catchall_8
    move-exception v0

    .line 1298
    goto :goto_21

    .line 1299
    :cond_30
    :goto_20
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 1300
    .line 1301
    .line 1302
    move-result-object v0

    .line 1303
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1304
    .line 1305
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1306
    .line 1307
    .line 1308
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1309
    .line 1310
    .line 1311
    const-string v7, ": "

    .line 1312
    .line 1313
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1314
    .line 1315
    .line 1316
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1317
    .line 1318
    .line 1319
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    .line 1323
    :try_start_14
    new-instance v1, Lnka;

    .line 1324
    .line 1325
    invoke-direct {v1, v0}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    .line 1326
    .line 1327
    .line 1328
    new-instance v0, Lfha;

    .line 1329
    .line 1330
    invoke-direct {v0, v1}, Lfha;-><init>(Ljava/lang/Throwable;)V

    .line 1331
    .line 1332
    .line 1333
    sget-object v1, Lpha;->g:Lf4b;

    .line 1334
    .line 1335
    invoke-virtual {v1, v2, v4, v0}, Lf4b;->i(Lpha;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1336
    .line 1337
    .line 1338
    move-result v0

    .line 1339
    if-eqz v0, :cond_31

    .line 1340
    .line 1341
    invoke-static {v2}, Lska;->i(Lska;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    .line 1342
    .line 1343
    .line 1344
    :cond_31
    invoke-interface {v3, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1345
    .line 1346
    .line 1347
    goto :goto_23

    .line 1348
    :catchall_9
    move-exception v0

    .line 1349
    goto :goto_22

    .line 1350
    :goto_21
    :try_start_15
    new-instance v1, Lnka;

    .line 1351
    .line 1352
    invoke-direct {v1, v5}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    .line 1353
    .line 1354
    .line 1355
    new-instance v5, Lfha;

    .line 1356
    .line 1357
    invoke-direct {v5, v1}, Lfha;-><init>(Ljava/lang/Throwable;)V

    .line 1358
    .line 1359
    .line 1360
    sget-object v1, Lpha;->g:Lf4b;

    .line 1361
    .line 1362
    invoke-virtual {v1, v2, v4, v5}, Lf4b;->i(Lpha;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1363
    .line 1364
    .line 1365
    move-result v1

    .line 1366
    if-eqz v1, :cond_32

    .line 1367
    .line 1368
    invoke-static {v2}, Lska;->i(Lska;)V

    .line 1369
    .line 1370
    .line 1371
    :cond_32
    throw v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    .line 1372
    :goto_22
    invoke-interface {v3, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1373
    .line 1374
    .line 1375
    throw v0

    .line 1376
    :cond_33
    :goto_23
    return-void

    .line 1377
    :pswitch_1c
    iget-object v0, v1, Lsi7;->b:Ljava/lang/Object;

    .line 1378
    .line 1379
    check-cast v0, Lui7;

    .line 1380
    .line 1381
    iget-object v1, v0, Lui7;->lifecycle:Lhp4;

    .line 1382
    .line 1383
    invoke-interface {v1, v0}, Lhp4;->i(Lvp4;)V

    .line 1384
    .line 1385
    .line 1386
    return-void

    .line 1387
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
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
