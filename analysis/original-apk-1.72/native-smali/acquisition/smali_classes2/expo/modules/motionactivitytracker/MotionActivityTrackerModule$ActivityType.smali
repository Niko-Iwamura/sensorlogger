.class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;
.super Ljava/lang/Enum;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ActivityType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "UNKNOWN",
        "WALKING",
        "RUNNING",
        "AUTOMOTIVE",
        "STATIONARY",
        "CYCLING",
        "TILTING",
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


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum AUTOMOTIVE:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum CYCLING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum RUNNING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum STATIONARY:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum TILTING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum UNKNOWN:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

.field public static final enum WALKING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;


# direct methods
.method private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;
    .locals 7

    .line 1
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->UNKNOWN:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 2
    .line 3
    sget-object v1, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->WALKING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 4
    .line 5
    sget-object v2, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->RUNNING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 6
    .line 7
    sget-object v3, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->AUTOMOTIVE:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 8
    .line 9
    sget-object v4, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->STATIONARY:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 10
    .line 11
    sget-object v5, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->CYCLING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 12
    .line 13
    sget-object v6, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->TILTING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 14
    .line 15
    filled-new-array/range {v0 .. v6}, [Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    return-object v0
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 2
    .line 3
    const-string v1, "UNKNOWN"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->UNKNOWN:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 10
    .line 11
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 12
    .line 13
    const-string v1, "WALKING"

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->WALKING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 20
    .line 21
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 22
    .line 23
    const-string v1, "RUNNING"

    .line 24
    .line 25
    const/4 v2, 0x2

    .line 26
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->RUNNING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 30
    .line 31
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 32
    .line 33
    const-string v1, "AUTOMOTIVE"

    .line 34
    .line 35
    const/4 v2, 0x3

    .line 36
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 37
    .line 38
    .line 39
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->AUTOMOTIVE:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 40
    .line 41
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 42
    .line 43
    const-string v1, "STATIONARY"

    .line 44
    .line 45
    const/4 v2, 0x4

    .line 46
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 47
    .line 48
    .line 49
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->STATIONARY:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 50
    .line 51
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 52
    .line 53
    const-string v1, "CYCLING"

    .line 54
    .line 55
    const/4 v2, 0x5

    .line 56
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 57
    .line 58
    .line 59
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->CYCLING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 60
    .line 61
    new-instance v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 62
    .line 63
    const-string v1, "TILTING"

    .line 64
    .line 65
    const/4 v2, 0x6

    .line 66
    invoke-direct {v0, v1, v2}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;-><init>(Ljava/lang/String;I)V

    .line 67
    .line 68
    .line 69
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->TILTING:Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 70
    .line 71
    invoke-static {}, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->$values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->$VALUES:[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 76
    .line 77
    invoke-static {v0}, Lfnb;->b([Ljava/lang/Enum;)Lij2;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    sput-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 82
    .line 83
    return-void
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

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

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

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries;"
        }
    .end annotation

    .line 1
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 2
    .line 3
    return-object v0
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
.end method

.method public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;
    .locals 1

    .line 1
    const-class v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 8
    .line 9
    return-object p0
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

.method public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;
    .locals 1

    .line 1
    sget-object v0, Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;->$VALUES:[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;

    .line 8
    .line 9
    return-object v0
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
.end method
