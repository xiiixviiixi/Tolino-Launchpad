.class public final Lcom/ibm/icu/text/CollationKey;
.super Ljava/lang/Object;
.source "CollationKey.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/CollationKey$BoundMode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/text/CollationKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final MERGE_SEPERATOR_:I = 0x2


# instance fields
.field private m_hashCode_:I

.field private m_key_:[B

.field private m_length_:I

.field private m_source_:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;)V
    .locals 0

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lcom/ibm/icu/text/CollationKey;->m_source_:Ljava/lang/String;

    .line 167
    invoke-virtual {p2}, Lcom/ibm/icu/text/RawCollationKey;->releaseBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    const/4 p1, 0x0

    .line 168
    iput p1, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    const/4 p1, -0x1

    .line 169
    iput p1, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[B)V
    .locals 0

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-object p1, p0, Lcom/ibm/icu/text/CollationKey;->m_source_:Ljava/lang/String;

    .line 148
    iput-object p2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    const/4 p1, 0x0

    .line 149
    iput p1, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    const/4 p1, -0x1

    .line 150
    iput p1, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    return-void
.end method

.method private getLength()I
    .locals 3

    .line 611
    iget v0, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    if-ltz v0, :cond_0

    return v0

    .line 614
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    array-length v0, v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 616
    iget-object v2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v2, v2, v1

    if-nez v2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 621
    :cond_2
    :goto_1
    iput v0, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    return v0
.end method


# virtual methods
.method public compareTo(Lcom/ibm/icu/text/CollationKey;)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 253
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    .line 254
    iget-object v3, p1, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v3, v3, v1

    and-int/lit16 v3, v3, 0xff

    if-ge v2, v3, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    if-le v2, v3, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    if-nez v2, :cond_2

    return v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 83
    check-cast p1, Lcom/ibm/icu/text/CollationKey;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/CollationKey;->compareTo(Lcom/ibm/icu/text/CollationKey;)I

    move-result p1

    return p1
.end method

