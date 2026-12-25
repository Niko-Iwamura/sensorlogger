.class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->definition()Lcj5;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1;"
    }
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
.field final synthetic this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;


# direct methods
.method public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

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
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 30
    check-cast p1, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;->invoke([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 5
    .line 6
    invoke-static {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->access$checkPermissions(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 p1, -0x1

    .line 11
    if-eq p0, p1, :cond_2

    .line 12
    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    const/4 p1, 0x4

    .line 16
    if-eq p0, p1, :cond_0

    .line 17
    .line 18
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;->NOT_DETERMINED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_0
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;->UNAVAILABLE:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_1
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;->AUTHORIZED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_2
    sget-object p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;->DENIED:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;

    .line 28
    .line 29
    return-object p0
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
