.class final Lde/telekom/epub/ui/game2048/Game2048Engine;
.super Ljava/lang/Object;
.source "Game2048Engine.java"


# static fields
.field static final CELLS:I = 0x10

.field static final DOWN:I = 0x2

.field static final LEFT:I = 0x3

.field static final RIGHT:I = 0x1

.field static final SIZE:I = 0x4

.field static final UP:I = 0x0

.field static final WIN_VALUE:I = 0x800


# instance fields
.field final board:[I

.field private final random:Ljava/util/Random;

.field score:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    .line 18
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->random:Ljava/util/Random;

    return-void
.end method

.method static isValidBoard([I)Z
    .registers 5

    .line 156
    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    array-length v1, p0

    const/16 v2, 0x10

    if-eq v1, v2, :cond_9

    goto :goto_1a

    .line 157
    :cond_9
    const/4 v1, 0x0

    :goto_a
    if-ge v1, v2, :cond_18

    .line 158
    aget v3, p0, v1

    invoke-static {v3}, Lde/telekom/epub/ui/game2048/Game2048Engine;->isValidTile(I)Z

    move-result v3

    if-nez v3, :cond_15

    return v0

    .line 157
    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 160
    :cond_18
    const/4 p0, 0x1

    return p0

    .line 156
    :cond_1a
    :goto_1a
    return v0
.end method

.method static isValidTile(I)Z
    .registers 4

    .line 150
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 151
    :cond_4
    const/4 v1, 0x0

    if-ltz p0, :cond_14

    const/high16 v2, 0x100000

    if-le p0, v2, :cond_c

    goto :goto_14

    .line 152
    :cond_c
    add-int/lit8 v2, p0, -0x1

    and-int/2addr p0, v2

    if-nez p0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0

    .line 151
    :cond_14
    :goto_14
    return v1
.end method

.method private setValueAt(IIII)V
    .registers 5

    .line 109
    packed-switch p1, :pswitch_data_2a

    goto :goto_28

    .line 111
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    aput p4, p1, p2

    .line 112
    goto :goto_28

    .line 120
    :pswitch_c
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    rsub-int/lit8 p3, p3, 0x3

    mul-int/lit8 p3, p3, 0x4

    add-int/2addr p3, p2

    aput p4, p1, p3

    .line 121
    goto :goto_28

    .line 114
    :pswitch_16
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p2, p2, 0x4

    rsub-int/lit8 p3, p3, 0x3

    add-int/2addr p2, p3

    aput p4, p1, p2

    .line 115
    goto :goto_28

    .line 117
    :pswitch_20
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p3, p3, 0x4

    add-int/2addr p3, p2

    aput p4, p1, p3

    .line 118
    nop

    .line 125
    :goto_28
    return-void

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_20
        :pswitch_16
        :pswitch_c
        :pswitch_4
    .end packed-switch
.end method

.method private valueAt(III)I
    .registers 4

    .line 94
    packed-switch p1, :pswitch_data_2a

    .line 104
    const/4 p1, 0x0

    return p1

    .line 96
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    aget p1, p1, p2

    return p1

    .line 102
    :pswitch_d
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    rsub-int/lit8 p3, p3, 0x3

    mul-int/lit8 p3, p3, 0x4

    add-int/2addr p3, p2

    aget p1, p1, p3

    return p1

    .line 98
    :pswitch_17
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p2, p2, 0x4

    rsub-int/lit8 p3, p3, 0x3

    add-int/2addr p2, p3

    aget p1, p1, p2

    return p1

    .line 100
    :pswitch_21
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 p3, p3, 0x4

    add-int/2addr p3, p2

    aget p1, p1, p3

    return p1

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_21
        :pswitch_17
        :pswitch_d
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method canMove()Z
    .registers 10

    .line 128
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x10

    const/4 v3, 0x1

    if-ge v1, v2, :cond_11

    .line 129
    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    aget v2, v2, v1

    if-nez v2, :cond_e

    return v3

    .line 128
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 131
    :cond_11
    const/4 v1, 0x0

    :goto_12
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3b

    .line 132
    const/4 v4, 0x0

    :goto_16
    if-ge v4, v2, :cond_38

    .line 133
    iget-object v5, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    mul-int/lit8 v6, v1, 0x4

    add-int/2addr v6, v4

    aget v7, v5, v6

    .line 134
    add-int/lit8 v8, v4, 0x1

    if-ge v8, v2, :cond_2a

    add-int/lit8 v6, v6, 0x1

    aget v6, v5, v6

    if-ne v6, v7, :cond_2a

    return v3

    .line 135
    :cond_2a
    add-int/lit8 v6, v1, 0x1

    if-ge v6, v2, :cond_36

    mul-int/lit8 v6, v6, 0x4

    add-int/2addr v6, v4

    aget v4, v5, v6

    if-ne v4, v7, :cond_36

    return v3

    .line 132
    :cond_36
    move v4, v8

    goto :goto_16

    .line 131
    :cond_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 138
    :cond_3b
    return v0
.end method

.method load([II)V
    .registers 8

    .line 28
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 29
    if-eqz p1, :cond_1b

    .line 30
    const/16 v0, 0x10

    array-length v2, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 31
    const/4 v2, 0x0

    :goto_10
    if-ge v2, v0, :cond_1b

    iget-object v3, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    aget v4, p1, v2

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 33
    :cond_1b
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    .line 34
    return-void
.end method

.method maxTile()I
    .registers 4

    .line 142
    nop

    .line 143
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0x10

    if-ge v0, v2, :cond_11

    .line 144
    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    aget v2, v2, v0

    if-le v2, v1, :cond_e

    move v1, v2

    .line 143
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 146
    :cond_11
    return v1
.end method

.method move(I[I)Z
    .registers 16

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-static {v0, v2, p2, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    nop

    .line 58
    const/4 v0, 0x4

    new-array v1, v0, [I

    .line 59
    new-array v3, v0, [I

    .line 60
    new-array v4, v0, [Z

    .line 62
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_12
    const/4 v7, 0x1

    if-ge v5, v0, :cond_5b

    .line 63
    const/4 v8, 0x0

    :goto_16
    if-ge v8, v0, :cond_21

    .line 64
    invoke-direct {p0, p1, v5, v8}, Lde/telekom/epub/ui/game2048/Game2048Engine;->valueAt(III)I

    move-result v9

    aput v9, v1, v8

    .line 63
    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    .line 66
    :cond_21
    invoke-static {v3, v2}, Ljava/util/Arrays;->fill([II)V

    .line 67
    invoke-static {v4, v2}, Ljava/util/Arrays;->fill([ZZ)V

    .line 68
    nop

    .line 69
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2a
    if-ge v8, v0, :cond_4d

    .line 70
    aget v10, v1, v8

    .line 71
    if-nez v10, :cond_31

    goto :goto_4a

    .line 72
    :cond_31
    if-lez v9, :cond_45

    add-int/lit8 v11, v9, -0x1

    aget v12, v3, v11

    if-ne v12, v10, :cond_45

    aget-boolean v12, v4, v11

    if-nez v12, :cond_45

    .line 73
    mul-int/lit8 v10, v10, 0x2

    aput v10, v3, v11

    .line 74
    aput-boolean v7, v4, v11

    .line 75
    add-int/2addr v6, v10

    goto :goto_4a

    .line 77
    :cond_45
    add-int/lit8 v11, v9, 0x1

    aput v10, v3, v9

    move v9, v11

    .line 69
    :goto_4a
    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    .line 80
    :cond_4d
    const/4 v7, 0x0

    :goto_4e
    if-ge v7, v0, :cond_58

    .line 81
    aget v8, v3, v7

    invoke-direct {p0, p1, v5, v7, v8}, Lde/telekom/epub/ui/game2048/Game2048Engine;->setValueAt(IIII)V

    .line 80
    add-int/lit8 v7, v7, 0x1

    goto :goto_4e

    .line 62
    :cond_58
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 85
    :cond_5b
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    invoke-static {p2, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    .line 86
    xor-int/2addr p1, v7

    if-nez p1, :cond_65

    return v2

    .line 87
    :cond_65
    iget p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    add-int/2addr p1, v6

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    .line 88
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->spawn()V

    .line 89
    return v7
.end method

.method reset()V
    .registers 3

    .line 21
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 22
    iput v1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    .line 23
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->spawn()V

    .line 24
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->spawn()V

    .line 25
    return-void
.end method

.method spawn()V
    .registers 7

    .line 37
    nop

    .line 38
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/16 v3, 0x10

    if-ge v1, v3, :cond_13

    .line 39
    iget-object v3, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    aget v3, v3, v1

    if-nez v3, :cond_10

    add-int/lit8 v2, v2, 0x1

    .line 38
    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 41
    :cond_13
    if-nez v2, :cond_16

    return-void

    .line 42
    :cond_16
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->random:Ljava/util/Random;

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 43
    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->random:Ljava/util/Random;

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-nez v2, :cond_28

    const/4 v2, 0x4

    goto :goto_29

    :cond_28
    const/4 v2, 0x2

    .line 44
    :goto_29
    nop

    :goto_2a
    if-ge v0, v3, :cond_3d

    .line 45
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    aget v5, v4, v0

    if-eqz v5, :cond_33

    goto :goto_3a

    .line 46
    :cond_33
    if-nez v1, :cond_38

    .line 47
    aput v2, v4, v0

    .line 48
    return-void

    .line 50
    :cond_38
    add-int/lit8 v1, v1, -0x1

    .line 44
    :goto_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 52
    :cond_3d
    return-void
.end method