.method public equals(Lcom/ibm/icu/text/CollationKey;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    .line 316
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v4, v3, v2

    iget-object v5, p1, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v5, v5, v2

    if-eq v4, v5, :cond_2

    return v1

    .line 319
    :cond_2
    aget-byte v3, v3, v2

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 283
    instance-of v0, p1, Lcom/ibm/icu/text/CollationKey;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 287
    :cond_0
    check-cast p1, Lcom/ibm/icu/text/CollationKey;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/CollationKey;->equals(Lcom/ibm/icu/text/CollationKey;)Z

    move-result p1

    return p1
.end method

.method public getBound(II)Lcom/ibm/icu/text/CollationKey;
    .locals 7

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-lez p2, :cond_2

    .line 425
    :goto_0
    iget-object v5, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    array-length v6, v5

    if-ge v3, v6, :cond_2

    aget-byte v6, v5, v3

    if-eqz v6, :cond_2

    add-int/lit8 v6, v3, 0x1

    .line 426
    aget-byte v3, v5, v3

    if-ne v3, v2, :cond_1

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 p2, p2, -0x1

    if-eqz p2, :cond_0

    .line 430
    array-length v3, v5

    if-eq v6, v3, :cond_0

    aget-byte v3, v5, v6

    if-nez v3, :cond_1

    :cond_0
    add-int/lit8 v3, v6, -0x1

    goto :goto_1

    :cond_1
    move v3, v6

    goto :goto_0

    :cond_2
    :goto_1
    if-gtz p2, :cond_6

    add-int p2, v3, p1

    add-int/2addr p2, v2

    .line 450
    new-array p2, p2, [B

    .line 451
    iget-object v4, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    invoke-static {v4, v1, p2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-eqz p1, :cond_5

    const/4 v4, 0x2

    if-eq p1, v2, :cond_4

    if-ne p1, v4, :cond_3

    add-int/lit8 p1, v3, 0x1

    .line 462
    aput-byte v0, p2, v3

    add-int/lit8 v3, p1, 0x1

    .line 463
    aput-byte v0, p2, p1

    goto :goto_2

    .line 466
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Illegal boundType argument"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    add-int/lit8 p1, v3, 0x1

    .line 458
    aput-byte v4, p2, v3

    move v3, p1

    .line 469
    :cond_5
    :goto_2
    aput-byte v1, p2, v3

    .line 470
    new-instance p1, Lcom/ibm/icu/text/CollationKey;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, Lcom/ibm/icu/text/CollationKey;-><init>(Ljava/lang/String;[B)V

    return-object p1

    .line 440
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Source collation key has only "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " strength level. Call getBound() again "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " with noOfLevels < "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public getSourceString()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/ibm/icu/text/CollationKey;->m_source_:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    .line 339
    iget v0, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    if-nez v0, :cond_3

    .line 340
    iget-object v0, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 341
    iput v1, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    goto :goto_1

    .line 344
    :cond_0
    array-length v0, v0

    shr-int/2addr v0, v1

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    .line 347
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v3, v2, v0

    if-eqz v3, :cond_1

    add-int/lit8 v3, v0, 0x1

    aget-byte v4, v2, v3

    if-eqz v4, :cond_1

    .line 348
    aget-byte v4, v2, v0

    shl-int/lit8 v4, v4, 0x8

    aget-byte v2, v2, v3

    or-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 351
    :cond_1
    iget-object v2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v3, v2, v0

    if-eqz v3, :cond_2

    .line 352
    aget-byte v0, v2, v0

    shl-int/lit8 v0, v0, 0x8

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 354
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    .line 357
    :cond_3
    :goto_1
    iget v0, p0, Lcom/ibm/icu/text/CollationKey;->m_hashCode_:I

    return v0
.end method

.method public merge(Lcom/ibm/icu/text/CollationKey;)Lcom/ibm/icu/text/CollationKey;
    .locals 10

    if-eqz p1, :cond_7

    .line 516
    invoke-direct {p1}, Lcom/ibm/icu/text/CollationKey;->getLength()I

    move-result v0

    if-eqz v0, :cond_7

    .line 521
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationKey;->getLength()I

    .line 522
    invoke-direct {p1}, Lcom/ibm/icu/text/CollationKey;->getLength()I

    move-result v0

    .line 524
    iget v1, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    add-int/2addr v1, v0

    const/4 v0, 0x2

    add-int/2addr v1, v0

    new-array v2, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 534
    :goto_0
    iget-object v7, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v8, v7, v4

    if-ltz v8, :cond_6

    aget-byte v7, v7, v4

    if-lt v7, v0, :cond_0

    goto :goto_4

    :cond_0
    add-int/lit8 v7, v5, 0x1

    .line 539
    aput-byte v0, v2, v5

    .line 543
    :goto_1
    iget-object v5, p1, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v8, v5, v6

    if-ltz v8, :cond_5

    aget-byte v8, v5, v6

    if-lt v8, v0, :cond_1

    goto :goto_3

    .line 549
    :cond_1
    iget-object v8, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v8, v8, v4

    const/4 v9, 0x1

    if-ne v8, v9, :cond_2

    aget-byte v5, v5, v6

    if-ne v5, v9, :cond_2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v7, 0x1

    .line 554
    aput-byte v9, v2, v7

    goto :goto_0

    .line 564
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v5, v0, v4

    if-eqz v5, :cond_3

    .line 565
    iget p1, p0, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    sub-int/2addr p1, v4

    invoke-static {v0, v4, v2, v7, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    .line 568
    :cond_3
    iget-object v0, p1, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v4, v0, v6

    if-eqz v4, :cond_4

    .line 569
    iget p1, p1, Lcom/ibm/icu/text/CollationKey;->m_length_:I

    sub-int/2addr p1, v6

    invoke-static {v0, v6, v2, v7, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_4
    :goto_2
    sub-int/2addr v1, v9

    .line 572
    aput-byte v3, v2, v1

    .line 575
    new-instance p1, Lcom/ibm/icu/text/CollationKey;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v2}, Lcom/ibm/icu/text/CollationKey;-><init>(Ljava/lang/String;[B)V

    return-object p1

    :cond_5
    :goto_3
    add-int/lit8 v5, v7, 0x1

    .line 544
    iget-object v8, p1, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    add-int/lit8 v9, v6, 0x1

    aget-byte v6, v8, v6

    aput-byte v6, v2, v7

    move v7, v5

    move v6, v9

    goto :goto_1

    :cond_6
    :goto_4
    add-int/lit8 v7, v5, 0x1

    .line 535
    iget-object v8, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    add-int/lit8 v9, v4, 0x1

    aget-byte v4, v8, v4

    aput-byte v4, v2, v5

    move v5, v7

    move v4, v9

    goto :goto_0

    .line 517
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "CollationKey argument can not be null or of 0 length"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_6

    :goto_5
    throw p1

    :goto_6
    goto :goto_5
.end method

.method public toByteArray()[B
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 219
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/CollationKey;->m_key_:[B

    aget-byte v3, v2, v1

    if-nez v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 225
    new-array v3, v1, [B

    .line 226
    invoke-static {v2, v0, v3, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
