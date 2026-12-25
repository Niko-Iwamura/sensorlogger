.class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"

# interfaces
.implements Lzd3;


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
        "Lzd3;"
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
    iput-object p1, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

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
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 1
    iget-object v0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 2
    .line 3
    invoke-virtual {v0}, Lxi5;->getAppContext()Lnj;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget-object v1, v1, Lnj;->b:Lf15;

    .line 8
    .line 9
    invoke-virtual {v1}, Lf15;->f()Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-static {v0, v1}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->access$setContext$p(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Landroid/content/Context;)V

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;->this$0:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;

    .line 19
    .line 20
    invoke-static {p0}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;->access$registerReceiver(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-static {}, Lv59;->b()V

    .line 25
    .line 26
    .line 27
    return-void
.end method
