.class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;
.super Lxi5;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;,
        Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;,
        Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;,
        Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;,
        Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u00002\u00020\u0001:\u0005\u001d\u001e\u001f !B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000f\u0010\u0005\u001a\u00020\u0004H\u0002\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u000f\u0010\u0008\u001a\u00020\u0007H\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\u0003J\u000f\u0010\t\u001a\u00020\u0007H\u0002\u00a2\u0006\u0004\u0008\t\u0010\u0003J\u0010\u0010\u000b\u001a\u00020\nH\u0082@\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0010\u0010\r\u001a\u00020\nH\u0082@\u00a2\u0006\u0004\u0008\r\u0010\u000cJ\u000f\u0010\u000f\u001a\u00020\u000eH\u0016\u00a2\u0006\u0004\u0008\u000f\u0010\u0010R\u0018\u0010\u0012\u001a\u0004\u0018\u00010\u00118\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\u0012\u0010\u0013R\u0016\u0010\u0015\u001a\u00020\u00148\u0002@\u0002X\u0082.\u00a2\u0006\u0006\n\u0004\u0008\u0015\u0010\u0016R\u001b\u0010\u001c\u001a\u00020\u00178BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0018\u0010\u0019\u001a\u0004\u0008\u001a\u0010\u001b\u00a8\u0006\""
    }
    d2 = {
        "Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;",
        "Lxi5;",
        "<init>",
        "()V",
        "",
        "checkPermissions",
        "()I",
        "",
        "registerReceiver",
        "unregisterReceiver",
        "Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;",
        "startActivityMonitoring",
        "(Lff1;)Ljava/lang/Object;",
        "stopActivityMonitoring",
        "Lcj5;",
        "definition",
        "()Lcj5;",
        "Landroid/content/BroadcastReceiver;",
        "receiver",
        "Landroid/content/BroadcastReceiver;",
        "Landroid/content/Context;",
        "context",
        "Landroid/content/Context;",
        "Landroid/app/PendingIntent;",
        "pendingIntent$delegate",
        "Lkotlin/Lazy;",
        "getPendingIntent",
        "()Landroid/app/PendingIntent;",
        "pendingIntent",
        "PermissionStatus",
        "TrackingStatus",
        "ActivityType",
        "TransitionType",
        "Confidence",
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
.field private context:Landroid/content/Context;

.field private final pendingIntent$delegate:Lkotlin/Lazy;

.field private receiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lxi5;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lvx4;

    .line 5
    .line 6
    const/4 v1, 0x6

    .line 7
    invoke-direct {v0, v1, p0}, Lvx4;-><init>(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    new-instance v1, Lvq8;

    .line 11
    .line 12
    invoke-direct {v1, v0}, Lvq8;-><init>(Lzd3;)V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->pendingIntent$delegate:Lkotlin/Lazy;

    .line 16
    .line 17
    return-void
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

.method public static synthetic a(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/app/PendingIntent;
    .locals 0

    .line 1
    invoke-static {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->pendingIntent_delegate$lambda$0(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/app/PendingIntent;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
    .line 6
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

.method public static final synthetic access$checkPermissions(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)I
    .locals 0

    .line 1
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->checkPermissions()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
    .line 6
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

.method public static final synthetic access$getReceiver$p(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 1
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->receiver:Landroid/content/BroadcastReceiver;

    .line 2
    .line 3
    return-object p0
    .line 4
    .line 5
    .line 6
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

.method public static final synthetic access$registerReceiver(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->registerReceiver()V

    .line 2
    .line 3
    .line 4
    return-void
    .line 5
    .line 6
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

.method public static final synthetic access$setContext$p(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 2
    .line 3
    return-void
    .line 4
    .line 5
    .line 6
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

.method public static final synthetic access$startActivityMonitoring(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Lff1;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->startActivityMonitoring(Lff1;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
    .line 6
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

.method public static final synthetic access$stopActivityMonitoring(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Lff1;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->stopActivityMonitoring(Lff1;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
    .line 6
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

.method public static final synthetic access$unregisterReceiver(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->unregisterReceiver()V

    .line 2
    .line 3
    .line 4
    return-void
    .line 5
    .line 6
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

.method private final checkPermissions()I
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const-string v0, "android.permission.ACTIVITY_RECOGNITION"

    .line 12
    .line 13
    invoke-static {p0, v0}, Loza;->a(Landroid/content/Context;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    :cond_0
    const-string p0, "context"

    .line 19
    .line 20
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    throw p0

    .line 25
    :cond_1
    const/4 p0, 0x0

    .line 26
    return p0
    .line 27
.end method

.method private final getPendingIntent()Landroid/app/PendingIntent;
    .locals 0

    .line 1
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->pendingIntent$delegate:Lkotlin/Lazy;

    .line 2
    .line 3
    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    check-cast p0, Landroid/app/PendingIntent;

    .line 11
    .line 12
    return-object p0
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

.method private static final pendingIntent_delegate$lambda$0(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/app/PendingIntent;
    .locals 4

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "com.motionactivitytracker.ACTIVITY_TRANSITION"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    const-string v3, "context"

    .line 12
    .line 13
    if-eqz v1, :cond_2

    .line 14
    .line 15
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 27
    .line 28
    if-eqz p0, :cond_1

    .line 29
    .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v2, 0x1f

    .line 33
    .line 34
    if-lt v1, v2, :cond_0

    .line 35
    .line 36
    const/high16 v1, 0xa000000

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const/high16 v1, 0x8000000

    .line 40
    .line 41
    :goto_0
    const/16 v2, 0x3e9

    .line 42
    .line 43
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    :cond_1
    invoke-static {v3}, Lg64;->r(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw v2

    .line 52
    :cond_2
    invoke-static {v3}, Lg64;->r(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v2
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
.end method

.method private final registerReceiver()V
    .locals 6

    .line 1
    iget-object v0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->receiver:Landroid/content/BroadcastReceiver;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;

    .line 7
    .line 8
    invoke-direct {v0, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->receiver:Landroid/content/BroadcastReceiver;

    .line 12
    .line 13
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 14
    .line 15
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const-string v3, "com.motionactivitytracker.ACTIVITY_TRANSITION"

    .line 19
    .line 20
    const-string v4, "context"

    .line 21
    .line 22
    const/16 v5, 0x21

    .line 23
    .line 24
    if-lt v1, v5, :cond_2

    .line 25
    .line 26
    if-eqz p0, :cond_1

    .line 27
    .line 28
    new-instance v1, Landroid/content/IntentFilter;

    .line 29
    .line 30
    invoke-direct {v1, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-static {p0, v0, v1}, Lxx4;->t(Landroid/content/Context;Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;Landroid/content/IntentFilter;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    invoke-static {v4}, Lg64;->r(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw v2

    .line 41
    :cond_2
    if-eqz p0, :cond_3

    .line 42
    .line 43
    new-instance v1, Landroid/content/IntentFilter;

    .line 44
    .line 45
    invoke-direct {v1, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_3
    invoke-static {v4}, Lg64;->r(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v2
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

.method private final startActivityMonitoring(Lff1;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lff1;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->checkPermissions()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;->UNAUTHORIZED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Les7;

    .line 11
    .line 12
    invoke-static {p1}, Lcva;->c(Lff1;)Lff1;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-direct {v0, p1}, Les7;-><init>(Lff1;)V

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 20
    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    invoke-static {p1}, Ll7;->a(Landroid/content/Context;)Lp6a;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    const-wide/16 v1, 0xbb8

    .line 28
    .line 29
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->getPendingIntent()Landroid/app/PendingIntent;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p1, v1, v2, p0}, Lp6a;->h(JLandroid/app/PendingIntent;)Liob;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance p1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$1;

    .line 38
    .line 39
    invoke-direct {p1, v0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$1;-><init>(Lff1;)V

    .line 40
    .line 41
    .line 42
    new-instance v1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0;

    .line 43
    .line 44
    invoke-direct {v1, p1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0;-><init>(Lkotlin/jvm/functions/Function1;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    sget-object p1, Lgv8;->a:Lkp3;

    .line 51
    .line 52
    invoke-virtual {p0, p1, v1}, Liob;->d(Ljava/util/concurrent/Executor;Lix5;)Liob;

    .line 53
    .line 54
    .line 55
    new-instance p1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;

    .line 56
    .line 57
    invoke-direct {p1, v0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;-><init>(Lff1;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, p1}, Liob;->j(Lww5;)Liob;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Les7;->a()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :cond_1
    const-string p0, "context"

    .line 69
    .line 70
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    const/4 p0, 0x0

    .line 74
    throw p0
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
.end method

.method private final stopActivityMonitoring(Lff1;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lff1;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->checkPermissions()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;->UNAUTHORIZED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Les7;

    .line 11
    .line 12
    invoke-static {p1}, Lcva;->c(Lff1;)Lff1;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-direct {v0, p1}, Les7;-><init>(Lff1;)V

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 20
    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    invoke-static {p1}, Ll7;->a(Landroid/content/Context;)Lp6a;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-direct {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->getPendingIntent()Landroid/app/PendingIntent;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p1, p0}, Lp6a;->g(Landroid/app/PendingIntent;)Liob;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    new-instance p1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$1;

    .line 36
    .line 37
    invoke-direct {p1, v0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$1;-><init>(Lff1;)V

    .line 38
    .line 39
    .line 40
    new-instance v1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0;

    .line 41
    .line 42
    invoke-direct {v1, p1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0;-><init>(Lkotlin/jvm/functions/Function1;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    sget-object p1, Lgv8;->a:Lkp3;

    .line 49
    .line 50
    invoke-virtual {p0, p1, v1}, Liob;->d(Ljava/util/concurrent/Executor;Lix5;)Liob;

    .line 51
    .line 52
    .line 53
    new-instance p1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$2;

    .line 54
    .line 55
    invoke-direct {p1, v0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$2;-><init>(Lff1;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1}, Liob;->j(Lww5;)Liob;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Les7;->a()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0

    .line 66
    :cond_1
    const-string p0, "context"

    .line 67
    .line 68
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const/4 p0, 0x0

    .line 72
    throw p0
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
.end method

.method private final unregisterReceiver()V
    .locals 3

    .line 1
    iget-object v0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->receiver:Landroid/content/BroadcastReceiver;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->context:Landroid/content/Context;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 11
    .line 12
    .line 13
    iput-object v2, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->receiver:Landroid/content/BroadcastReceiver;

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const-string p0, "context"

    .line 17
    .line 18
    invoke-static {p0}, Lg64;->r(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw v2

    .line 22
    :cond_1
    return-void
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
.end method


# virtual methods
.method public definition()Lcj5;
    .locals 12

    .line 1
    const-class v0, Lkotlin/Unit;

    .line 2
    .line 3
    const-class v1, Ljava/lang/String;

    .line 4
    .line 5
    const-string v2, ".ModuleDefinition"

    .line 6
    .line 7
    const-string v3, "[ExpoModulesCore] "

    .line 8
    .line 9
    const-class v4, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 10
    .line 11
    invoke-static {v2, v3, v4}, Lol0;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    .line 12
    .line 13
    .line 14
    :try_start_0
    new-instance v2, Lbj5;

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    invoke-direct {v2, p0, v3}, Lbj5;-><init>(Lxi5;Z)V

    .line 18
    .line 19
    .line 20
    iget-object v4, v2, Lbj5;->n:Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    const-string v5, "MotionActivityTracker"

    .line 23
    .line 24
    iput-object v5, v2, Lbj5;->l:Ljava/lang/String;

    .line 25
    .line 26
    sget-object v5, Lrl2;->a:Lrl2;

    .line 27
    .line 28
    new-instance v6, Lw50;

    .line 29
    .line 30
    new-instance v7, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;

    .line 31
    .line 32
    invoke-direct {v7, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 33
    .line 34
    .line 35
    invoke-direct {v6, v5, v7}, Lw50;-><init>(Lrl2;Lzd3;)V

    .line 36
    .line 37
    .line 38
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    sget-object v5, Lrl2;->b:Lrl2;

    .line 42
    .line 43
    new-instance v6, Lw50;

    .line 44
    .line 45
    new-instance v7, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnDestroy$1;

    .line 46
    .line 47
    invoke-direct {v7, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnDestroy$1;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 48
    .line 49
    .line 50
    invoke-direct {v6, v5, v7}, Lw50;-><init>(Lrl2;Lzd3;)V

    .line 51
    .line 52
    .line 53
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    sget-object v5, Lrl2;->c:Lrl2;

    .line 57
    .line 58
    new-instance v6, Lw50;

    .line 59
    .line 60
    new-instance v7, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnActivityEntersForeground$1;

    .line 61
    .line 62
    invoke-direct {v7, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnActivityEntersForeground$1;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 63
    .line 64
    .line 65
    invoke-direct {v6, v5, v7}, Lw50;-><init>(Lrl2;Lzd3;)V

    .line 66
    .line 67
    .line 68
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    new-instance v4, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$1$4;

    .line 72
    .line 73
    invoke-direct {v4, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$1$4;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 74
    .line 75
    .line 76
    iput-object v4, v2, Lcu5;->b:Lzd3;

    .line 77
    .line 78
    const-string v4, "onMotionStateChange"

    .line 79
    .line 80
    filled-new-array {v4}, [Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-virtual {v2, v4}, Lcu5;->b([Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    const-string v4, "getPermissionStatus"

    .line 88
    .line 89
    new-array v5, v3, [Lkf;

    .line 90
    .line 91
    new-instance v6, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;

    .line 92
    .line 93
    invoke-direct {v6, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 94
    .line 95
    .line 96
    new-instance v7, Len;

    .line 97
    .line 98
    const/4 v8, 0x1

    .line 99
    invoke-direct {v7, v4, v5, v6, v8}, Len;-><init>(Ljava/lang/String;[Lkf;Lkotlin/Function;I)V

    .line 100
    .line 101
    .line 102
    iget-object v5, v2, Lcu5;->f:Ljava/util/LinkedHashMap;

    .line 103
    .line 104
    invoke-interface {v5, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    const-string v4, "startTracking"

    .line 108
    .line 109
    invoke-virtual {v2, v4}, Lcu5;->a(Ljava/lang/String;)Lbn;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    new-instance v5, Lmp8;

    .line 114
    .line 115
    iget-object v6, v4, Lbn;->a:Ljava/lang/String;

    .line 116
    .line 117
    new-array v7, v3, [Lkf;

    .line 118
    .line 119
    new-instance v8, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$1;

    .line 120
    .line 121
    const/4 v9, 0x0

    .line 122
    invoke-direct {v8, v9, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$1;-><init>(Lff1;Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 123
    .line 124
    .line 125
    invoke-direct {v5, v6, v7, v8}, Lmp8;-><init>(Ljava/lang/String;[Lkf;Loe3;)V

    .line 126
    .line 127
    .line 128
    iput-object v5, v4, Lbn;->c:Lmp8;

    .line 129
    .line 130
    const-string v4, "stopTracking"

    .line 131
    .line 132
    invoke-virtual {v2, v4}, Lcu5;->a(Ljava/lang/String;)Lbn;

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    new-instance v5, Lmp8;

    .line 137
    .line 138
    iget-object v6, v4, Lbn;->a:Ljava/lang/String;

    .line 139
    .line 140
    new-array v3, v3, [Lkf;

    .line 141
    .line 142
    new-instance v7, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$2;

    .line 143
    .line 144
    invoke-direct {v7, v9, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$2;-><init>(Lff1;Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 145
    .line 146
    .line 147
    invoke-direct {v5, v6, v3, v7}, Lmp8;-><init>(Ljava/lang/String;[Lkf;Loe3;)V

    .line 148
    .line 149
    .line 150
    iput-object v5, v4, Lbn;->c:Lmp8;

    .line 151
    .line 152
    const-string v3, "simulateActivityTransition"

    .line 153
    .line 154
    iget-object v4, v2, Lcu5;->a:Lb89;

    .line 155
    .line 156
    sget-object v5, Lof;->a:Ljava/util/Map;

    .line 157
    .line 158
    new-instance v5, Lkotlin/Pair;

    .line 159
    .line 160
    sget-object v6, Lld7;->a:Lmd7;

    .line 161
    .line 162
    invoke-virtual {v6, v1}, Lmd7;->b(Ljava/lang/Class;)Lag4;

    .line 163
    .line 164
    .line 165
    move-result-object v6

    .line 166
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 167
    .line 168
    invoke-direct {v5, v6, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    sget-object v6, Lof;->a:Ljava/util/Map;

    .line 172
    .line 173
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v5

    .line 177
    check-cast v5, Lkf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 178
    .line 179
    if-eqz v5, :cond_0

    .line 180
    .line 181
    goto :goto_0

    .line 182
    :cond_0
    :try_start_1
    invoke-static {}, Lg64;->l()V

    .line 183
    .line 184
    .line 185
    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 186
    :catchall_0
    :try_start_2
    invoke-static {v1}, Lld7;->e(Ljava/lang/Class;)Lri4;

    .line 187
    .line 188
    .line 189
    move-result-object v5

    .line 190
    invoke-static {v5}, Lfda;->e(Lri4;)Lf89;

    .line 191
    .line 192
    .line 193
    move-result-object v5

    .line 194
    new-instance v6, Lkf;

    .line 195
    .line 196
    invoke-direct {v6, v5, v4}, Lkf;-><init>(Lf89;Lb89;)V

    .line 197
    .line 198
    .line 199
    move-object v5, v6

    .line 200
    :goto_0
    sget-object v6, Lof;->a:Ljava/util/Map;

    .line 201
    .line 202
    new-instance v6, Lkotlin/Pair;

    .line 203
    .line 204
    sget-object v7, Lld7;->a:Lmd7;

    .line 205
    .line 206
    invoke-virtual {v7, v1}, Lmd7;->b(Ljava/lang/Class;)Lag4;

    .line 207
    .line 208
    .line 209
    move-result-object v7

    .line 210
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 211
    .line 212
    invoke-direct {v6, v7, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    sget-object v7, Lof;->a:Ljava/util/Map;

    .line 216
    .line 217
    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    move-result-object v6

    .line 221
    check-cast v6, Lkf;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 222
    .line 223
    if-eqz v6, :cond_1

    .line 224
    .line 225
    goto :goto_1

    .line 226
    :cond_1
    :try_start_3
    invoke-static {}, Lg64;->l()V

    .line 227
    .line 228
    .line 229
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 230
    :catchall_1
    :try_start_4
    invoke-static {v1}, Lld7;->e(Ljava/lang/Class;)Lri4;

    .line 231
    .line 232
    .line 233
    move-result-object v6

    .line 234
    invoke-static {v6}, Lfda;->e(Lri4;)Lf89;

    .line 235
    .line 236
    .line 237
    move-result-object v6

    .line 238
    new-instance v7, Lkf;

    .line 239
    .line 240
    invoke-direct {v7, v6, v4}, Lkf;-><init>(Lf89;Lb89;)V

    .line 241
    .line 242
    .line 243
    move-object v6, v7

    .line 244
    :goto_1
    sget-object v7, Lof;->a:Ljava/util/Map;

    .line 245
    .line 246
    new-instance v7, Lkotlin/Pair;

    .line 247
    .line 248
    sget-object v8, Lld7;->a:Lmd7;

    .line 249
    .line 250
    invoke-virtual {v8, v1}, Lmd7;->b(Ljava/lang/Class;)Lag4;

    .line 251
    .line 252
    .line 253
    move-result-object v8

    .line 254
    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 255
    .line 256
    invoke-direct {v7, v8, v10}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    sget-object v8, Lof;->a:Ljava/util/Map;

    .line 260
    .line 261
    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v7

    .line 265
    check-cast v7, Lkf;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 266
    .line 267
    if-eqz v7, :cond_2

    .line 268
    .line 269
    goto :goto_2

    .line 270
    :cond_2
    :try_start_5
    invoke-static {}, Lg64;->l()V

    .line 271
    .line 272
    .line 273
    throw v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 274
    :catchall_2
    :try_start_6
    invoke-static {v1}, Lld7;->e(Ljava/lang/Class;)Lri4;

    .line 275
    .line 276
    .line 277
    move-result-object v7

    .line 278
    invoke-static {v7}, Lfda;->e(Lri4;)Lf89;

    .line 279
    .line 280
    .line 281
    move-result-object v7

    .line 282
    new-instance v8, Lkf;

    .line 283
    .line 284
    invoke-direct {v8, v7, v4}, Lkf;-><init>(Lf89;Lb89;)V

    .line 285
    .line 286
    .line 287
    move-object v7, v8

    .line 288
    :goto_2
    sget-object v8, Lof;->a:Ljava/util/Map;

    .line 289
    .line 290
    new-instance v8, Lkotlin/Pair;

    .line 291
    .line 292
    sget-object v10, Lld7;->a:Lmd7;

    .line 293
    .line 294
    invoke-virtual {v10, v1}, Lmd7;->b(Ljava/lang/Class;)Lag4;

    .line 295
    .line 296
    .line 297
    move-result-object v10

    .line 298
    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 299
    .line 300
    invoke-direct {v8, v10, v11}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 301
    .line 302
    .line 303
    sget-object v10, Lof;->a:Ljava/util/Map;

    .line 304
    .line 305
    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v8

    .line 309
    check-cast v8, Lkf;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 310
    .line 311
    if-eqz v8, :cond_3

    .line 312
    .line 313
    goto :goto_3

    .line 314
    :cond_3
    :try_start_7
    invoke-static {}, Lg64;->l()V

    .line 315
    .line 316
    .line 317
    throw v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 318
    :catchall_3
    :try_start_8
    invoke-static {v1}, Lld7;->e(Ljava/lang/Class;)Lri4;

    .line 319
    .line 320
    .line 321
    move-result-object v1

    .line 322
    invoke-static {v1}, Lfda;->e(Lri4;)Lf89;

    .line 323
    .line 324
    .line 325
    move-result-object v1

    .line 326
    new-instance v8, Lkf;

    .line 327
    .line 328
    invoke-direct {v8, v1, v4}, Lkf;-><init>(Lf89;Lb89;)V

    .line 329
    .line 330
    .line 331
    :goto_3
    filled-new-array {v5, v6, v7, v8}, [Lkf;

    .line 332
    .line 333
    .line 334
    move-result-object v1

    .line 335
    sget-object v4, Lrl7;->a:Ljava/util/LinkedHashMap;

    .line 336
    .line 337
    invoke-virtual {v4, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    move-result-object v5

    .line 341
    check-cast v5, Lpl7;

    .line 342
    .line 343
    if-eqz v5, :cond_4

    .line 344
    .line 345
    goto :goto_4

    .line 346
    :cond_4
    invoke-static {v0}, Ltlb;->b(Ljava/lang/Class;)Ls84;

    .line 347
    .line 348
    .line 349
    move-result-object v5

    .line 350
    if-eqz v5, :cond_5

    .line 351
    .line 352
    new-instance v6, Lpl7;

    .line 353
    .line 354
    invoke-direct {v6, v5}, Lpl7;-><init>(Ls84;)V

    .line 355
    .line 356
    .line 357
    invoke-interface {v4, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-object v5, v6

    .line 361
    :goto_4
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$5;

    .line 362
    .line 363
    invoke-direct {v0, p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$5;-><init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 364
    .line 365
    .line 366
    new-instance p0, Lfq8;

    .line 367
    .line 368
    invoke-direct {p0, v3, v1, v5, v0}, Lfq8;-><init>(Ljava/lang/String;[Lkf;Lpl7;Lkotlin/jvm/functions/Function1;)V

    .line 369
    .line 370
    .line 371
    iget-object v0, v2, Lcu5;->d:Ljava/util/LinkedHashMap;

    .line 372
    .line 373
    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    invoke-virtual {v2}, Lbj5;->k()Lcj5;

    .line 377
    .line 378
    .line 379
    move-result-object p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 380
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 381
    .line 382
    .line 383
    return-object p0

    .line 384
    :cond_5
    :try_start_9
    invoke-static {}, Lg64;->l()V

    .line 385
    .line 386
    .line 387
    throw v9
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 388
    :catchall_4
    move-exception p0

    .line 389
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 390
    .line 391
    .line 392
    throw p0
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
