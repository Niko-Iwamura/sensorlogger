.class public final Ls37;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# static fields
.field public static b:Lcom/facebook/react/bridge/ReactApplicationContext;

.field public static final c:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static e:Z

.field public static final f:Landroid/util/SparseArray;


# instance fields
.field public final a:Lsv5;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 2
    .line 3
    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 7
    .line 8
    const/4 v1, 0x5

    .line 9
    const/16 v2, 0xa

    .line 10
    .line 11
    const-wide/16 v3, 0x1388

    .line 12
    .line 13
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 14
    .line 15
    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Ls37;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 19
    .line 20
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 23
    .line 24
    .line 25
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 26
    .line 27
    const/4 v1, 0x2

    .line 28
    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 29
    .line 30
    .line 31
    sput-object v0, Ls37;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    sput-boolean v0, Ls37;->e:Z

    .line 35
    .line 36
    new-instance v0, Landroid/util/SparseArray;

    .line 37
    .line 38
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 39
    .line 40
    .line 41
    sput-object v0, Ls37;->f:Landroid/util/SparseArray;

    .line 42
    .line 43
    return-void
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

.method public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lkbb;->a:Lsv5;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-static {}, Lkbb;->b()Lrv5;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Lsv5;

    .line 13
    .line 14
    invoke-direct {v1, v0}, Lsv5;-><init>(Lrv5;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lkbb;->a:Lsv5;

    .line 18
    .line 19
    move-object v0, v1

    .line 20
    :cond_0
    iput-object v0, p0, Ls37;->a:Lsv5;

    .line 21
    .line 22
    new-instance p0, Lk93;

    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    invoke-direct {p0}, Ljava/net/CookieHandler;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object v0, v0, Lsv5;->j:Lpf1;

    .line 31
    .line 32
    check-cast v0, Lqf1;

    .line 33
    .line 34
    new-instance v1, Lva3;

    .line 35
    .line 36
    invoke-direct {v1, p0}, Lva3;-><init>(Ljava/net/CookieHandler;)V

    .line 37
    .line 38
    .line 39
    check-cast v0, Ll07;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    iput-object v1, v0, Ll07;->a:Lva3;

    .line 45
    .line 46
    sput-object p1, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 47
    .line 48
    new-instance p0, Lp37;

    .line 49
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, p0}, Lcom/facebook/react/bridge/ReactContext;->addActivityEventListener(Lcom/facebook/react/bridge/ActivityEventListener;)V

    .line 54
    .line 55
    .line 56
    return-void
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
.end method
