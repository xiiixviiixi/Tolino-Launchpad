.class public final Lcom/ibm/icu/util/CompactByteArray;
.super Ljava/lang/Object;
.source "CompactByteArray.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final BLOCKCOUNT:I = 0x80

.field private static final BLOCKMASK:I = 0x7f

.field private static final BLOCKSHIFT:I = 0x7

.field private static final INDEXCOUNT:I = 0x200

.field private static final INDEXSHIFT:I = 0x9

.field public static final UNICODECOUNT:I = 0x10000


# instance fields
.field defaultValue:B

.field private hashes:[I

.field private indices:[C

.field private isCompact:Z

.field private values:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, v0}, Lcom/ibm/icu/util/CompactByteArray;-><init>(B)V

    return-void
.end method

.method public constructor <init>(B)V
    .locals 5

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x10000

    new-array v1, v0, [B

    .line 61
    iput-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    const/16 v1, 0x200

    new-array v2, v1, [C

    .line 62
    iput-object v2, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    new-array v2, v1, [I

    .line 63
    iput-object v2, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 65
    iget-object v4, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    aput-byte p1, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v1, :cond_1

    .line 68
    iget-object v3, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    shl-int/lit8 v4, v0, 0x7

    int-to-char v4, v4

    aput-char v4, v3, v0

    .line 69
    iget-object v3, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    aput v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 71
    :cond_1
    iput-boolean v2, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    .line 73
    iput-byte p1, p0, Lcom/ibm/icu/util/CompactByteArray;->defaultValue:B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 114
    invoke-static {p1}, Lcom/ibm/icu/impl/Utility;->RLEStringToCharArray(Ljava/lang/String;)[C

    move-result-object p1

    invoke-static {p2}, Lcom/ibm/icu/impl/Utility;->RLEStringToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/CompactByteArray;-><init>([C[B)V

    return-void
.end method

.method public constructor <init>([C[B)V
    .locals 5

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    array-length v0, p1

    const-string v1, "Index out of bounds."

    const/16 v2, 0x200

    if-ne v0, v2, :cond_2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_1

    .line 91
    aget-char v3, p1, v0

    if-ltz v3, :cond_0

    .line 92
    array-length v4, p2

    add-int/lit16 v4, v4, 0x80

    if-ge v3, v4, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 93
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 95
    :cond_1
    iput-object p1, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    .line 96
    iput-object p2, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    const/4 p1, 0x1

    .line 97
    iput-boolean p1, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    return-void

    .line 89
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method static final arrayRegionMatches([BI[BII)Z
    .locals 2

    add-int/2addr p4, p1

    sub-int/2addr p3, p1

    :goto_0
    if-ge p1, p4, :cond_1

    .line 246
    aget-byte v0, p0, p1

    add-int v1, p1, p3

    aget-byte v1, p2, v1

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private final blockTouched(I)Z
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    aget p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private expand()V
    .locals 7

    .line 355
    iget-boolean v0, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x200

    new-array v1, v0, [I

    .line 357
    iput-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    const/high16 v1, 0x10000

    new-array v2, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    int-to-char v5, v4

    .line 360
    invoke-virtual {p0, v5}, Lcom/ibm/icu/util/CompactByteArray;->elementAt(C)B

    move-result v5

    .line 361
    aput-byte v5, v2, v4

    shr-int/lit8 v6, v4, 0x7

    .line 362
    invoke-direct {p0, v6, v5}, Lcom/ibm/icu/util/CompactByteArray;->touchBlock(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 365
    iget-object v4, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    shl-int/lit8 v5, v1, 0x7

    int-to-char v5, v5

    aput-char v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 367
    iput-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    .line 368
    iput-object v2, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    .line 369
    iput-boolean v3, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    :cond_2
    return-void
.end method

.method private final touchBlock(II)V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    aget v1, v0, p1

    shl-int/lit8 p2, p2, 0x1

    add-int/2addr v1, p2

    or-int/lit8 p2, v1, 0x1

    aput p2, v0, p1

    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 298
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/CompactByteArray;

    .line 299
    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, v0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    .line 300
    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    invoke-virtual {v1}, [C->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    iput-object v1, v0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    .line 301
    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    .line 304
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public compact()V
    .locals 1

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/CompactByteArray;->compact(Z)V

    return-void
.end method

.method public compact(Z)V
    .locals 11

    .line 183
    iget-boolean p1, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    if-nez p1, :cond_5

    const p1, 0xffff

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v3, 0xffff

    const/4 v4, 0x0

    .line 188
    :goto_0
    iget-object v5, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    array-length v6, v5

    const/16 v7, 0x80

    if-ge v1, v6, :cond_4

    .line 189
    aput-char p1, v5, v1

    .line 190
    invoke-direct {p0, v1}, Lcom/ibm/icu/util/CompactByteArray;->blockTouched(I)Z

    move-result v5

    if-nez v5, :cond_0

    if-eq v3, p1, :cond_0

    .line 195
    iget-object v5, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    aput-char v3, v5, v1

    goto :goto_3

    :cond_0
    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v6, v2, :cond_2

    .line 201
    iget-object v9, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    aget v10, v9, v1

    aget v9, v9, v6

    if-ne v10, v9, :cond_1

    iget-object v9, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    invoke-static {v9, v4, v9, v8, v7}, Lcom/ibm/icu/util/CompactByteArray;->arrayRegionMatches([BI[BII)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 204
    iget-object v9, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    int-to-char v10, v8

    aput-char v10, v9, v1

    goto :goto_2

    :cond_1
    add-int/lit8 v6, v6, 0x1

    add-int/lit16 v8, v8, 0x80

    goto :goto_1

    .line 208
    :cond_2
    :goto_2
    iget-object v9, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    aget-char v9, v9, v1

    if-ne v9, p1, :cond_3

    .line 210
    iget-object v9, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    invoke-static {v9, v4, v9, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 212
    iget-object v7, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    int-to-char v8, v8

    aput-char v8, v7, v1

    .line 213
    iget-object v7, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    aget v9, v7, v1

    aput v9, v7, v6

    add-int/lit8 v2, v2, 0x1

    if-nez v5, :cond_3

    move v3, v8

    :cond_3
    :goto_3
    add-int/lit8 v1, v1, 0x1

    add-int/lit16 v4, v4, 0x80

    goto :goto_0

    :cond_4
    mul-int/lit16 v2, v2, 0x80

    .line 226
    new-array p1, v2, [B

    .line 227
    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    invoke-static {v1, v0, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 228
    iput-object p1, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    const/4 p1, 0x1

    .line 229
    iput-boolean p1, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    const/4 p1, 0x0

    .line 230
    iput-object p1, p0, Lcom/ibm/icu/util/CompactByteArray;->hashes:[I

    :cond_5
    return-void
.end method

.method public elementAt(C)B
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    iget-object v1, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    shr-int/lit8 v2, p1, 0x7

    aget-char v1, v1, v2

    const v2, 0xffff

    and-int/2addr v1, v2

    and-int/lit8 p1, p1, 0x7f

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 320
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v0

    .line 322
    :cond_2
    check-cast p1, Lcom/ibm/icu/util/CompactByteArray;

    const/4 v2, 0x0

    :goto_0
    const/high16 v3, 0x10000

    if-ge v2, v3, :cond_4

    int-to-char v3, v2

    .line 325
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/CompactByteArray;->elementAt(C)B

    move-result v4

    invoke-virtual {p1, v3}, Lcom/ibm/icu/util/CompactByteArray;->elementAt(C)B

    move-result v3

    if-eq v4, v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method public getIndexArray()[C
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->indices:[C

    return-object v0
.end method

.method public getValueArray()[B
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    .line 338
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    array-length v0, v0

    div-int/lit8 v0, v0, 0x10

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 339
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    array-length v4, v3

    if-ge v1, v4, :cond_0

    mul-int/lit8 v2, v2, 0x25

    .line 340
    aget-byte v3, v3, v1

    add-int/2addr v2, v3

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    return v2
.end method

.method public setElementAt(CB)V
    .locals 1

    .line 141
    iget-boolean v0, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    if-eqz v0, :cond_0

    .line 142
    invoke-direct {p0}, Lcom/ibm/icu/util/CompactByteArray;->expand()V

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    aput-byte p2, v0, p1

    shr-int/lit8 p1, p1, 0x7

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/CompactByteArray;->touchBlock(II)V

    return-void
.end method

.method public setElementAt(CCB)V
    .locals 1

    .line 159
    iget-boolean v0, p0, Lcom/ibm/icu/util/CompactByteArray;->isCompact:Z

    if-eqz v0, :cond_0

    .line 160
    invoke-direct {p0}, Lcom/ibm/icu/util/CompactByteArray;->expand()V

    :cond_0
    :goto_0
    if-gt p1, p2, :cond_1

    .line 163
    iget-object v0, p0, Lcom/ibm/icu/util/CompactByteArray;->values:[B

    aput-byte p3, v0, p1

    shr-int/lit8 v0, p1, 0x7

    .line 164
    invoke-direct {p0, v0, p3}, Lcom/ibm/icu/util/CompactByteArray;->touchBlock(II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
