.class final Lde/telekom/epub/ui/manga/AniListQr;
.super Ljava/lang/Object;
.source "AniListQr.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;
    }
.end annotation


# static fields
.field private static final ALIGNMENT_CENTER:I = 0x16

.field private static final DATA_CODEWORDS:I = 0x2c

.field private static final ECC_CODEWORDS:I = 0x1a

.field private static final GF_EXP:[I

.field private static final GF_LOG:[I

.field private static final MAX_DATA_BYTES:I = 0x2a

.field private static final SIZE:I = 0x1d

.field private static final VERSION:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 21
    const/16 v0, 0x200

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/ui/manga/AniListQr;->GF_EXP:[I

    .line 22
    const/16 v0, 0x100

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/ui/manga/AniListQr;->GF_LOG:[I

    .line 25
    nop

    .line 26
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    :goto_10
    const/16 v3, 0xff

    if-ge v1, v3, :cond_26

    .line 27
    sget-object v3, Lde/telekom/epub/ui/manga/AniListQr;->GF_EXP:[I

    aput v2, v3, v1

    .line 28
    sget-object v3, Lde/telekom/epub/ui/manga/AniListQr;->GF_LOG:[I

    aput v1, v3, v2

    .line 29
    shl-int/2addr v2, v0

    .line 30
    and-int/lit16 v3, v2, 0x100

    if-eqz v3, :cond_23

    xor-int/lit16 v2, v2, 0x11d

    .line 26
    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 32
    :cond_26
    nop

    :goto_27
    sget-object v0, Lde/telekom/epub/ui/manga/AniListQr;->GF_EXP:[I

    array-length v1, v0

    if-ge v3, v1, :cond_35

    .line 33
    add-int/lit16 v1, v3, -0xff

    aget v1, v0, v1

    aput v1, v0, v3

    .line 32
    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    .line 35
    :cond_35
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    return-void
.end method

.method private static bit(II)Z
    .registers 2

    .line 338
    ushr-int/2addr p0, p1

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_6

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method private static buildDataCodewords([B)[B
    .registers 7

    .line 100
    nop

    .line 101
    new-instance v0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;-><init>(Lde/telekom/epub/ui/manga/AniListQr$1;)V

    .line 102
    const/4 v1, 0x4

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->append(II)V

    .line 103
    array-length v2, p0

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->append(II)V

    .line 104
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_13
    array-length v5, p0

    if-ge v4, v5, :cond_20

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v0, v5, v3}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->append(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 106
    :cond_20
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->length()I

    move-result p0

    rsub-int p0, p0, 0x160

    .line 107
    if-lez p0, :cond_2f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v0, v2, p0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->append(II)V

    .line 108
    :cond_2f
    :goto_2f
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->length()I

    move-result p0

    and-int/lit8 p0, p0, 0x7

    if-eqz p0, :cond_3c

    const/4 p0, 0x1

    invoke-virtual {v0, v2, p0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->append(II)V

    goto :goto_2f

    .line 110
    :cond_3c
    const/16 p0, 0x2c

    new-array v1, p0, [B

    .line 111
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->toByteArray()[B

    move-result-object v0

    .line 112
    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    nop

    .line 114
    array-length v0, v0

    const/16 v2, 0xec

    const/16 v3, 0xec

    :goto_4e
    if-ge v0, p0, :cond_5d

    .line 115
    int-to-byte v4, v3

    aput-byte v4, v1, v0

    .line 116
    if-ne v3, v2, :cond_58

    const/16 v3, 0x11

    goto :goto_5a

    :cond_58
    const/16 v3, 0xec

    .line 114
    :goto_5a
    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    .line 118
    :cond_5d
    return-object v1
.end method

.method private static copy([[Z)[[Z
    .registers 4

    .line 342
    array-length v0, p0

    new-array v0, v0, [[Z

    .line 343
    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_14

    aget-object v2, p0, v1

    invoke-virtual {v2}, [Z->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Z

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 344
    :cond_14
    return-object v0
.end method

.method private static drawAlignment([[Z[[ZII)V
    .registers 12

    .line 180
    const/4 v0, -0x2

    const/4 v1, -0x2

    :goto_2
    const/4 v2, 0x2

    if-gt v1, v2, :cond_26

    .line 181
    const/4 v3, -0x2

    :goto_6
    if-gt v3, v2, :cond_23

    .line 182
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 183
    add-int v5, p2, v3

    add-int v6, p3, v1

    const/4 v7, 0x1

    if-eq v4, v7, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v7, 0x0

    :goto_1d
    invoke-static {p0, p1, v5, v6, v7}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 181
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 180
    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 186
    :cond_26
    return-void
.end method

.method private static drawFinder([[Z[[ZII)V
    .registers 12

    .line 166
    const/4 v0, -0x4

    const/4 v1, -0x4

    :goto_2
    const/4 v2, 0x4

    if-gt v1, v2, :cond_33

    .line 167
    const/4 v3, -0x4

    :goto_6
    if-gt v3, v2, :cond_30

    .line 168
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 169
    add-int v5, p2, v3

    .line 170
    add-int v6, p3, v1

    .line 171
    if-ltz v5, :cond_2d

    const/16 v7, 0x1d

    if-ge v5, v7, :cond_2d

    if-ltz v6, :cond_2d

    if-ge v6, v7, :cond_2d

    .line 172
    const/4 v7, 0x2

    if-eq v4, v7, :cond_29

    if-eq v4, v2, :cond_29

    const/4 v4, 0x1

    goto :goto_2a

    :cond_29
    const/4 v4, 0x0

    :goto_2a
    invoke-static {p0, p1, v5, v6, v4}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 167
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 166
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 176
    :cond_33
    return-void
.end method

.method private static drawFormatBits([[Z[[ZI)V
    .registers 8

    .line 189
    nop

    .line 190
    nop

    .line 191
    const/4 v0, 0x0

    move v2, p2

    const/4 v1, 0x0

    :goto_5
    const/16 v3, 0xa

    if-ge v1, v3, :cond_13

    .line 192
    shl-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v2, v2, 0x9

    mul-int/lit16 v2, v2, 0x537

    xor-int/2addr v2, v3

    .line 191
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 194
    :cond_13
    shl-int/2addr p2, v3

    or-int/2addr p2, v2

    xor-int/lit16 p2, p2, 0x5412

    .line 196
    const/4 v1, 0x0

    :goto_18
    const/4 v2, 0x5

    const/16 v3, 0x8

    if-gt v1, v2, :cond_27

    invoke-static {p2, v1}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v2

    invoke-static {p0, p1, v3, v1, v2}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 197
    :cond_27
    const/4 v1, 0x6

    invoke-static {p2, v1}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v1

    const/4 v2, 0x7

    invoke-static {p0, p1, v3, v2, v1}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 198
    invoke-static {p2, v2}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v1

    invoke-static {p0, p1, v3, v3, v1}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 199
    invoke-static {p2, v3}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v1

    invoke-static {p0, p1, v2, v3, v1}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 200
    const/16 v1, 0x9

    :goto_40
    const/16 v2, 0xf

    if-ge v1, v2, :cond_50

    .line 201
    rsub-int/lit8 v2, v1, 0xe

    invoke-static {p2, v1}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v4

    invoke-static {p0, p1, v2, v3, v4}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 200
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    .line 204
    :cond_50
    nop

    :goto_51
    if-ge v0, v3, :cond_5f

    .line 205
    rsub-int/lit8 v1, v0, 0x1c

    invoke-static {p2, v0}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v4

    invoke-static {p0, p1, v1, v3, v4}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 204
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 207
    :cond_5f
    const/16 v0, 0x8

    :goto_61
    if-ge v0, v2, :cond_6f

    .line 208
    add-int/lit8 v1, v0, 0xe

    invoke-static {p2, v0}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v4

    invoke-static {p0, p1, v3, v1, v4}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 207
    add-int/lit8 v0, v0, 0x1

    goto :goto_61

    .line 210
    :cond_6f
    const/16 p2, 0x15

    const/4 v0, 0x1

    invoke-static {p0, p1, v3, p2, v0}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 211
    return-void
.end method

.method private static drawFunctionPatterns([[Z[[Z)V
    .registers 8

    .line 154
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x1d

    if-ge v1, v2, :cond_1c

    .line 155
    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    if-nez v2, :cond_d

    const/4 v4, 0x1

    goto :goto_e

    :cond_d
    const/4 v4, 0x0

    :goto_e
    const/4 v5, 0x6

    invoke-static {p0, p1, v5, v1, v4}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 156
    if-nez v2, :cond_15

    goto :goto_16

    :cond_15
    const/4 v3, 0x0

    :goto_16
    invoke-static {p0, p1, v1, v5, v3}, Lde/telekom/epub/ui/manga/AniListQr;->setFunction([[Z[[ZIIZ)V

    .line 154
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 158
    :cond_1c
    const/4 v0, 0x3

    invoke-static {p0, p1, v0, v0}, Lde/telekom/epub/ui/manga/AniListQr;->drawFinder([[Z[[ZII)V

    .line 159
    const/16 v1, 0x19

    invoke-static {p0, p1, v1, v0}, Lde/telekom/epub/ui/manga/AniListQr;->drawFinder([[Z[[ZII)V

    .line 160
    invoke-static {p0, p1, v0, v1}, Lde/telekom/epub/ui/manga/AniListQr;->drawFinder([[Z[[ZII)V

    .line 161
    const/16 v0, 0x16

    invoke-static {p0, p1, v0, v0}, Lde/telekom/epub/ui/manga/AniListQr;->drawAlignment([[Z[[ZII)V

    .line 162
    return-void
.end method

.method static encode(Ljava/lang/String;)[[Z
    .registers 8

    .line 44
    const/4 v0, 0x0

    if-nez p0, :cond_6

    :try_start_3
    new-array p0, v0, [B

    goto :goto_c

    :cond_6
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_d

    .line 47
    :goto_c
    goto :goto_10

    .line 45
    :catchall_d
    move-exception p0

    .line 46
    new-array p0, v0, [B

    .line 48
    :goto_10
    array-length v1, p0

    if-eqz v1, :cond_79

    .line 49
    array-length v1, p0

    const/16 v2, 0x2a

    if-gt v1, v2, :cond_71

    .line 51
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListQr;->buildDataCodewords([B)[B

    move-result-object p0

    .line 52
    const/16 v1, 0x1a

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/AniListQr;->reedSolomon([BI)[B

    move-result-object v1

    .line 53
    array-length v2, p0

    array-length v3, v1

    add-int/2addr v2, v3

    new-array v2, v2, [B

    .line 54
    array-length v3, p0

    invoke-static {p0, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    array-length p0, p0

    array-length v3, v1

    invoke-static {v1, v0, v2, p0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    const/16 p0, 0x1d

    filled-new-array {p0, p0}, [I

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    .line 58
    filled-new-array {p0, p0}, [I

    move-result-object p0

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v3, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Z

    .line 59
    invoke-static {v1, p0}, Lde/telekom/epub/ui/manga/AniListQr;->drawFunctionPatterns([[Z[[Z)V

    .line 60
    invoke-static {v1, p0, v0}, Lde/telekom/epub/ui/manga/AniListQr;->drawFormatBits([[Z[[ZI)V

    .line 62
    nop

    .line 63
    nop

    .line 64
    const/4 v3, 0x0

    const v4, 0x7fffffff

    :goto_56
    const/16 v5, 0x8

    if-ge v0, v5, :cond_70

    .line 65
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQr;->copy([[Z)[[Z

    move-result-object v5

    .line 66
    invoke-static {v5, p0, v2, v0}, Lde/telekom/epub/ui/manga/AniListQr;->placeData([[Z[[Z[BI)V

    .line 67
    invoke-static {v5, p0, v0}, Lde/telekom/epub/ui/manga/AniListQr;->drawFormatBits([[Z[[ZI)V

    .line 68
    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListQr;->penalty([[Z)I

    move-result v6

    .line 69
    if-ge v6, v4, :cond_6d

    .line 70
    nop

    .line 71
    move-object v3, v5

    move v4, v6

    .line 64
    :cond_6d
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 74
    :cond_70
    return-object v3

    .line 49
    :cond_71
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "QR text too long"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :cond_79
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "empty QR text"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_82

    :goto_81
    throw p0

    :goto_82
    goto :goto_81
.end method

.method private static gfMultiply(II)I
    .registers 4

    .line 149
    if-eqz p0, :cond_11

    if-nez p1, :cond_5

    goto :goto_11

    .line 150
    :cond_5
    sget-object v0, Lde/telekom/epub/ui/manga/AniListQr;->GF_EXP:[I

    sget-object v1, Lde/telekom/epub/ui/manga/AniListQr;->GF_LOG:[I

    aget p0, v1, p0

    aget p1, v1, p1

    add-int/2addr p0, p1

    aget p0, v0, p0

    return p0

    .line 149
    :cond_11
    :goto_11
    const/4 p0, 0x0

    return p0
.end method

.method private static maskCondition(III)Z
    .registers 5

    .line 238
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_52

    .line 247
    return v0

    .line 246
    :pswitch_6
    add-int p0, p1, p2

    rem-int/lit8 p0, p0, 0x2

    mul-int p1, p1, p2

    rem-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0

    .line 245
    :pswitch_15
    mul-int p1, p1, p2

    rem-int/lit8 p0, p1, 0x2

    rem-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_21

    const/4 v0, 0x1

    :cond_21
    return v0

    .line 244
    :pswitch_22
    mul-int p1, p1, p2

    rem-int/lit8 p0, p1, 0x2

    rem-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    if-nez p0, :cond_2c

    const/4 v0, 0x1

    :cond_2c
    return v0

    .line 243
    :pswitch_2d
    div-int/lit8 p1, p1, 0x3

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    rem-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_37

    const/4 v0, 0x1

    :cond_37
    return v0

    .line 242
    :pswitch_38
    add-int/2addr p1, p2

    rem-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_3e

    const/4 v0, 0x1

    :cond_3e
    return v0

    .line 241
    :pswitch_3f
    rem-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_44

    const/4 v0, 0x1

    :cond_44
    return v0

    .line 240
    :pswitch_45
    and-int/lit8 p0, p2, 0x1

    if-nez p0, :cond_4a

    const/4 v0, 0x1

    :cond_4a
    return v0

    .line 239
    :pswitch_4b
    add-int/2addr p1, p2

    and-int/lit8 p0, p1, 0x1

    if-nez p0, :cond_51

    const/4 v0, 0x1

    :cond_51
    return v0

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_45
        :pswitch_3f
        :pswitch_38
        :pswitch_2d
        :pswitch_22
        :pswitch_15
        :pswitch_6
    .end packed-switch
.end method

.method private static matchesFinderColumn([[ZII)Z
    .registers 7

    .line 322
    aget-object v0, p0, p2

    aget-boolean v0, v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_5a

    add-int/lit8 v3, p2, 0x1

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5a

    add-int/lit8 v3, p2, 0x2

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5a

    add-int/lit8 v3, p2, 0x3

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5a

    add-int/lit8 v3, p2, 0x4

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5a

    add-int/lit8 v3, p2, 0x5

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5a

    add-int/lit8 v3, p2, 0x6

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5a

    add-int/lit8 v3, p2, 0x7

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5a

    add-int/lit8 v3, p2, 0x8

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5a

    add-int/lit8 v3, p2, 0x9

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5a

    add-int/lit8 v3, p2, 0xa

    aget-object v3, p0, v3

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5a

    const/4 v3, 0x1

    goto :goto_5b

    :cond_5a
    const/4 v3, 0x0

    .line 325
    :goto_5b
    if-eqz v0, :cond_af

    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-nez v0, :cond_af

    add-int/lit8 v0, p2, 0x2

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_af

    add-int/lit8 v0, p2, 0x3

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_af

    add-int/lit8 v0, p2, 0x4

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_af

    add-int/lit8 v0, p2, 0x5

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-nez v0, :cond_af

    add-int/lit8 v0, p2, 0x6

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_af

    add-int/lit8 v0, p2, 0x7

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-nez v0, :cond_af

    add-int/lit8 v0, p2, 0x8

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-nez v0, :cond_af

    add-int/lit8 v0, p2, 0x9

    aget-object v0, p0, v0

    aget-boolean v0, v0, p1

    if-nez v0, :cond_af

    add-int/lit8 p2, p2, 0xa

    aget-object p0, p0, p2

    aget-boolean p0, p0, p1

    if-nez p0, :cond_af

    const/4 p0, 0x1

    goto :goto_b0

    :cond_af
    const/4 p0, 0x0

    .line 328
    :goto_b0
    if-nez v3, :cond_b4

    if-eqz p0, :cond_b5

    :cond_b4
    const/4 v1, 0x1

    :cond_b5
    return v1
.end method

.method private static matchesFinderRow([[ZII)Z
    .registers 6

    .line 312
    aget-object p0, p0, p1

    aget-boolean p1, p0, p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_46

    add-int/lit8 v2, p2, 0x1

    aget-boolean v2, p0, v2

    if-nez v2, :cond_46

    add-int/lit8 v2, p2, 0x2

    aget-boolean v2, p0, v2

    if-nez v2, :cond_46

    add-int/lit8 v2, p2, 0x3

    aget-boolean v2, p0, v2

    if-nez v2, :cond_46

    add-int/lit8 v2, p2, 0x4

    aget-boolean v2, p0, v2

    if-eqz v2, :cond_46

    add-int/lit8 v2, p2, 0x5

    aget-boolean v2, p0, v2

    if-nez v2, :cond_46

    add-int/lit8 v2, p2, 0x6

    aget-boolean v2, p0, v2

    if-eqz v2, :cond_46

    add-int/lit8 v2, p2, 0x7

    aget-boolean v2, p0, v2

    if-eqz v2, :cond_46

    add-int/lit8 v2, p2, 0x8

    aget-boolean v2, p0, v2

    if-eqz v2, :cond_46

    add-int/lit8 v2, p2, 0x9

    aget-boolean v2, p0, v2

    if-nez v2, :cond_46

    add-int/lit8 v2, p2, 0xa

    aget-boolean v2, p0, v2

    if-eqz v2, :cond_46

    const/4 v2, 0x1

    goto :goto_47

    :cond_46
    const/4 v2, 0x0

    .line 315
    :goto_47
    if-eqz p1, :cond_87

    add-int/lit8 p1, p2, 0x1

    aget-boolean p1, p0, p1

    if-nez p1, :cond_87

    add-int/lit8 p1, p2, 0x2

    aget-boolean p1, p0, p1

    if-eqz p1, :cond_87

    add-int/lit8 p1, p2, 0x3

    aget-boolean p1, p0, p1

    if-eqz p1, :cond_87

    add-int/lit8 p1, p2, 0x4

    aget-boolean p1, p0, p1

    if-eqz p1, :cond_87

    add-int/lit8 p1, p2, 0x5

    aget-boolean p1, p0, p1

    if-nez p1, :cond_87

    add-int/lit8 p1, p2, 0x6

    aget-boolean p1, p0, p1

    if-eqz p1, :cond_87

    add-int/lit8 p1, p2, 0x7

    aget-boolean p1, p0, p1

    if-nez p1, :cond_87

    add-int/lit8 p1, p2, 0x8

    aget-boolean p1, p0, p1

    if-nez p1, :cond_87

    add-int/lit8 p1, p2, 0x9

    aget-boolean p1, p0, p1

    if-nez p1, :cond_87

    add-int/lit8 p2, p2, 0xa

    aget-boolean p0, p0, p2

    if-nez p0, :cond_87

    const/4 p0, 0x1

    goto :goto_88

    :cond_87
    const/4 p0, 0x0

    .line 318
    :goto_88
    if-nez v2, :cond_8c

    if-eqz p0, :cond_8d

    :cond_8c
    const/4 v0, 0x1

    :cond_8d
    return v0
.end method

.method private static penalty([[Z)I
    .registers 12

    .line 252
    nop

    .line 254
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/4 v3, 0x5

    const/16 v4, 0x1d

    const/4 v5, 0x1

    if-ge v1, v4, :cond_2f

    .line 255
    nop

    .line 256
    const/4 v6, 0x1

    const/4 v7, 0x1

    :goto_d
    if-ge v6, v4, :cond_26

    .line 257
    aget-object v8, p0, v1

    aget-boolean v9, v8, v6

    add-int/lit8 v10, v6, -0x1

    aget-boolean v8, v8, v10

    if-ne v9, v8, :cond_1c

    .line 258
    add-int/lit8 v7, v7, 0x1

    goto :goto_23

    .line 260
    :cond_1c
    if-lt v7, v3, :cond_22

    add-int/lit8 v7, v7, 0x3

    sub-int/2addr v7, v3

    add-int/2addr v2, v7

    .line 261
    :cond_22
    const/4 v7, 0x1

    .line 256
    :goto_23
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    .line 264
    :cond_26
    if-lt v7, v3, :cond_2c

    add-int/lit8 v7, v7, 0x3

    sub-int/2addr v7, v3

    add-int/2addr v2, v7

    .line 254
    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 266
    :cond_2f
    const/4 v1, 0x0

    :goto_30
    if-ge v1, v4, :cond_59

    .line 267
    nop

    .line 268
    const/4 v6, 0x1

    const/4 v7, 0x1

    :goto_35
    if-ge v6, v4, :cond_50

    .line 269
    aget-object v8, p0, v6

    aget-boolean v8, v8, v1

    add-int/lit8 v9, v6, -0x1

    aget-object v9, p0, v9

    aget-boolean v9, v9, v1

    if-ne v8, v9, :cond_46

    .line 270
    add-int/lit8 v7, v7, 0x1

    goto :goto_4d

    .line 272
    :cond_46
    if-lt v7, v3, :cond_4c

    add-int/lit8 v7, v7, 0x3

    sub-int/2addr v7, v3

    add-int/2addr v2, v7

    .line 273
    :cond_4c
    const/4 v7, 0x1

    .line 268
    :goto_4d
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    .line 276
    :cond_50
    if-lt v7, v3, :cond_56

    add-int/lit8 v7, v7, 0x3

    sub-int/2addr v7, v3

    add-int/2addr v2, v7

    .line 266
    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 279
    :cond_59
    const/4 v1, 0x0

    :goto_5a
    const/16 v3, 0x1c

    if-ge v1, v3, :cond_7e

    .line 280
    const/4 v5, 0x0

    :goto_5f
    if-ge v5, v3, :cond_7b

    .line 281
    aget-object v6, p0, v1

    aget-boolean v7, v6, v5

    .line 282
    add-int/lit8 v8, v5, 0x1

    aget-boolean v6, v6, v8

    if-ne v7, v6, :cond_79

    add-int/lit8 v6, v1, 0x1

    aget-object v6, p0, v6

    aget-boolean v5, v6, v5

    if-ne v7, v5, :cond_79

    aget-boolean v5, v6, v8

    if-ne v7, v5, :cond_79

    .line 284
    add-int/lit8 v2, v2, 0x3

    .line 280
    :cond_79
    move v5, v8

    goto :goto_5f

    .line 279
    :cond_7b
    add-int/lit8 v1, v1, 0x1

    goto :goto_5a

    .line 289
    :cond_7e
    const/4 v1, 0x0

    :goto_7f
    const/16 v3, 0x12

    if-ge v1, v4, :cond_94

    .line 290
    const/4 v5, 0x0

    :goto_84
    if-gt v5, v3, :cond_91

    .line 291
    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/AniListQr;->matchesFinderRow([[ZII)Z

    move-result v6

    if-eqz v6, :cond_8e

    add-int/lit8 v2, v2, 0x28

    .line 290
    :cond_8e
    add-int/lit8 v5, v5, 0x1

    goto :goto_84

    .line 289
    :cond_91
    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    .line 294
    :cond_94
    const/4 v1, 0x0

    :goto_95
    if-ge v1, v4, :cond_a8

    .line 295
    const/4 v5, 0x0

    :goto_98
    if-gt v5, v3, :cond_a5

    .line 296
    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/AniListQr;->matchesFinderColumn([[ZII)Z

    move-result v6

    if-eqz v6, :cond_a2

    add-int/lit8 v2, v2, 0x28

    .line 295
    :cond_a2
    add-int/lit8 v5, v5, 0x1

    goto :goto_98

    .line 294
    :cond_a5
    add-int/lit8 v1, v1, 0x1

    goto :goto_95

    .line 300
    :cond_a8
    nop

    .line 301
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_ab
    if-ge v1, v4, :cond_be

    .line 302
    const/4 v5, 0x0

    :goto_ae
    if-ge v5, v4, :cond_bb

    .line 303
    aget-object v6, p0, v1

    aget-boolean v6, v6, v5

    if-eqz v6, :cond_b8

    add-int/lit8 v3, v3, 0x1

    .line 302
    :cond_b8
    add-int/lit8 v5, v5, 0x1

    goto :goto_ae

    .line 301
    :cond_bb
    add-int/lit8 v1, v1, 0x1

    goto :goto_ab

    .line 306
    :cond_be
    nop

    .line 307
    mul-int/lit8 v3, v3, 0x14

    add-int/lit16 v3, v3, -0x20da

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result p0

    div-int/lit16 p0, p0, 0x349

    mul-int/lit8 p0, p0, 0xa

    add-int/2addr v2, p0

    .line 308
    return v2
.end method

.method private static placeData([[Z[[Z[BI)V
    .registers 16

    .line 215
    nop

    .line 216
    array-length v0, p2

    mul-int/lit8 v0, v0, 0x8

    .line 217
    const/4 v1, 0x0

    const/16 v2, 0x1c

    const/4 v3, 0x0

    :goto_8
    const/4 v4, 0x1

    if-lt v2, v4, :cond_56

    .line 218
    const/4 v5, 0x6

    if-ne v2, v5, :cond_f

    const/4 v2, 0x5

    .line 219
    :cond_f
    add-int/lit8 v5, v2, 0x1

    const/4 v6, 0x2

    and-int/2addr v5, v6

    if-nez v5, :cond_16

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    .line 220
    :goto_17
    const/4 v5, 0x0

    :goto_18
    const/16 v7, 0x1d

    if-ge v5, v7, :cond_53

    .line 221
    if-eqz v4, :cond_21

    rsub-int/lit8 v7, v5, 0x1c

    goto :goto_22

    :cond_21
    move v7, v5

    .line 222
    :goto_22
    const/4 v8, 0x0

    :goto_23
    if-ge v8, v6, :cond_50

    .line 223
    sub-int v9, v2, v8

    .line 224
    aget-object v10, p1, v7

    aget-boolean v10, v10, v9

    if-eqz v10, :cond_2e

    goto :goto_4d

    .line 225
    :cond_2e
    nop

    .line 226
    if-ge v3, v0, :cond_40

    .line 227
    ushr-int/lit8 v10, v3, 0x3

    aget-byte v10, p2, v10

    and-int/lit8 v11, v3, 0x7

    rsub-int/lit8 v11, v11, 0x7

    invoke-static {v10, v11}, Lde/telekom/epub/ui/manga/AniListQr;->bit(II)Z

    move-result v10

    .line 228
    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    .line 226
    :cond_40
    const/4 v10, 0x0

    .line 230
    :goto_41
    invoke-static {p3, v9, v7}, Lde/telekom/epub/ui/manga/AniListQr;->maskCondition(III)Z

    move-result v11

    if-eqz v11, :cond_49

    xor-int/lit8 v10, v10, 0x1

    .line 231
    :cond_49
    aget-object v11, p0, v7

    aput-boolean v10, v11, v9

    .line 222
    :goto_4d
    add-int/lit8 v8, v8, 0x1

    goto :goto_23

    .line 220
    :cond_50
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    .line 217
    :cond_53
    add-int/lit8 v2, v2, -0x2

    goto :goto_8

    .line 235
    :cond_56
    return-void
.end method

.method private static reedSolomon([BI)[B
    .registers 12

    .line 122
    const/4 v0, 0x1

    filled-new-array {v0}, [I

    move-result-object v1

    .line 123
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, p1, :cond_30

    .line 124
    sget-object v4, Lde/telekom/epub/ui/manga/AniListQr;->GF_EXP:[I

    aget v4, v4, v3

    .line 125
    array-length v5, v1

    add-int/2addr v5, v0

    new-array v5, v5, [I

    .line 126
    const/4 v6, 0x0

    :goto_12
    array-length v7, v1

    if-ge v6, v7, :cond_2b

    .line 127
    aget v7, v5, v6

    aget v8, v1, v6

    xor-int/2addr v7, v8

    aput v7, v5, v6

    .line 128
    add-int/lit8 v7, v6, 0x1

    aget v8, v5, v7

    aget v6, v1, v6

    invoke-static {v6, v4}, Lde/telekom/epub/ui/manga/AniListQr;->gfMultiply(II)I

    move-result v6

    xor-int/2addr v6, v8

    aput v6, v5, v7

    .line 126
    move v6, v7

    goto :goto_12

    .line 130
    :cond_2b
    nop

    .line 123
    add-int/lit8 v3, v3, 0x1

    move-object v1, v5

    goto :goto_7

    .line 132
    :cond_30
    array-length v3, p0

    add-int/2addr v3, p1

    new-array v3, v3, [I

    .line 133
    const/4 v4, 0x0

    :goto_35
    array-length v5, p0

    if-ge v4, v5, :cond_41

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 134
    :cond_41
    const/4 v4, 0x0

    :goto_42
    array-length v5, p0

    if-ge v4, v5, :cond_61

    .line 135
    aget v5, v3, v4

    .line 136
    if-nez v5, :cond_4a

    goto :goto_5e

    .line 137
    :cond_4a
    const/4 v6, 0x1

    :goto_4b
    array-length v7, v1

    if-ge v6, v7, :cond_5e

    .line 138
    add-int v7, v4, v6

    aget v8, v3, v7

    aget v9, v1, v6

    invoke-static {v9, v5}, Lde/telekom/epub/ui/manga/AniListQr;->gfMultiply(II)I

    move-result v9

    xor-int/2addr v8, v9

    aput v8, v3, v7

    .line 137
    add-int/lit8 v6, v6, 0x1

    goto :goto_4b

    .line 134
    :cond_5e
    :goto_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    .line 141
    :cond_61
    new-array v0, p1, [B

    .line 142
    nop

    :goto_64
    if-ge v2, p1, :cond_70

    .line 143
    array-length v1, p0

    add-int/2addr v1, v2

    aget v1, v3, v1

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 142
    add-int/lit8 v2, v2, 0x1

    goto :goto_64

    .line 145
    :cond_70
    return-object v0
.end method

.method static render(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 11

    .line 79
    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 80
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListQr;->encode(Ljava/lang/String;)[[Z

    move-result-object p0

    .line 81
    nop

    .line 82
    nop

    .line 83
    const/16 v0, 0x25

    mul-int v8, v0, p1

    .line 84
    mul-int v0, v8, v8

    new-array v2, v0, [I

    .line 85
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_15
    if-ge v1, v8, :cond_46

    .line 86
    div-int v3, v1, p1

    add-int/lit8 v3, v3, -0x4

    .line 87
    const/4 v4, 0x0

    :goto_1c
    if-ge v4, v8, :cond_43

    .line 88
    div-int v5, v4, p1

    add-int/lit8 v5, v5, -0x4

    .line 89
    if-ltz v3, :cond_34

    const/16 v6, 0x1d

    if-ge v3, v6, :cond_34

    if-ltz v5, :cond_34

    if-ge v5, v6, :cond_34

    aget-object v6, p0, v3

    aget-boolean v5, v6, v5

    if-eqz v5, :cond_34

    const/4 v5, 0x1

    goto :goto_35

    :cond_34
    const/4 v5, 0x0

    .line 91
    :goto_35
    mul-int v6, v1, v8

    add-int/2addr v6, v4

    if-eqz v5, :cond_3d

    const/high16 v5, -0x1000000

    goto :goto_3e

    :cond_3d
    const/4 v5, -0x1

    :goto_3e
    aput v5, v2, v6

    .line 87
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 85
    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 94
    :cond_46
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v8, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 95
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v4, v8

    move v7, v8

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 96
    return-object p0
.end method

.method private static setFunction([[Z[[ZIIZ)V
    .registers 5

    .line 333
    aget-object p0, p0, p3

    aput-boolean p4, p0, p2

    .line 334
    aget-object p0, p1, p3

    const/4 p1, 0x1

    aput-boolean p1, p0, p2

    .line 335
    return-void
.end method
