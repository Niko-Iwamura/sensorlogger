.class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lww5;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->startActivityMonitoring(Lff1;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $continuation:Lff1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lff1;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lff1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lff1;",
            ")V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;->$continuation:Lff1;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
.method public final onFailure(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "MotionActivityTracker"

    .line 5
    .line 6
    const-string v1, "Failed to register for activity updates"

    .line 7
    .line 8
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;->$continuation:Lff1;

    .line 12
    .line 13
    sget-object p1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;->FAILED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;

    .line 14
    .line 15
    invoke-interface {p0, p1}, Lff1;->resumeWith(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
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
