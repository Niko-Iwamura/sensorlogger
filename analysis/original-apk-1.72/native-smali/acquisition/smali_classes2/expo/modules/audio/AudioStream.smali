.class public final Lexpo/modules/audio/AudioStream;
.super Lexpo/modules/kotlin/sharedobjects/SharedObject;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001\u00a8\u0006\u0002"
    }
    d2 = {
        "Lexpo/modules/audio/AudioStream;",
        "Lexpo/modules/kotlin/sharedobjects/SharedObject;",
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


# instance fields
.field public final c:Lexpo/modules/audio/AudioStreamOptions;

.field public final d:Ljava/lang/String;

.field public e:Landroid/media/AudioRecord;

.field public f:Lkf8;

.field public final g:Lye1;

.field public h:I

.field public i:I

.field public j:Z

.field public k:J

.field public l:Lct;

.field public final m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lnj;Lexpo/modules/audio/AudioStreamOptions;)V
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
    iget-object p1, p1, Lnj;->b:Lf15;

    .line 8
    .line 9
    invoke-direct {p0, p1}, Lexpo/modules/kotlin/sharedobjects/SharedObject;-><init>(Lgo7;)V

    .line 10
    .line 11
    .line 12
    iput-object p2, p0, Lexpo/modules/audio/AudioStream;->c:Lexpo/modules/audio/AudioStreamOptions;

    .line 13
    .line 14
    invoke-static {}, Lba2;->g()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iput-object p1, p0, Lexpo/modules/audio/AudioStream;->d:Ljava/lang/String;

    .line 19
    .line 20
    sget-object p1, Lq62;->a:Lfv1;

    .line 21
    .line 22
    sget-object p1, Lrt1;->a:Lrt1;

    .line 23
    .line 24
    invoke-static {p1}, Lwjb;->a(Lwg1;)Lye1;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iput-object p1, p0, Lexpo/modules/audio/AudioStream;->g:Lye1;

    .line 29
    .line 30
    new-instance p1, Ljava/lang/Object;

    .line 31
    .line 32
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lexpo/modules/audio/AudioStream;->m:Ljava/lang/Object;

    .line 36
    .line 37
    return-void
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
.method public final E0()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lexpo/modules/audio/AudioStream;->F0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lexpo/modules/audio/AudioStream;->m:Ljava/lang/Object;

    .line 5
    .line 6
    monitor-enter v0

    .line 7
    :try_start_0
    iget-object v1, p0, Lexpo/modules/audio/AudioStream;->l:Lct;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v1}, Lct;->b()Lkotlin/Pair;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    goto :goto_1

    .line 17
    :catch_0
    move-exception v1

    .line 18
    :try_start_1
    invoke-virtual {p0}, Lexpo/modules/kotlin/sharedobjects/SharedObject;->o0()Lnj;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    invoke-virtual {v2}, Lnj;->f()Llz4;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    if-eqz v2, :cond_0

    .line 29
    .line 30
    const-string v3, "AudioStream: Failed to finalise file recording during cleanup"

    .line 31
    .line 32
    sget-object v4, Lhz4;->d:Lhz4;

    .line 33
    .line 34
    invoke-virtual {v2, v4, v3, v1}, Llz4;->b(Lhz4;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    :cond_0
    :goto_0
    const/4 v1, 0x0

    .line 38
    iput-object v1, p0, Lexpo/modules/audio/AudioStream;->l:Lct;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    .line 40
    monitor-exit v0

    .line 41
    return-void

    .line 42
    :goto_1
    monitor-exit v0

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
.end method

.method public final F0()V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lexpo/modules/audio/AudioStream;->j:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, Lexpo/modules/audio/AudioStream;->j:Z

    .line 8
    .line 9
    iget-object v1, p0, Lexpo/modules/audio/AudioStream;->f:Lkf8;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Ldb4;->i(Ljava/util/concurrent/CancellationException;)V

    .line 15
    .line 16
    .line 17
    :cond_1
    iput-object v2, p0, Lexpo/modules/audio/AudioStream;->f:Lkf8;

    .line 18
    .line 19
    iget-object v1, p0, Lexpo/modules/audio/AudioStream;->e:Landroid/media/AudioRecord;

    .line 20
    .line 21
    if-eqz v1, :cond_2

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V

    .line 24
    .line 25
    .line 26
    :cond_2
    iget-object v1, p0, Lexpo/modules/audio/AudioStream;->e:Landroid/media/AudioRecord;

    .line 27
    .line 28
    if-eqz v1, :cond_3

    .line 29
    .line 30
    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V

    .line 31
    .line 32
    .line 33
    :cond_3
    iput-object v2, p0, Lexpo/modules/audio/AudioStream;->e:Landroid/media/AudioRecord;

    .line 34
    .line 35
    invoke-virtual {p0}, Lexpo/modules/kotlin/sharedobjects/SharedObject;->o0()Lnj;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    if-eqz v1, :cond_4

    .line 40
    .line 41
    iget-object v1, v1, Lnj;->h:Lye1;

    .line 42
    .line 43
    if-eqz v1, :cond_4

    .line 44
    .line 45
    new-instance v3, Lws;

    .line 46
    .line 47
    invoke-direct {v3, v0, v2, p0}, Lws;-><init>(ILff1;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    const/4 v0, 0x3

    .line 51
    invoke-static {v1, v2, v2, v3, v0}, Ll7b;->b(Lfh1;Lwg1;Lih1;Lkotlin/jvm/functions/Function2;I)Lkf8;

    .line 52
    .line 53
    .line 54
    :cond_4
    iget-object v0, p0, Lexpo/modules/audio/AudioStream;->m:Ljava/lang/Object;

    .line 55
    .line 56
    monitor-enter v0

    .line 57
    :try_start_0
    iget-object v1, p0, Lexpo/modules/audio/AudioStream;->l:Lct;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    .line 59
    if-eqz v1, :cond_6

    .line 60
    .line 61
    :try_start_1
    invoke-virtual {v1}, Lct;->b()Lkotlin/Pair;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :catchall_0
    move-exception p0

    .line 66
    goto :goto_1

    .line 67
    :catch_0
    move-exception v1

    .line 68
    :try_start_2
    invoke-virtual {p0}, Lexpo/modules/kotlin/sharedobjects/SharedObject;->o0()Lnj;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    if-eqz v3, :cond_5

    .line 73
    .line 74
    invoke-virtual {v3}, Lnj;->f()Llz4;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    if-eqz v3, :cond_5

    .line 79
    .line 80
    const-string v4, "AudioStream: failed to auto-finalize file recording on stream stop"

    .line 81
    .line 82
    sget-object v5, Lhz4;->d:Lhz4;

    .line 83
    .line 84
    invoke-virtual {v3, v5, v4, v1}, Llz4;->b(Lhz4;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    :cond_5
    :goto_0
    iput-object v2, p0, Lexpo/modules/audio/AudioStream;->l:Lct;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    .line 89
    :cond_6
    monitor-exit v0

    .line 90
    return-void

    .line 91
    :goto_1
    monitor-exit v0

    .line 92
    throw p0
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
