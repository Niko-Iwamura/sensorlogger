.class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->registerReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "expo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
        "react-native-motion-activity-tracker_release"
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
.field final synthetic this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;


# direct methods
.method public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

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
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    const-string p1, "com.google.android.location.internal.EXTRA_ACTIVITY_RESULT"

    .line 8
    .line 9
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-static {p2}, Lcom/google/android/gms/location/ActivityRecognitionResult;->G(Landroid/content/Intent;)Ljava/util/ArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    if-eqz p1, :cond_a

    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    if-nez p1, :cond_a

    .line 27
    .line 28
    :goto_0
    invoke-static {p2}, Lcom/google/android/gms/location/ActivityRecognitionResult;->E(Landroid/content/Intent;)Lcom/google/android/gms/location/ActivityRecognitionResult;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    iget-object p2, p1, Lcom/google/android/gms/location/ActivityRecognitionResult;->a:Ljava/util/ArrayList;

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    check-cast p2, Lj12;

    .line 43
    .line 44
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p2}, Lj12;->E()I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-eqz v0, :cond_7

    .line 52
    .line 53
    const/4 v1, 0x1

    .line 54
    if-eq v0, v1, :cond_6

    .line 55
    .line 56
    const/4 v1, 0x2

    .line 57
    if-eq v0, v1, :cond_5

    .line 58
    .line 59
    const/4 v1, 0x3

    .line 60
    if-eq v0, v1, :cond_4

    .line 61
    .line 62
    const/4 v1, 0x5

    .line 63
    if-eq v0, v1, :cond_3

    .line 64
    .line 65
    const/4 v1, 0x7

    .line 66
    if-eq v0, v1, :cond_2

    .line 67
    .line 68
    const/16 v1, 0x8

    .line 69
    .line 70
    if-eq v0, v1, :cond_1

    .line 71
    .line 72
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->UNKNOWN:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_1
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->RUNNING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_2
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->WALKING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_3
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->TILTING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_4
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->STATIONARY:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_5
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->WALKING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_6
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->CYCLING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_7
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->AUTOMOTIVE:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 94
    .line 95
    :goto_1
    iget p2, p2, Lj12;->b:I

    .line 96
    .line 97
    const/16 v1, 0x50

    .line 98
    .line 99
    if-lt p2, v1, :cond_8

    .line 100
    .line 101
    sget-object p2, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;->HIGH:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;

    .line 102
    .line 103
    goto :goto_2

    .line 104
    :cond_8
    const/16 v1, 0x3c

    .line 105
    .line 106
    if-lt p2, v1, :cond_9

    .line 107
    .line 108
    sget-object p2, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;->MEDIUM:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;

    .line 109
    .line 110
    goto :goto_2

    .line 111
    :cond_9
    sget-object p2, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;->LOW:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;

    .line 112
    .line 113
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 118
    .line 119
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    new-instance v1, Lkotlin/Pair;

    .line 127
    .line 128
    const-string v2, "state"

    .line 129
    .line 130
    invoke-direct {v1, v2, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;->ENTER:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;

    .line 134
    .line 135
    new-instance v2, Lkotlin/Pair;

    .line 136
    .line 137
    const-string v3, "transitionType"

    .line 138
    .line 139
    invoke-direct {v2, v3, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    .line 143
    .line 144
    .line 145
    move-result p2

    .line 146
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 147
    .line 148
    .line 149
    move-result-object p2

    .line 150
    new-instance v0, Lkotlin/Pair;

    .line 151
    .line 152
    const-string v3, "confidence"

    .line 153
    .line 154
    invoke-direct {v0, v3, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 155
    .line 156
    .line 157
    iget-wide p1, p1, Lcom/google/android/gms/location/ActivityRecognitionResult;->b:J

    .line 158
    .line 159
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    new-instance p2, Lkotlin/Pair;

    .line 164
    .line 165
    const-string v3, "timestamp"

    .line 166
    .line 167
    invoke-direct {p2, v3, p1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    filled-new-array {v1, v2, v0, p2}, [Lkotlin/Pair;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    invoke-static {p1}, Lz35;->A([Lkotlin/Pair;)Ljava/util/Map;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 179
    .line 180
    const-string p2, "onMotionStateChange"

    .line 181
    .line 182
    invoke-virtual {p0, p2, p1}, Lxi5;->sendEvent(Ljava/lang/String;Ljava/util/Map;)V

    .line 183
    .line 184
    .line 185
    :cond_a
    return-void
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
