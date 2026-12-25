.class public final Lkx4;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# instance fields
.field public a:I

.field public final b:J

.field public c:J

.field public d:J

.field public e:J

.field public f:I

.field public g:F

.field public h:Z

.field public i:J

.field public j:I

.field public k:I

.field public l:Z

.field public m:Landroid/os/WorkSource;

.field public n:Lpna;


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    .line 62
    invoke-direct {p0, p2, p3}, Lkx4;-><init>(J)V

    .line 63
    invoke-static {p1}, Lk1b;->e(I)V

    iput p1, p0, Lkx4;->a:I

    return-void
.end method

.method public constructor <init>(J)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x66

    .line 5
    .line 6
    iput v0, p0, Lkx4;->a:I

    .line 7
    .line 8
    const-wide/16 v0, -0x1

    .line 9
    .line 10
    iput-wide v0, p0, Lkx4;->c:J

    .line 11
    .line 12
    const-wide/16 v2, 0x0

    .line 13
    .line 14
    iput-wide v2, p0, Lkx4;->d:J

    .line 15
    .line 16
    const-wide v4, 0x7fffffffffffffffL

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    iput-wide v4, p0, Lkx4;->e:J

    .line 22
    .line 23
    const v4, 0x7fffffff

    .line 24
    .line 25
    .line 26
    iput v4, p0, Lkx4;->f:I

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    iput v4, p0, Lkx4;->g:F

    .line 30
    .line 31
    const/4 v4, 0x1

    .line 32
    iput-boolean v4, p0, Lkx4;->h:Z

    .line 33
    .line 34
    iput-wide v0, p0, Lkx4;->i:J

    .line 35
    .line 36
    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lkx4;->j:I

    .line 38
    .line 39
    iput v0, p0, Lkx4;->k:I

    .line 40
    .line 41
    iput-boolean v0, p0, Lkx4;->l:Z

    .line 42
    .line 43
    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lkx4;->m:Landroid/os/WorkSource;

    .line 45
    .line 46
    iput-object v1, p0, Lkx4;->n:Lpna;

    .line 47
    .line 48
    cmp-long v1, p1, v2

    .line 49
    .line 50
    if-ltz v1, :cond_0

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    move v4, v0

    .line 54
    :goto_0
    const-string v0, "intervalMillis must be greater than or equal to 0"

    .line 55
    .line 56
    invoke-static {v0, v4}, Lxhb;->a(Ljava/lang/String;Z)V

    .line 57
    .line 58
    .line 59
    iput-wide p1, p0, Lkx4;->b:J

    .line 60
    .line 61
    return-void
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


# virtual methods
.method public final a()Lcom/google/android/gms/location/LocationRequest;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Lcom/google/android/gms/location/LocationRequest;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    iget v1, v0, Lkx4;->a:I

    .line 7
    .line 8
    iget-wide v3, v0, Lkx4;->c:J

    .line 9
    .line 10
    const-wide/16 v5, -0x1

    .line 11
    .line 12
    cmp-long v7, v3, v5

    .line 13
    .line 14
    iget-wide v8, v0, Lkx4;->b:J

    .line 15
    .line 16
    if-nez v7, :cond_0

    .line 17
    .line 18
    move-wide v3, v8

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/16 v7, 0x69

    .line 21
    .line 22
    if-ne v1, v7, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    invoke-static {v3, v4, v8, v9}, Ljava/lang/Math;->min(JJ)J

    .line 26
    .line 27
    .line 28
    move-result-wide v3

    .line 29
    :goto_0
    iget-wide v10, v0, Lkx4;->d:J

    .line 30
    .line 31
    iget-wide v12, v0, Lkx4;->b:J

    .line 32
    .line 33
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    .line 34
    .line 35
    .line 36
    move-result-wide v10

    .line 37
    move-wide v12, v5

    .line 38
    move-wide v6, v10

    .line 39
    iget-wide v10, v0, Lkx4;->e:J

    .line 40
    .line 41
    move-wide v13, v12

    .line 42
    iget v12, v0, Lkx4;->f:I

    .line 43
    .line 44
    move-wide v14, v13

    .line 45
    iget v13, v0, Lkx4;->g:F

    .line 46
    .line 47
    move-wide v15, v14

    .line 48
    iget-boolean v14, v0, Lkx4;->h:Z

    .line 49
    .line 50
    move/from16 v17, v1

    .line 51
    .line 52
    move-object v5, v2

    .line 53
    iget-wide v1, v0, Lkx4;->i:J

    .line 54
    .line 55
    cmp-long v15, v1, v15

    .line 56
    .line 57
    if-nez v15, :cond_2

    .line 58
    .line 59
    iget-wide v1, v0, Lkx4;->b:J

    .line 60
    .line 61
    :cond_2
    move-wide v15, v1

    .line 62
    iget v1, v0, Lkx4;->j:I

    .line 63
    .line 64
    iget v2, v0, Lkx4;->k:I

    .line 65
    .line 66
    move/from16 v18, v1

    .line 67
    .line 68
    iget-boolean v1, v0, Lkx4;->l:Z

    .line 69
    .line 70
    move/from16 v19, v1

    .line 71
    .line 72
    new-instance v1, Landroid/os/WorkSource;

    .line 73
    .line 74
    move/from16 v20, v2

    .line 75
    .line 76
    iget-object v2, v0, Lkx4;->m:Landroid/os/WorkSource;

    .line 77
    .line 78
    invoke-direct {v1, v2}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    .line 79
    .line 80
    .line 81
    iget-object v0, v0, Lkx4;->n:Lpna;

    .line 82
    .line 83
    move-object/from16 v21, v0

    .line 84
    .line 85
    move-object v0, v5

    .line 86
    move-wide v4, v3

    .line 87
    move-wide v2, v8

    .line 88
    const-wide v8, 0x7fffffffffffffffL

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    move/from16 v22, v20

    .line 94
    .line 95
    move-object/from16 v20, v1

    .line 96
    .line 97
    move/from16 v1, v17

    .line 98
    .line 99
    move/from16 v17, v18

    .line 100
    .line 101
    move/from16 v18, v22

    .line 102
    .line 103
    invoke-direct/range {v0 .. v21}, Lcom/google/android/gms/location/LocationRequest;-><init>(IJJJJJIFZJIIZLandroid/os/WorkSource;Lpna;)V

    .line 104
    .line 105
    .line 106
    return-object v0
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

.method public final b(J)V
    .locals 4

    .line 1
    const-wide/16 v0, -0x1

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    const-wide/16 v2, 0x0

    .line 9
    .line 10
    cmp-long v0, p1, v2

    .line 11
    .line 12
    if-ltz v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v1, 0x0

    .line 16
    :cond_1
    :goto_0
    const-string v0, "maxUpdateAgeMillis must be greater than or equal to 0, or IMPLICIT_MAX_UPDATE_AGE"

    .line 17
    .line 18
    invoke-static {v0, v1}, Lxhb;->a(Ljava/lang/String;Z)V

    .line 19
    .line 20
    .line 21
    iput-wide p1, p0, Lkx4;->i:J

    .line 22
    .line 23
    return-void
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
.end method

.method public final c(J)V
    .locals 2

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    const-string v1, "maxUpdateDelayMillis must be greater than or equal to 0"

    .line 11
    .line 12
    invoke-static {v1, v0}, Lxhb;->a(Ljava/lang/String;Z)V

    .line 13
    .line 14
    .line 15
    iput-wide p1, p0, Lkx4;->d:J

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
    .line 28
.end method

.method public final d(J)V
    .locals 4

    .line 1
    const-wide/16 v0, -0x1

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    const-wide/16 v2, 0x0

    .line 9
    .line 10
    cmp-long v0, p1, v2

    .line 11
    .line 12
    if-ltz v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v1, 0x0

    .line 16
    :cond_1
    :goto_0
    const-string v0, "minUpdateIntervalMillis must be greater than or equal to 0, or IMPLICIT_MIN_UPDATE_INTERVAL"

    .line 17
    .line 18
    invoke-static {v0, v1}, Lxhb;->a(Ljava/lang/String;Z)V

    .line 19
    .line 20
    .line 21
    iput-wide p1, p0, Lkx4;->c:J

    .line 22
    .line 23
    return-void
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
.end method
