.class public Lcom/ibm/icu/math/BigDecimal;
.super Ljava/lang/Number;
.source "BigDecimal.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Number;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/math/BigDecimal;",
        ">;"
    }
.end annotation


# static fields
.field private static final MaxArg:I = 0x3b9ac9ff

.field private static final MaxExp:I = 0x3b9ac9ff

.field private static final MinArg:I = -0x3b9ac9ff

.field private static final MinExp:I = -0x3b9ac9ff

.field public static final ONE:Lcom/ibm/icu/math/BigDecimal;

.field public static final ROUND_CEILING:I = 0x2

.field public static final ROUND_DOWN:I = 0x1

.field public static final ROUND_FLOOR:I = 0x3

.field public static final ROUND_HALF_DOWN:I = 0x5

.field public static final ROUND_HALF_EVEN:I = 0x6

.field public static final ROUND_HALF_UP:I = 0x4

.field public static final ROUND_UNNECESSARY:I = 0x7

.field public static final ROUND_UP:I = 0x0

.field public static final TEN:Lcom/ibm/icu/math/BigDecimal;

.field public static final ZERO:Lcom/ibm/icu/math/BigDecimal;

.field private static bytecar:[B = null

.field private static bytedig:[B = null

.field private static final isneg:B = -0x1t

.field private static final ispos:B = 0x1t

.field private static final iszero:B = 0x0t

.field private static final plainMC:Lcom/ibm/icu/math/MathContext;

.field private static final serialVersionUID:J = 0x726d636b3a313030L


# instance fields
.field private exp:I

.field private form:B

.field private ind:B

.field private mant:[B


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 234
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/math/BigDecimal;-><init>(J)V

    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    .line 246
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v1, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/math/BigDecimal;-><init>(J)V

    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    .line 258
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/ibm/icu/math/BigDecimal;-><init>(I)V

    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->TEN:Lcom/ibm/icu/math/BigDecimal;

    .line 336
    new-instance v0, Lcom/ibm/icu/math/MathContext;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/16 v0, 0xbe

    new-array v0, v0, [B

    .line 348
    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->bytecar:[B

    .line 349
    invoke-static {}, Lcom/ibm/icu/math/BigDecimal;->diginit()[B

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/math/BigDecimal;->bytedig:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 935
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    const/4 v0, 0x0

    .line 379
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    return-void
.end method

.method public constructor <init>(D)V
    .locals 1

    .line 755
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 5

    .line 771
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    const/4 v0, 0x0

    .line 379
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    const/16 v1, 0x9

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-gt p1, v1, :cond_4

    const/16 v4, -0x9

    if-lt p1, v4, :cond_4

    if-nez p1, :cond_0

    .line 781
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    iget-object p1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 782
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_0

    :cond_0
    if-ne p1, v2, :cond_1

    .line 784
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    iget-object p1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 785
    iput-byte v2, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_0

    :cond_1
    if-ne p1, v3, :cond_2

    .line 787
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    iget-object p1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 788
    iput-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_0

    :cond_2
    new-array v1, v2, [B

    .line 791
    iput-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    if-lez p1, :cond_3

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    .line 794
    iput-byte v2, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_0

    :cond_3
    neg-int p1, p1

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    .line 797
    iput-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    :goto_0
    return-void

    :cond_4
    if-lez p1, :cond_5

    .line 808
    iput-byte v2, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int p1, p1

    goto :goto_1

    .line 811
    :cond_5
    iput-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    :goto_1
    move v0, p1

    .line 819
    :goto_2
    div-int/lit8 v0, v0, 0xa

    if-nez v0, :cond_7

    rsub-int/lit8 v0, v1, 0xa

    .line 825
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    sub-int/2addr v0, v2

    .line 829
    :goto_3
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    rem-int/lit8 v2, p1, 0xa

    int-to-byte v2, v2

    neg-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 830
    div-int/lit8 p1, p1, 0xa

    if-nez p1, :cond_6

    return-void

    :cond_6
    add-int/lit8 v0, v0, -0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v1, v1, -0x1

    goto :goto_2
.end method

.method public constructor <init>(J)V
    .locals 9

    .line 850
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    const/4 v0, 0x0

    .line 379
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_0

    .line 858
    iput-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-long p1, p1

    goto :goto_0

    :cond_0
    cmp-long v4, p1, v2

    if-nez v4, :cond_1

    .line 861
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 863
    iput-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    :goto_0
    const/16 v0, 0x12

    move-wide v4, p1

    :goto_1
    const-wide/16 v6, 0xa

    .line 868
    div-long/2addr v4, v6

    cmp-long v8, v4, v2

    if-nez v8, :cond_3

    rsub-int/lit8 v0, v0, 0x13

    .line 874
    new-array v4, v0, [B

    iput-object v4, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    sub-int/2addr v0, v1

    .line 878
    :goto_2
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    rem-long v4, p1, v6

    long-to-int v5, v4

    int-to-byte v4, v5

    neg-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v1, v0

    .line 879
    div-long/2addr p1, v6

    cmp-long v1, p1, v2

    if-nez v1, :cond_2

    return-void

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 928
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>([CII)V

    return-void
.end method

.method public constructor <init>(Ljava/math/BigDecimal;)V
    .locals 0

    .line 429
    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/math/BigInteger;)V
    .locals 1

    const/16 v0, 0xa

    .line 448
    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/math/BigInteger;I)V
    .locals 2

    const/16 v0, 0xa

    .line 473
    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/lang/String;)V

    if-ltz p2, :cond_0

    neg-int p1, p2

    .line 476
    iput p1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    return-void

    .line 475
    :cond_0
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Negative scale: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>([C)V
    .locals 2

    .line 496
    array-length v0, p1

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/ibm/icu/math/BigDecimal;-><init>([CII)V

    return-void
.end method

.method public constructor <init>([CII)V
    .locals 16

    move-object/from16 v0, p0

    .line 518
    invoke-direct/range {p0 .. p0}, Ljava/lang/Number;-><init>()V

    const/4 v1, 0x0

    .line 379
    iput-byte v1, v0, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-gtz p3, :cond_0

    .line 540
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_0
    const/4 v2, 0x1

    .line 544
    iput-byte v2, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 545
    aget-char v3, p1, p2

    const/16 v4, 0x2b

    const/16 v5, 0x2d

    const/4 v6, -0x1

    if-ne v3, v5, :cond_3

    add-int/lit8 v3, p3, -0x1

    if-nez v3, :cond_1

    .line 548
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    .line 549
    :cond_1
    iput-byte v6, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    :cond_2
    :goto_0
    add-int/lit8 v7, p2, 0x1

    goto :goto_1

    .line 551
    :cond_3
    aget-char v3, p1, p2

    if-ne v3, v4, :cond_4

    add-int/lit8 v3, p3, -0x1

    if-nez v3, :cond_2

    .line 554
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    goto :goto_0

    :cond_4
    move/from16 v7, p2

    move/from16 v3, p3

    :goto_1
    move v9, v3

    move v10, v7

    const/4 v8, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_2
    const/16 v13, 0x2e

    const/16 v14, 0xa

    const/16 v15, 0x39

    const/16 v1, 0x30

    if-lez v9, :cond_16

    .line 568
    aget-char v2, p1, v10

    if-lt v2, v1, :cond_5

    if-gt v2, v15, :cond_5

    add-int/lit8 v11, v11, 0x1

    move v8, v10

    goto :goto_3

    :cond_5
    if-ne v2, v13, :cond_7

    if-ltz v6, :cond_6

    .line 577
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_6
    sub-int v1, v10, v7

    move v6, v1

    goto :goto_3

    :cond_7
    const/16 v13, 0x65

    if-eq v2, v13, :cond_9

    const/16 v13, 0x45

    if-eq v2, v13, :cond_9

    .line 583
    invoke-static {v2}, Lcom/ibm/icu/lang/UCharacter;->isDigit(I)Z

    move-result v1

    if-nez v1, :cond_8

    .line 584
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_8
    add-int/lit8 v11, v11, 0x1

    move v8, v10

    const/4 v12, 0x1

    :goto_3
    add-int/lit8 v9, v9, -0x1

    add-int/lit8 v10, v10, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto :goto_2

    :cond_9
    sub-int v2, v10, v7

    add-int/lit8 v9, v3, -0x2

    if-le v2, v9, :cond_a

    .line 594
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_a
    add-int/lit8 v2, v10, 0x1

    .line 596
    aget-char v9, p1, v2

    if-ne v9, v5, :cond_b

    add-int/lit8 v2, v10, 0x2

    const/4 v4, 0x1

    goto :goto_4

    .line 599
    :cond_b
    aget-char v5, p1, v2

    if-ne v5, v4, :cond_c

    add-int/lit8 v2, v10, 0x2

    :cond_c
    const/4 v4, 0x0

    :goto_4
    sub-int v5, v2, v7

    sub-int/2addr v3, v5

    if-nez v3, :cond_d

    const/4 v5, 0x1

    goto :goto_5

    :cond_d
    const/4 v5, 0x0

    :goto_5
    const/16 v9, 0x9

    if-le v3, v9, :cond_e

    const/4 v9, 0x1

    goto :goto_6

    :cond_e
    const/4 v9, 0x0

    :goto_6
    or-int/2addr v5, v9

    if-eqz v5, :cond_f

    .line 606
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_f
    :goto_7
    if-lez v3, :cond_14

    .line 611
    aget-char v5, p1, v2

    if-ge v5, v1, :cond_10

    .line 613
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_10
    if-le v5, v15, :cond_12

    .line 615
    invoke-static {v5}, Lcom/ibm/icu/lang/UCharacter;->isDigit(I)Z

    move-result v9

    if-nez v9, :cond_11

    .line 616
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    .line 617
    :cond_11
    invoke-static {v5, v14}, Lcom/ibm/icu/lang/UCharacter;->digit(II)I

    move-result v5

    if-gez v5, :cond_13

    .line 619
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    goto :goto_8

    :cond_12
    add-int/lit8 v5, v5, -0x30

    .line 622
    :cond_13
    :goto_8
    iget v9, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    mul-int/lit8 v9, v9, 0xa

    add-int/2addr v9, v5

    iput v9, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_14
    if-eqz v4, :cond_15

    .line 626
    iget v2, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int v2, v2

    iput v2, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    :cond_15
    const/4 v2, 0x1

    goto :goto_9

    :cond_16
    const/4 v2, 0x0

    :goto_9
    if-nez v11, :cond_17

    .line 634
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_17
    if-ltz v6, :cond_18

    .line 636
    iget v3, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v3, v6

    sub-int/2addr v3, v11

    iput v3, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    :cond_18
    const/4 v3, 0x1

    sub-int/2addr v8, v3

    move v3, v7

    :goto_a
    if-gt v7, v8, :cond_1d

    .line 643
    aget-char v4, p1, v7

    if-ne v4, v1, :cond_19

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v6, v6, -0x1

    add-int/lit8 v11, v11, -0x1

    const/16 v5, 0x2e

    goto :goto_b

    :cond_19
    const/16 v5, 0x2e

    if-ne v4, v5, :cond_1a

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v6, v6, -0x1

    goto :goto_b

    :cond_1a
    if-gt v4, v15, :cond_1b

    goto :goto_c

    .line 654
    :cond_1b
    invoke-static {v4, v14}, Lcom/ibm/icu/lang/UCharacter;->digit(II)I

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_c

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v6, v6, -0x1

    add-int/lit8 v11, v11, -0x1

    :goto_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    .line 665
    :cond_1d
    :goto_c
    new-array v4, v11, [B

    iput-object v4, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    if-eqz v12, :cond_21

    const/4 v1, 0x0

    :goto_d
    if-lez v11, :cond_23

    if-ne v1, v6, :cond_1e

    add-int/lit8 v3, v3, 0x1

    .line 675
    :cond_1e
    aget-char v4, p1, v3

    if-gt v4, v15, :cond_1f

    .line 677
    iget-object v5, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    add-int/lit8 v4, v4, -0x30

    int-to-byte v4, v4

    aput-byte v4, v5, v1

    goto :goto_e

    .line 679
    :cond_1f
    invoke-static {v4, v14}, Lcom/ibm/icu/lang/UCharacter;->digit(II)I

    move-result v4

    if-gez v4, :cond_20

    .line 681
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    .line 682
    :cond_20
    iget-object v5, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    int-to-byte v4, v4

    aput-byte v4, v5, v1

    :goto_e
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v11, v11, -0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_21
    const/4 v4, 0x0

    :goto_f
    if-lez v11, :cond_23

    if-ne v4, v6, :cond_22

    add-int/lit8 v3, v3, 0x1

    .line 697
    :cond_22
    iget-object v5, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-char v7, p1, v3

    sub-int/2addr v7, v1

    int-to-byte v7, v7

    aput-byte v7, v5, v4

    const/4 v5, 0x1

    add-int/2addr v3, v5

    add-int/lit8 v11, v11, -0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 710
    :cond_23
    iget-object v1, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    const/4 v3, 0x0

    aget-byte v4, v1, v3

    if-nez v4, :cond_25

    .line 711
    iput-byte v3, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 713
    iget v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-lez v1, :cond_24

    .line 714
    iput v3, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    :cond_24
    if-eqz v2, :cond_28

    .line 716
    sget-object v1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    iget-object v1, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object v1, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 717
    iput v3, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_12

    :cond_25
    if-eqz v2, :cond_28

    const/4 v2, 0x1

    .line 723
    iput-byte v2, v0, Lcom/ibm/icu/math/BigDecimal;->form:B

    .line 725
    iget v4, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    array-length v1, v1

    add-int/2addr v4, v1

    sub-int/2addr v4, v2

    const v1, -0x3b9ac9ff

    if-ge v4, v1, :cond_26

    const/4 v1, 0x1

    goto :goto_10

    :cond_26
    const/4 v1, 0x0

    :goto_10
    const v5, 0x3b9ac9ff

    if-le v4, v5, :cond_27

    goto :goto_11

    :cond_27
    const/4 v2, 0x0

    :goto_11
    or-int/2addr v1, v2

    if-eqz v1, :cond_28

    .line 727
    invoke-direct/range {p0 .. p1}, Lcom/ibm/icu/math/BigDecimal;->bad([C)V

    :cond_28
    :goto_12
    return-void
.end method

.method private static final allzero([BI)Z
    .locals 4

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 3762
    :cond_0
    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-gt p1, v1, :cond_2

    .line 3765
    aget-byte v3, p0, p1

    if-eqz v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private bad([C)V
    .locals 3

    .line 3414
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a number: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private badarg(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 3423
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad argument "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "to"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final byteaddsub([BI[BIIZ)[B
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p4

    .line 3482
    array-length v3, v0

    .line 3483
    array-length v4, v1

    const/4 v5, 0x1

    add-int/lit8 v6, p1, -0x1

    add-int/lit8 v7, p3, -0x1

    if-ge v7, v6, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    move v8, v7

    :goto_0
    const/4 v9, 0x0

    .line 3489
    check-cast v9, [B

    if-eqz p5, :cond_1

    add-int/lit8 v10, v8, 0x1

    if-ne v10, v3, :cond_1

    move-object v10, v0

    goto :goto_1

    :cond_1
    move-object v10, v9

    :goto_1
    if-nez v10, :cond_2

    add-int/lit8 v10, v8, 0x1

    .line 3494
    new-array v10, v10, [B

    :cond_2
    const/4 v11, 0x0

    if-ne v2, v5, :cond_3

    :goto_2
    const/4 v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v12, -0x1

    if-ne v2, v12, :cond_4

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    :goto_3
    move v13, v8

    const/4 v14, 0x0

    :goto_4
    const/16 v15, 0xa

    if-ltz v13, :cond_c

    if-ltz v6, :cond_6

    if-ge v6, v3, :cond_5

    .line 3508
    aget-byte v16, v0, v6

    add-int v14, v14, v16

    :cond_5
    add-int/lit8 v6, v6, -0x1

    :cond_6
    if-ltz v7, :cond_a

    if-ge v7, v4, :cond_9

    if-eqz v12, :cond_8

    if-lez v2, :cond_7

    .line 3515
    aget-byte v16, v1, v7

    goto :goto_5

    .line 3517
    :cond_7
    aget-byte v16, v1, v7

    sub-int v14, v14, v16

    goto :goto_6

    .line 3519
    :cond_8
    aget-byte v16, v1, v7

    mul-int v16, v16, v2

    :goto_5
    add-int v14, v14, v16

    :cond_9
    :goto_6
    add-int/lit8 v7, v7, -0x1

    :cond_a
    if-ge v14, v15, :cond_b

    if-ltz v14, :cond_b

    int-to-byte v14, v14

    .line 3527
    aput-byte v14, v10, v13

    const/4 v14, 0x0

    goto :goto_7

    :cond_b
    add-int/lit8 v14, v14, 0x5a

    .line 3533
    sget-object v15, Lcom/ibm/icu/math/BigDecimal;->bytedig:[B

    aget-byte v15, v15, v14

    aput-byte v15, v10, v13

    .line 3534
    sget-object v15, Lcom/ibm/icu/math/BigDecimal;->bytecar:[B

    aget-byte v14, v15, v14

    :goto_7
    add-int/lit8 v13, v13, -0x1

    goto :goto_4

    :cond_c
    if-nez v14, :cond_d

    return-object v10

    :cond_d
    if-eqz p5, :cond_e

    add-int/lit8 v1, v8, 0x2

    .line 3546
    array-length v2, v0

    if-ne v1, v2, :cond_e

    goto :goto_8

    :cond_e
    move-object v0, v9

    :goto_8
    if-nez v0, :cond_f

    add-int/lit8 v0, v8, 0x2

    .line 3549
    new-array v0, v0, [B

    :cond_f
    int-to-byte v1, v14

    .line 3550
    aput-byte v1, v0, v11

    if-ge v8, v15, :cond_10

    add-int/2addr v8, v5

    :goto_9
    if-lez v8, :cond_11

    add-int/lit8 v1, v11, 0x1

    .line 3556
    aget-byte v2, v10, v11

    aput-byte v2, v0, v1

    add-int/lit8 v8, v8, -0x1

    move v11, v1

    goto :goto_9

    :cond_10
    add-int/2addr v8, v5

    .line 3560
    invoke-static {v10, v11, v0, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_11
    return-object v0
.end method

.method private checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 3616
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    const-string v2, "Too many digits: "

    if-le v1, p2, :cond_2

    .line 3617
    invoke-static {v0, p2}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3618
    :cond_1
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    if-nez p1, :cond_3

    return-void

    .line 3621
    :cond_3
    iget-object v0, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    if-le v1, p2, :cond_5

    .line 3622
    invoke-static {v0, p2}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_1

    .line 3623
    :cond_4
    new-instance p2, Ljava/lang/ArithmeticException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_5
    :goto_1
    return-void
.end method

.method private static final clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 3599
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v0}, Lcom/ibm/icu/math/BigDecimal;-><init>()V

    .line 3600
    iget-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iput-byte v1, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 3601
    iget v1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iput v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 3602
    iget-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    iput-byte v1, v0, Lcom/ibm/icu/math/BigDecimal;->form:B

    .line 3603
    iget-object p0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p0, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    return-object v0
.end method

.method private static final diginit()[B
    .locals 4

    const/16 v0, 0xbe

    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xbd

    if-gt v1, v2, :cond_1

    add-int/lit8 v2, v1, -0x5a

    if-ltz v2, :cond_0

    .line 3579
    rem-int/lit8 v3, v2, 0xa

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    .line 3580
    sget-object v3, Lcom/ibm/icu/math/BigDecimal;->bytecar:[B

    div-int/lit8 v2, v2, 0xa

    int-to-byte v2, v2

    aput-byte v2, v3, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x64

    .line 3585
    rem-int/lit8 v3, v2, 0xa

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    .line 3586
    sget-object v3, Lcom/ibm/icu/math/BigDecimal;->bytecar:[B

    div-int/lit8 v2, v2, 0xa

    add-int/lit8 v2, v2, -0xa

    int-to-byte v2, v2

    aput-byte v2, v3, v1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    .line 3139
    iget-boolean v5, v3, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v5, :cond_0

    .line 3140
    iget v5, v3, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {v0, v2, v5}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 3144
    :cond_0
    iget-byte v5, v2, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-eqz v5, :cond_34

    .line 3146
    iget-byte v5, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v6, -0x1

    if-nez v5, :cond_3

    .line 3147
    iget v1, v3, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz v1, :cond_1

    .line 3148
    sget-object v1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    return-object v1

    :cond_1
    if-ne v4, v6, :cond_2

    return-object v0

    .line 3151
    :cond_2
    invoke-virtual {v0, v4}, Lcom/ibm/icu/math/BigDecimal;->setScale(I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 3155
    :cond_3
    iget v5, v3, Lcom/ibm/icu/math/MathContext;->digits:I

    const/4 v7, 0x1

    if-lez v5, :cond_5

    .line 3157
    iget-object v6, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v6, v6

    if-le v6, v5, :cond_4

    .line 3158
    invoke-static/range {p0 .. p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v6

    invoke-direct {v6, v3}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v6

    goto :goto_0

    :cond_4
    move-object v6, v0

    .line 3159
    :goto_0
    iget-object v8, v2, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v8, v8

    if-le v8, v5, :cond_a

    .line 3160
    invoke-static/range {p2 .. p2}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v2

    invoke-direct {v2, v3}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v2

    goto :goto_1

    :cond_5
    if-ne v4, v6, :cond_6

    .line 3163
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/math/BigDecimal;->scale()I

    move-result v4

    .line 3165
    :cond_6
    iget-object v5, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v5, v5

    .line 3167
    iget v6, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int v8, v6

    if-eq v4, v8, :cond_7

    add-int/2addr v5, v4

    add-int/2addr v5, v6

    .line 3169
    :cond_7
    iget-object v6, v2, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v6, v6

    sub-int/2addr v6, v7

    sub-int/2addr v5, v6

    iget v6, v2, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v5, v6

    .line 3170
    iget-object v6, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v8, v6

    if-ge v5, v8, :cond_8

    .line 3171
    array-length v5, v6

    .line 3172
    :cond_8
    iget-object v6, v2, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v8, v6

    if-ge v5, v8, :cond_9

    .line 3173
    array-length v5, v6

    :cond_9
    move-object v6, v0

    .line 3177
    :cond_a
    :goto_1
    iget v8, v6, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v9, v2, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v8, v9

    iget-object v9, v6, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v9, v9

    add-int/2addr v8, v9

    iget-object v9, v2, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v9, v9

    sub-int/2addr v8, v9

    const/16 v9, 0x49

    const/16 v10, 0x44

    const/4 v11, 0x0

    if-gez v8, :cond_c

    if-eq v1, v10, :cond_c

    if-ne v1, v9, :cond_b

    .line 3182
    sget-object v1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    return-object v1

    .line 3184
    :cond_b
    invoke-static {v6}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    invoke-direct {v1, v3, v11}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 3188
    :cond_c
    new-instance v12, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v12}, Lcom/ibm/icu/math/BigDecimal;-><init>()V

    .line 3189
    iget-byte v13, v6, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iget-byte v14, v2, Lcom/ibm/icu/math/BigDecimal;->ind:B

    mul-int v13, v13, v14

    int-to-byte v13, v13

    iput-byte v13, v12, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 3190
    iput v8, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v8, v5, 0x1

    .line 3191
    new-array v13, v8, [B

    iput-object v13, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    add-int v13, v5, v5

    add-int/2addr v13, v7

    .line 3196
    iget-object v14, v6, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    invoke-static {v14, v13}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object v14

    .line 3199
    iget-object v15, v2, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3203
    aget-byte v16, v15, v11

    mul-int/lit8 v16, v16, 0xa

    add-int/lit8 v16, v16, 0x1

    .line 3204
    array-length v9, v15

    if-le v9, v7, :cond_d

    .line 3205
    aget-byte v9, v15, v7

    add-int v16, v16, v9

    :cond_d
    move/from16 v9, v16

    move v7, v13

    move/from16 v16, v7

    const/16 v22, 0x0

    :goto_2
    move/from16 v10, v16

    :goto_3
    if-ge v10, v7, :cond_e

    move/from16 v23, v9

    move-object/from16 v17, v15

    goto :goto_6

    :cond_e
    if-ne v10, v7, :cond_2d

    move/from16 v16, v10

    const/4 v0, 0x0

    :goto_4
    if-lez v16, :cond_19

    move/from16 v23, v9

    .line 3225
    array-length v9, v15

    if-ge v0, v9, :cond_f

    .line 3226
    aget-byte v9, v15, v0

    move-object/from16 v17, v15

    goto :goto_5

    :cond_f
    move-object/from16 v17, v15

    const/4 v9, 0x0

    .line 3229
    :goto_5
    aget-byte v15, v14, v0

    if-ge v15, v9, :cond_17

    :goto_6
    if-eqz v22, :cond_10

    const/4 v0, 0x1

    goto :goto_7

    :cond_10
    const/4 v0, 0x0

    :goto_7
    if-eqz v11, :cond_11

    const/4 v9, 0x1

    goto :goto_8

    :cond_11
    const/4 v9, 0x0

    :goto_8
    or-int/2addr v0, v9

    if-eqz v0, :cond_14

    .line 3288
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    int-to-byte v9, v11

    aput-byte v9, v0, v22

    add-int/lit8 v0, v22, 0x1

    if-ne v0, v8, :cond_12

    goto :goto_9

    :cond_12
    const/4 v9, 0x0

    .line 3292
    aget-byte v11, v14, v9

    if-nez v11, :cond_13

    :goto_9
    move/from16 v22, v0

    goto :goto_a

    :cond_13
    move/from16 v22, v0

    :cond_14
    if-ltz v4, :cond_15

    .line 3297
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int v0, v0

    if-le v0, v4, :cond_15

    goto :goto_a

    :cond_15
    const/16 v15, 0x44

    if-eq v1, v15, :cond_16

    .line 3301
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-gtz v0, :cond_16

    goto :goto_a

    .line 3303
    :cond_16
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const/4 v9, 0x1

    sub-int/2addr v0, v9

    iput v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v7, v7, -0x1

    move-object/from16 v0, p0

    move/from16 v16, v10

    move-object/from16 v15, v17

    move/from16 v9, v23

    const/16 v10, 0x44

    const/4 v11, 0x0

    goto :goto_2

    .line 3231
    :cond_17
    aget-byte v15, v14, v0

    if-le v15, v9, :cond_18

    const/4 v0, 0x0

    .line 3249
    aget-byte v9, v14, v0

    move v15, v9

    const/16 v0, 0x49

    const/4 v9, 0x1

    goto/16 :goto_16

    :cond_18
    add-int/lit8 v16, v16, -0x1

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v15, v17

    move/from16 v9, v23

    goto :goto_4

    :cond_19
    const/4 v0, 0x1

    add-int/2addr v11, v0

    .line 3241
    iget-object v7, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    int-to-byte v8, v11

    aput-byte v8, v7, v22

    add-int/lit8 v22, v22, 0x1

    const/4 v0, 0x0

    .line 3243
    aput-byte v0, v14, v0

    :goto_a
    if-nez v22, :cond_1a

    const/16 v0, 0x49

    const/4 v9, 0x1

    goto :goto_b

    :cond_1a
    move/from16 v9, v22

    const/16 v0, 0x49

    :goto_b
    if-ne v1, v0, :cond_1b

    const/4 v0, 0x1

    goto :goto_c

    :cond_1b
    const/4 v0, 0x0

    :goto_c
    const/16 v7, 0x52

    if-ne v1, v7, :cond_1c

    const/4 v8, 0x1

    goto :goto_d

    :cond_1c
    const/4 v8, 0x0

    :goto_d
    or-int/2addr v0, v8

    if-eqz v0, :cond_26

    .line 3317
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int v8, v9, v0

    if-gt v8, v5, :cond_25

    if-ne v1, v7, :cond_27

    .line 3323
    iget-object v1, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    const/4 v4, 0x0

    aget-byte v1, v1, v4

    if-nez v1, :cond_1d

    .line 3324
    invoke-static {v6}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    invoke-direct {v0, v3, v4}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 3325
    :cond_1d
    aget-byte v1, v14, v4

    if-nez v1, :cond_1e

    .line 3326
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    return-object v0

    .line 3327
    :cond_1e
    iget-byte v1, v6, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iput-byte v1, v12, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 3332
    iget-object v1, v6, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v1

    sub-int/2addr v13, v1

    sub-int/2addr v0, v13

    .line 3333
    iget v1, v6, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v0, v1

    iput v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v0, v10, -0x1

    :goto_e
    const/4 v1, 0x1

    if-lt v0, v1, :cond_23

    .line 3342
    iget v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v4, v6, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ge v1, v4, :cond_1f

    const/4 v1, 0x1

    goto :goto_f

    :cond_1f
    const/4 v1, 0x0

    :goto_f
    iget v4, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v5, v2, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ge v4, v5, :cond_20

    const/4 v4, 0x1

    goto :goto_10

    :cond_20
    const/4 v4, 0x0

    :goto_10
    and-int/2addr v1, v4

    if-nez v1, :cond_21

    goto :goto_11

    .line 3344
    :cond_21
    aget-byte v1, v14, v0

    if-eqz v1, :cond_22

    goto :goto_11

    :cond_22
    add-int/lit8 v10, v10, -0x1

    .line 3347
    iget v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const/4 v4, 0x1

    add-int/2addr v1, v4

    iput v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    .line 3350
    :cond_23
    :goto_11
    array-length v0, v14

    if-ge v10, v0, :cond_24

    .line 3351
    new-array v0, v10, [B

    const/4 v1, 0x0

    .line 3352
    invoke-static {v14, v1, v0, v1, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v14, v0

    goto :goto_12

    :cond_24
    const/4 v1, 0x0

    .line 3355
    :goto_12
    iput-object v14, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3356
    invoke-direct {v12, v3, v1}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 3318
    :cond_25
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Integer overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_26
    const/4 v1, 0x0

    .line 3366
    aget-byte v0, v14, v1

    if-eqz v0, :cond_27

    .line 3367
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    add-int/lit8 v1, v9, -0x1

    aget-byte v2, v0, v1

    .line 3368
    rem-int/lit8 v5, v2, 0x5

    if-nez v5, :cond_27

    const/4 v5, 0x1

    add-int/2addr v2, v5

    int-to-byte v2, v2

    .line 3369
    aput-byte v2, v0, v1

    :cond_27
    if-ltz v4, :cond_2a

    .line 3378
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    if-eq v9, v1, :cond_28

    .line 3380
    iget v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    array-length v0, v0

    sub-int/2addr v0, v9

    sub-int/2addr v1, v0

    iput v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 3382
    :cond_28
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, v0

    iget v1, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int v1, v1

    sub-int/2addr v1, v4

    sub-int/2addr v0, v1

    .line 3383
    iget v1, v3, Lcom/ibm/icu/math/MathContext;->roundingMode:I

    invoke-direct {v12, v0, v1}, Lcom/ibm/icu/math/BigDecimal;->round(II)Lcom/ibm/icu/math/BigDecimal;

    .line 3386
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int v1, v4

    if-eq v0, v1, :cond_29

    .line 3387
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object v0

    iput-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3388
    iget v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v0, v2

    iput v0, v12, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_13

    :cond_29
    const/4 v2, 0x1

    .line 3390
    :goto_13
    invoke-direct {v12, v3, v2}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 3395
    :cond_2a
    iget-object v0, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    if-ne v9, v1, :cond_2b

    .line 3396
    invoke-direct {v12, v3}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    :goto_14
    const/4 v9, 0x1

    goto :goto_15

    :cond_2b
    const/4 v15, 0x0

    .line 3399
    aget-byte v1, v0, v15

    if-nez v1, :cond_2c

    .line 3400
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    return-object v0

    .line 3404
    :cond_2c
    new-array v1, v9, [B

    .line 3405
    invoke-static {v0, v15, v1, v15, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3406
    iput-object v1, v12, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    goto :goto_14

    .line 3408
    :goto_15
    invoke-direct {v12, v3, v9}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0

    :cond_2d
    move/from16 v23, v9

    move-object/from16 v17, v15

    const/16 v0, 0x49

    const/4 v9, 0x1

    const/4 v15, 0x0

    .line 3253
    aget-byte v16, v14, v15

    mul-int/lit8 v15, v16, 0xa

    if-le v10, v9, :cond_2e

    .line 3255
    aget-byte v16, v14, v9

    add-int v15, v15, v16

    :cond_2e
    :goto_16
    mul-int/lit8 v15, v15, 0xa

    .line 3258
    div-int v15, v15, v23

    if-nez v15, :cond_2f

    const/4 v15, 0x1

    :cond_2f
    add-int/2addr v11, v15

    neg-int v15, v15

    const/16 v20, 0x1

    move/from16 v19, v15

    move-object/from16 v21, v17

    const/16 v24, 0x44

    move-object v15, v14

    move/from16 v16, v10

    move/from16 v18, v7

    .line 3263
    invoke-static/range {v15 .. v20}, Lcom/ibm/icu/math/BigDecimal;->byteaddsub([BI[BIIZ)[B

    move-result-object v14

    const/4 v15, 0x0

    .line 3264
    aget-byte v16, v14, v15

    if-eqz v16, :cond_30

    move-object/from16 v0, p0

    move-object/from16 v15, v21

    move/from16 v9, v23

    goto/16 :goto_3

    :cond_30
    add-int/lit8 v15, v10, -0x2

    move v0, v10

    const/4 v10, 0x0

    :goto_17
    if-gt v10, v15, :cond_32

    .line 3274
    aget-byte v16, v14, v10

    if-eqz v16, :cond_31

    goto :goto_18

    :cond_31
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_17

    :cond_32
    :goto_18
    if-nez v10, :cond_33

    const/4 v15, 0x0

    goto :goto_19

    :cond_33
    const/4 v15, 0x0

    .line 3282
    invoke-static {v14, v10, v14, v15, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_19
    move v10, v0

    move-object/from16 v15, v21

    move/from16 v9, v23

    move-object/from16 v0, p0

    goto/16 :goto_3

    .line 3145
    :cond_34
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Divide by 0"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    goto :goto_1b

    :goto_1a
    throw v0

    :goto_1b
    goto :goto_1a
.end method

.method private static final extend([BI)[B
    .locals 2

    .line 3436
    array-length v0, p0

    if-ne v0, p1, :cond_0

    return-object p0

    .line 3438
    :cond_0
    new-array p1, p1, [B

    .line 3439
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1
.end method

.method private finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;
    .locals 7

    .line 3788
    iget v0, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-eqz v0, :cond_0

    .line 3789
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, v0

    iget v1, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-le v0, v1, :cond_0

    .line 3790
    invoke-direct {p0, p1}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_3

    .line 3796
    iget p2, p1, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz p2, :cond_3

    .line 3797
    iget-object p2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p2, p2

    add-int/lit8 v2, p2, -0x1

    :goto_0
    if-lt v2, v0, :cond_2

    .line 3802
    iget-object v3, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v3, v3, v2

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, -0x1

    .line 3805
    iget v3, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 3808
    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v3, v2

    if-ge p2, v3, :cond_3

    .line 3809
    new-array v3, p2, [B

    .line 3810
    invoke-static {v2, v1, v3, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3811
    iput-object v3, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3815
    :cond_3
    iput-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    .line 3819
    iget-object p2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p2, p2

    const/4 v2, 0x0

    :goto_2
    const-string v3, "Exponent Overflow: "

    const v4, -0x3b9ac9ff

    if-lez p2, :cond_e

    .line 3822
    iget-object v5, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v6, v5, v2

    if-eqz v6, :cond_d

    if-lez v2, :cond_4

    .line 3827
    array-length p2, v5

    sub-int/2addr p2, v2

    new-array p2, p2, [B

    .line 3828
    array-length v6, v5

    sub-int/2addr v6, v2

    invoke-static {v5, v2, p2, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3830
    iput-object p2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3834
    :cond_4
    iget p2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget-object v2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v2

    add-int/2addr p2, v2

    const v2, 0x3b9ac9ff

    if-lez p2, :cond_6

    .line 3836
    iget v5, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-le p2, v5, :cond_5

    .line 3837
    iget v5, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-eqz v5, :cond_5

    .line 3838
    iget p1, p1, Lcom/ibm/icu/math/MathContext;->form:I

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    :cond_5
    add-int/lit8 p1, p2, -0x1

    if-gt p1, v2, :cond_7

    return-object p0

    :cond_6
    const/4 v5, -0x5

    if-ge p2, v5, :cond_7

    .line 3842
    iget p1, p1, Lcom/ibm/icu/math/MathContext;->form:I

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    :cond_7
    add-int/lit8 p2, p2, -0x1

    if-ge p2, v4, :cond_8

    const/4 p1, 0x1

    goto :goto_3

    :cond_8
    const/4 p1, 0x0

    :goto_3
    if-le p2, v2, :cond_9

    goto :goto_4

    :cond_9
    const/4 v0, 0x0

    :goto_4
    or-int/2addr p1, v0

    if-eqz p1, :cond_c

    .line 3848
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    const/4 v0, 0x2

    if-ne p1, v0, :cond_b

    .line 3849
    rem-int/lit8 p1, p2, 0x3

    if-gez p1, :cond_a

    add-int/lit8 p1, p1, 0x3

    :cond_a
    sub-int/2addr p2, p1

    if-lt p2, v4, :cond_b

    if-gt p2, v2, :cond_b

    goto :goto_5

    .line 3858
    :cond_b
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    :goto_5
    return-object p0

    :cond_d
    add-int/lit8 p2, p2, -0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3867
    :cond_e
    iput-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 3869
    iget p1, p1, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz p1, :cond_f

    .line 3870
    iput v1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_6

    .line 3871
    :cond_f
    iget p1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-lez p1, :cond_10

    .line 3872
    iput v1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_6

    :cond_10
    if-lt p1, v4, :cond_11

    .line 3879
    :goto_6
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    iget-object p1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    return-object p0

    .line 3876
    :cond_11
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    goto :goto_8

    :goto_7
    throw p1

    :goto_8
    goto :goto_7
.end method

.method private intcheck(II)I
    .locals 3

    .line 3086
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->intValueExact()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-le v0, p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    or-int/2addr p1, v1

    if-nez p1, :cond_2

    return v0

    .line 3089
    :cond_2
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Conversion overflow: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private layout()[C
    .locals 11

    .line 2959
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    new-array v2, v1, [C

    .line 2961
    array-length v0, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x30

    const/4 v6, 0x1

    if-lez v0, :cond_0

    .line 2964
    iget-object v7, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v7, v7, v4

    add-int/2addr v7, v5

    int-to-char v5, v7

    aput-char v5, v2, v4

    add-int/lit8 v0, v0, -0x1

    add-int/2addr v4, v6

    goto :goto_0

    .line 2968
    :cond_0
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    const/16 v4, 0x2e

    const/16 v7, 0x2d

    const/4 v8, -0x1

    if-eqz v0, :cond_9

    .line 2969
    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit8 v9, v1, 0xf

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2970
    iget-byte v9, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ne v9, v8, :cond_1

    .line 2971
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2972
    :cond_1
    iget v8, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v8, v1

    sub-int/2addr v8, v6

    .line 2974
    iget-byte v9, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-ne v9, v6, :cond_2

    .line 2975
    aget-char v5, v2, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-le v1, v6, :cond_5

    .line 2977
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v6

    invoke-virtual {v0, v2, v6, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2980
    :cond_2
    rem-int/lit8 v9, v8, 0x3

    if-gez v9, :cond_3

    add-int/lit8 v9, v9, 0x3

    :cond_3
    sub-int/2addr v8, v9

    add-int/2addr v9, v6

    if-lt v9, v1, :cond_4

    .line 2986
    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    sub-int/2addr v9, v1

    :goto_1
    if-lez v9, :cond_5

    .line 2990
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, -0x1

    goto :goto_1

    .line 2994
    :cond_4
    invoke-virtual {v0, v2, v3, v9}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v9

    invoke-virtual {v0, v2, v9, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    if-eqz v8, :cond_7

    if-gez v8, :cond_6

    neg-int v8, v8

    goto :goto_3

    :cond_6
    const/16 v7, 0x2b

    :goto_3
    const/16 v1, 0x45

    .line 3004
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3006
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    new-array v1, v1, [C

    .line 3007
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_8

    .line 3009
    invoke-virtual {v0, v3, v2, v1, v3}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    :cond_8
    return-object v1

    .line 3015
    :cond_9
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-nez v0, :cond_b

    .line 3016
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ltz v0, :cond_a

    return-object v2

    :cond_a
    add-int/lit8 v0, v1, 0x1

    .line 3018
    new-array v0, v0, [C

    .line 3019
    aput-char v7, v0, v3

    .line 3020
    invoke-static {v2, v3, v0, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 3025
    :cond_b
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ne v0, v8, :cond_c

    const/4 v0, 0x1

    goto :goto_4

    :cond_c
    const/4 v0, 0x0

    .line 3030
    :goto_4
    iget v8, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int v9, v8, v1

    if-ge v9, v6, :cond_f

    add-int/lit8 v10, v0, 0x2

    sub-int v8, v10, v8

    .line 3034
    new-array v8, v8, [C

    if-eqz v0, :cond_d

    .line 3036
    aput-char v7, v8, v3

    .line 3037
    :cond_d
    aput-char v5, v8, v0

    add-int/2addr v0, v6

    .line 3038
    aput-char v4, v8, v0

    neg-int v0, v9

    move v4, v10

    :goto_5
    if-lez v0, :cond_e

    .line 3043
    aput-char v5, v8, v4

    add-int/lit8 v0, v0, -0x1

    add-int/2addr v4, v6

    goto :goto_5

    :cond_e
    sub-int/2addr v10, v9

    .line 3046
    invoke-static {v2, v3, v8, v10, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v8

    :cond_f
    if-le v9, v1, :cond_12

    add-int v4, v0, v9

    .line 3053
    new-array v4, v4, [C

    if-eqz v0, :cond_10

    .line 3055
    aput-char v7, v4, v3

    .line 3056
    :cond_10
    invoke-static {v2, v3, v4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v9, v1

    add-int/2addr v0, v1

    :goto_6
    if-lez v9, :cond_11

    .line 3061
    aput-char v5, v4, v0

    add-int/lit8 v9, v9, -0x1

    add-int/2addr v0, v6

    goto :goto_6

    :cond_11
    return-object v4

    :cond_12
    add-int/lit8 v5, v0, 0x1

    add-int/2addr v5, v1

    .line 3069
    new-array v5, v5, [C

    if-eqz v0, :cond_13

    .line 3071
    aput-char v7, v5, v3

    .line 3072
    :cond_13
    invoke-static {v2, v3, v5, v0, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v0, v9

    .line 3073
    aput-char v4, v5, v0

    add-int/2addr v0, v6

    sub-int/2addr v1, v9

    .line 3074
    invoke-static {v2, v9, v5, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v5
.end method

.method private round(II)Lcom/ibm/icu/math/BigDecimal;
    .locals 11

    .line 3653
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    sub-int/2addr v1, p1

    if-gtz v1, :cond_0

    return-object p0

    .line 3657
    :cond_0
    iget v2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 3658
    iget-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez p1, :cond_1

    .line 3662
    new-array v4, p1, [B

    iput-object v4, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3663
    invoke-static {v0, v3, v4, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3665
    aget-byte v4, v0, p1

    const/4 v10, 0x1

    goto :goto_1

    .line 3667
    :cond_1
    sget-object v4, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    iget-object v4, v4, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object v4, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3668
    iput-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez p1, :cond_2

    .line 3671
    aget-byte v4, v0, v3

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    const/4 v10, 0x0

    :goto_1
    const/4 v5, 0x4

    const/4 v6, 0x5

    if-ne p2, v5, :cond_3

    if-lt v4, v6, :cond_e

    goto/16 :goto_3

    :cond_3
    const/4 v5, 0x7

    if-ne p2, v5, :cond_5

    .line 3685
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    .line 3686
    :cond_4
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string p2, "Rounding necessary"

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    if-ne p2, v6, :cond_7

    if-le v4, v6, :cond_6

    goto :goto_3

    :cond_6
    if-ne v4, v6, :cond_e

    add-int/2addr p1, v2

    .line 3691
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3

    :cond_7
    const/4 v5, 0x6

    const/4 v7, 0x2

    if-ne p2, v5, :cond_a

    if-le v4, v6, :cond_8

    goto :goto_3

    :cond_8
    if-ne v4, v6, :cond_e

    add-int/2addr p1, v2

    .line 3697
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_3

    .line 3700
    :cond_9
    iget-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p2, p1

    sub-int/2addr p2, v2

    aget-byte p1, p1, p2

    rem-int/2addr p1, v7

    if-ne p1, v2, :cond_e

    goto :goto_3

    :cond_a
    if-ne p2, v2, :cond_b

    goto :goto_2

    :cond_b
    if-nez p2, :cond_c

    .line 3706
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3

    :cond_c
    if-ne p2, v7, :cond_d

    if-lez v1, :cond_e

    .line 3710
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3

    :cond_d
    const/4 v4, 0x3

    if-ne p2, v4, :cond_14

    if-gez v1, :cond_e

    .line 3714
    invoke-static {v0, p1}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3

    :cond_e
    :goto_2
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_12

    .line 3724
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez p1, :cond_f

    .line 3726
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    iget-object p1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    int-to-byte p1, v1

    .line 3727
    iput-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_5

    :cond_f
    const/4 p2, -0x1

    if-ne p1, p2, :cond_10

    neg-int p1, v1

    move v9, p1

    goto :goto_4

    :cond_10
    move v9, v1

    .line 3732
    :goto_4
    iget-object v5, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v6, v5

    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    iget-object v7, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    const/4 v8, 0x1

    invoke-static/range {v5 .. v10}, Lcom/ibm/icu/math/BigDecimal;->byteaddsub([BI[BIIZ)[B

    move-result-object p1

    .line 3733
    array-length p2, p1

    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v0

    if-le p2, v1, :cond_11

    .line 3735
    iget p2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr p2, v2

    iput p2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 3737
    array-length p2, v0

    invoke-static {p1, v3, v0, v3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_5

    .line 3740
    :cond_11
    iput-object p1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 3745
    :cond_12
    :goto_5
    iget p1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const p2, 0x3b9ac9ff

    if-gt p1, p2, :cond_13

    return-object p0

    .line 3746
    :cond_13
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Exponent Overflow: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3717
    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad round value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 3632
    iget v0, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    iget p1, p1, Lcom/ibm/icu/math/MathContext;->roundingMode:I

    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/math/BigDecimal;->round(II)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public static valueOf(D)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 2880
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    new-instance v1, Ljava/lang/Double;

    invoke-direct {v1, p0, p1}, Ljava/lang/Double;-><init>(D)V

    invoke-virtual {v1}, Ljava/lang/Double;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static valueOf(J)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    const/4 v0, 0x0

    .line 2893
    invoke-static {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->valueOf(JI)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(JI)Lcom/ibm/icu/math/BigDecimal;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    .line 2918
    sget-object p0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1

    cmp-long v2, p0, v0

    if-nez v2, :cond_1

    .line 2920
    sget-object p0, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0xa

    cmp-long v2, p0, v0

    if-nez v2, :cond_2

    .line 2922
    sget-object p0, Lcom/ibm/icu/math/BigDecimal;->TEN:Lcom/ibm/icu/math/BigDecimal;

    goto :goto_0

    .line 2924
    :cond_2
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v0, p0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(J)V

    move-object p0, v0

    :goto_0
    if-nez p2, :cond_3

    return-object p0

    :cond_3
    if-ltz p2, :cond_4

    .line 2931
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p0

    neg-int p1, p2

    .line 2932
    iput p1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    return-object p0

    .line 2930
    :cond_4
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Negative scale: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abs()Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 955
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/math/BigDecimal;->abs(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public abs(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 971
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 972
    invoke-virtual {p0, p1}, Lcom/ibm/icu/math/BigDecimal;->negate(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 973
    :cond_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public add(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 990
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->add(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public add(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1024
    iget-boolean v3, v2, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v3, :cond_0

    .line 1025
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1030
    :cond_0
    iget-byte v3, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v3, :cond_1

    .line 1031
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz v3, :cond_1

    .line 1032
    invoke-virtual/range {p1 .. p2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 1033
    :cond_1
    iget-byte v3, v1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v3, :cond_2

    .line 1034
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz v3, :cond_2

    .line 1035
    invoke-virtual {v0, v2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 1038
    :cond_2
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->digits:I

    if-lez v3, :cond_4

    .line 1040
    iget-object v4, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v4, v4

    if-le v4, v3, :cond_3

    .line 1041
    invoke-static/range {p0 .. p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v4

    invoke-direct {v4, v2}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v4

    goto :goto_0

    :cond_3
    move-object v4, v0

    .line 1042
    :goto_0
    iget-object v5, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v5, v5

    if-le v5, v3, :cond_5

    .line 1043
    invoke-static/range {p1 .. p1}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    invoke-direct {v1, v2}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    goto :goto_1

    :cond_4
    move-object v4, v0

    .line 1047
    :cond_5
    :goto_1
    new-instance v5, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v5}, Lcom/ibm/icu/math/BigDecimal;-><init>()V

    .line 1057
    iget-object v6, v4, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1058
    array-length v7, v6

    .line 1059
    iget-object v8, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1060
    array-length v9, v8

    .line 1063
    iget v10, v4, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v11, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-ne v10, v11, :cond_6

    .line 1065
    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto/16 :goto_2

    :cond_6
    if-le v10, v11, :cond_a

    add-int v14, v7, v10

    sub-int/2addr v14, v11

    add-int v11, v9, v3

    add-int/2addr v11, v13

    if-lt v14, v11, :cond_8

    if-lez v3, :cond_8

    .line 1075
    iput-object v6, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1076
    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 1077
    iget-byte v1, v4, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ge v7, v3, :cond_7

    .line 1079
    iget-object v1, v4, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    invoke-static {v1, v3}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object v1

    iput-object v1, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1080
    iget v1, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v3, v7

    sub-int/2addr v1, v3

    iput v1, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 1082
    :cond_7
    invoke-direct {v5, v2, v12}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 1085
    :cond_8
    iget v10, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v11, v3, 0x1

    if-le v14, v11, :cond_9

    if-lez v3, :cond_9

    sub-int/2addr v14, v3

    sub-int/2addr v14, v13

    sub-int/2addr v9, v14

    add-int/2addr v10, v14

    .line 1091
    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    move v14, v11

    :cond_9
    if-le v14, v7, :cond_e

    move v7, v14

    goto :goto_2

    :cond_a
    add-int v14, v9, v11

    sub-int/2addr v14, v10

    add-int v10, v7, v3

    add-int/2addr v10, v13

    if-lt v14, v10, :cond_c

    if-lez v3, :cond_c

    .line 1101
    iput-object v8, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1102
    iput v11, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 1103
    iget-byte v4, v1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iput-byte v4, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ge v9, v3, :cond_b

    .line 1105
    iget-object v1, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    invoke-static {v1, v3}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object v1

    iput-object v1, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1106
    iget v1, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v3, v9

    sub-int/2addr v1, v3

    iput v1, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 1108
    :cond_b
    invoke-direct {v5, v2, v12}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    .line 1111
    :cond_c
    iget v10, v4, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 v11, v3, 0x1

    if-le v14, v11, :cond_d

    if-lez v3, :cond_d

    sub-int/2addr v14, v3

    sub-int/2addr v14, v13

    sub-int/2addr v7, v14

    add-int/2addr v10, v14

    .line 1117
    iput v10, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    move v14, v11

    :cond_d
    if-le v14, v9, :cond_e

    move v9, v14

    .line 1130
    :cond_e
    :goto_2
    iget-byte v3, v4, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v3, :cond_f

    .line 1131
    iput-byte v13, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_3

    .line 1133
    :cond_f
    iput-byte v3, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 1134
    :goto_3
    iget-byte v3, v4, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v10, -0x1

    if-ne v3, v10, :cond_10

    const/4 v3, 0x1

    goto :goto_4

    :cond_10
    const/4 v3, 0x0

    :goto_4
    iget-byte v11, v1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ne v11, v10, :cond_11

    const/4 v11, 0x1

    goto :goto_5

    :cond_11
    const/4 v11, 0x0

    :goto_5
    if-ne v3, v11, :cond_12

    move-object v13, v6

    move v14, v7

    move-object v15, v8

    move/from16 v16, v9

    const/16 v17, 0x1

    goto :goto_e

    .line 1145
    :cond_12
    iget-byte v1, v1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v1, :cond_13

    goto :goto_c

    :cond_13
    if-ge v7, v9, :cond_14

    const/4 v1, 0x1

    goto :goto_6

    :cond_14
    const/4 v1, 0x0

    .line 1147
    :goto_6
    iget-byte v3, v4, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v3, :cond_15

    const/4 v3, 0x1

    goto :goto_7

    :cond_15
    const/4 v3, 0x0

    :goto_7
    or-int/2addr v1, v3

    if-eqz v1, :cond_16

    .line 1154
    iget-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int v1, v1

    int-to-byte v1, v1

    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    goto :goto_b

    :cond_16
    if-le v7, v9, :cond_17

    goto :goto_c

    .line 1162
    :cond_17
    array-length v1, v6

    sub-int/2addr v1, v13

    .line 1163
    array-length v3, v8

    sub-int/2addr v3, v13

    const/4 v4, 0x0

    const/4 v11, 0x0

    :goto_8
    if-gt v4, v1, :cond_18

    .line 1167
    aget-byte v13, v6, v4

    goto :goto_9

    :cond_18
    if-le v11, v3, :cond_19

    .line 1170
    iget v1, v2, Lcom/ibm/icu/math/MathContext;->form:I

    if-eqz v1, :cond_1b

    .line 1171
    sget-object v1, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    return-object v1

    :cond_19
    const/4 v13, 0x0

    :goto_9
    if-gt v11, v3, :cond_1a

    .line 1178
    aget-byte v14, v8, v11

    goto :goto_a

    :cond_1a
    const/4 v14, 0x0

    :goto_a
    if-eq v13, v14, :cond_1c

    if-ge v13, v14, :cond_1b

    .line 1189
    iget-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int v1, v1

    int-to-byte v1, v1

    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    :goto_b
    move-object v15, v6

    move/from16 v16, v7

    move-object v13, v8

    move v14, v9

    goto :goto_d

    :cond_1b
    :goto_c
    move-object v13, v6

    move v14, v7

    move-object v15, v8

    move/from16 v16, v9

    :goto_d
    const/16 v17, -0x1

    :goto_e
    const/16 v18, 0x0

    .line 1207
    invoke-static/range {v13 .. v18}, Lcom/ibm/icu/math/BigDecimal;->byteaddsub([BI[BIIZ)[B

    move-result-object v1

    iput-object v1, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1211
    invoke-direct {v5, v2, v12}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v11, v11, 0x1

    goto :goto_8
.end method

.method public byteValueExact()B
    .locals 5

    .line 1923
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->intValueExact()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x7f

    if-le v0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, -0x80

    if-ge v0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    or-int/2addr v1, v3

    if-nez v1, :cond_2

    int-to-byte v0, v0

    return v0

    .line 1925
    :cond_2
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Conversion overflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public compareTo(Lcom/ibm/icu/math/BigDecimal;)I
    .locals 1

    .line 1227
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->compareTo(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)I
    .locals 6

    .line 1263
    iget-boolean v0, p2, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v0, :cond_0

    .line 1264
    iget v0, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1266
    :cond_0
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iget-byte v1, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v4, p1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_a

    .line 1268
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, v0

    .line 1269
    iget-object v1, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v4, v1

    if-ge v0, v4, :cond_3

    .line 1270
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int p1, p1

    int-to-byte p1, p1

    return p1

    .line 1271
    :cond_3
    array-length v1, v1

    if-le v0, v1, :cond_4

    .line 1272
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    return p1

    .line 1277
    :cond_4
    iget v1, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    if-gt v0, v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    iget v4, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    if-nez v4, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    or-int/2addr v1, v2

    if-eqz v1, :cond_c

    const/4 p2, 0x0

    :goto_4
    if-lez v0, :cond_9

    .line 1282
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v2, v1, p2

    iget-object v4, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v5, v4, p2

    if-ge v2, v5, :cond_7

    .line 1283
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int p1, p1

    int-to-byte p1, p1

    return p1

    .line 1284
    :cond_7
    aget-byte v1, v1, p2

    aget-byte v2, v4, p2

    if-le v1, v2, :cond_8

    .line 1285
    iget-byte p1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    return p1

    :cond_8
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_9
    return v3

    .line 1293
    :cond_a
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iget-byte v1, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ge v0, v1, :cond_b

    const/4 p1, -0x1

    return p1

    :cond_b
    if-le v0, v1, :cond_c

    return v2

    .line 1299
    :cond_c
    invoke-static {p1}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    .line 1300
    iget-byte v0, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int v0, v0

    int-to-byte v0, v0

    iput-byte v0, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 1301
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/math/BigDecimal;->add(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    iget-byte p1, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 222
    check-cast p1, Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/math/BigDecimal;->compareTo(Lcom/ibm/icu/math/BigDecimal;)I

    move-result p1

    return p1
.end method

.method public divide(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 3

    .line 1320
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/16 v1, 0x44

    const/4 v2, -0x1

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public divide(Lcom/ibm/icu/math/BigDecimal;I)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 1346
    new-instance v0, Lcom/ibm/icu/math/MathContext;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, p2}, Lcom/ibm/icu/math/MathContext;-><init>(IIZI)V

    const/16 p2, 0x44

    const/4 v1, -0x1

    .line 1348
    invoke-direct {p0, p2, p1, v0, v1}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public divide(Lcom/ibm/icu/math/BigDecimal;II)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    if-ltz p2, :cond_0

    .line 1380
    new-instance v0, Lcom/ibm/icu/math/MathContext;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, p3}, Lcom/ibm/icu/math/MathContext;-><init>(IIZI)V

    const/16 p3, 0x44

    .line 1381
    invoke-direct {p0, p3, p1, v0, p2}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 1379
    :cond_0
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Negative scale: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public divide(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    const/16 v0, 0x44

    const/4 v1, -0x1

    .line 1398
    invoke-direct {p0, v0, p1, p2, v1}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public divideInteger(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 3

    .line 1415
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/16 v1, 0x49

    const/4 v2, 0x0

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public divideInteger(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    const/16 v0, 0x49

    const/4 v1, 0x0

    .line 1434
    invoke-direct {p0, v0, p1, p2, v1}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public doubleValue()D
    .locals 2

    .line 1945
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1976
    :cond_0
    instance-of v1, p1, Lcom/ibm/icu/math/BigDecimal;

    if-nez v1, :cond_1

    return v0

    .line 1978
    :cond_1
    check-cast p1, Lcom/ibm/icu/math/BigDecimal;

    .line 1979
    iget-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iget-byte v2, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-eq v1, v2, :cond_2

    return v0

    .line 1981
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v1

    iget-object v2, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v4, p1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ne v2, v4, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    and-int/2addr v1, v2

    iget-byte v2, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    iget-byte v4, p1, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-ne v2, v4, :cond_5

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    and-int/2addr v1, v2

    if-eqz v1, :cond_7

    .line 1986
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v1

    const/4 v2, 0x0

    :goto_3
    if-lez v1, :cond_a

    .line 1989
    iget-object v4, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v4, v4, v2

    iget-object v5, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v5, v5, v2

    if-eq v4, v5, :cond_6

    return v0

    :cond_6
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1994
    :cond_7
    invoke-direct {p0}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object v1

    .line 1995
    invoke-direct {p1}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object p1

    .line 1996
    array-length v2, v1

    array-length v4, p1

    if-eq v2, v4, :cond_8

    return v0

    .line 2000
    :cond_8
    array-length v2, v1

    const/4 v4, 0x0

    :goto_4
    if-lez v2, :cond_a

    .line 2003
    aget-char v5, v1, v4

    aget-char v6, p1, v4

    if-eq v5, v6, :cond_9

    return v0

    :cond_9
    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_a
    return v3
.end method

.method public floatValue()F
    .locals 1

    .line 2025
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public format(II)Ljava/lang/String;
    .locals 7

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x4

    move-object v0, p0

    move v1, p1

    move v2, p2

    .line 2069
    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/math/BigDecimal;->format(IIIIII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public format(IIIIII)Ljava/lang/String;
    .locals 9

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p1, v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez p1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v3, v4

    const-string v4, "format"

    if-eqz v3, :cond_2

    .line 2159
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v4, v2, v3}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_2
    const/4 v3, 0x2

    if-ge p2, v0, :cond_3

    .line 2161
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v3, v5}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_3
    if-ge p3, v0, :cond_4

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    if-nez p3, :cond_5

    const/4 v6, 0x1

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    :goto_3
    or-int/2addr v5, v6

    const/4 v6, 0x3

    if-eqz v5, :cond_6

    .line 2163
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v6, v5}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_6
    const/4 v5, 0x4

    if-ge p4, v0, :cond_7

    .line 2165
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v4, v5, v7}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_7
    if-ne p5, v2, :cond_8

    goto :goto_4

    :cond_8
    if-ne p5, v3, :cond_9

    goto :goto_4

    :cond_9
    if-ne p5, v0, :cond_a

    const/4 p5, 0x1

    goto :goto_4

    :cond_a
    const/4 v7, 0x5

    .line 2173
    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v4, v7, v8}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :goto_4
    if-eq p6, v5, :cond_c

    if-ne p6, v0, :cond_b

    const/4 p6, 0x4

    goto :goto_5

    .line 2183
    :cond_b
    :try_start_0
    new-instance v5, Lcom/ibm/icu/math/MathContext;

    const/16 v7, 0x9

    invoke-direct {v5, v7, v2, v1, p6}, Lcom/ibm/icu/math/MathContext;-><init>(IIZI)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    const/4 v5, 0x6

    .line 2185
    invoke-static {p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v4, v5, v7}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    .line 2189
    :cond_c
    :goto_5
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v5

    if-ne p4, v0, :cond_d

    .line 2201
    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    goto :goto_6

    .line 2202
    :cond_d
    iget-byte v0, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-nez v0, :cond_e

    .line 2203
    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    goto :goto_6

    .line 2206
    :cond_e
    iget v0, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget-object v7, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v7, v7

    add-int/2addr v0, v7

    if-le v0, p4, :cond_f

    int-to-byte p4, p5

    .line 2208
    iput-byte p4, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    goto :goto_6

    :cond_f
    const/4 p4, -0x5

    if-ge v0, p4, :cond_10

    int-to-byte p4, p5

    .line 2210
    iput-byte p4, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    goto :goto_6

    .line 2212
    :cond_10
    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    :goto_6
    if-ltz p2, :cond_1a

    .line 2225
    :cond_11
    :goto_7
    iget-byte p4, v5, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-nez p4, :cond_12

    .line 2226
    iget p4, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int p4, p4

    goto :goto_8

    :cond_12
    if-ne p4, v2, :cond_13

    .line 2228
    iget-object p4, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p4, p4

    sub-int/2addr p4, v2

    goto :goto_8

    .line 2230
    :cond_13
    iget p4, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget-object p5, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p5, p5

    add-int/2addr p4, p5

    sub-int/2addr p4, v2

    rem-int/2addr p4, v6

    if-gez p4, :cond_14

    add-int/lit8 p4, p4, 0x3

    :cond_14
    add-int/2addr p4, v2

    .line 2234
    iget-object p5, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, p5

    if-lt p4, v0, :cond_15

    const/4 p4, 0x0

    goto :goto_8

    .line 2237
    :cond_15
    array-length p5, p5

    sub-int p4, p5, p4

    :goto_8
    if-ne p4, p2, :cond_16

    goto :goto_9

    :cond_16
    if-ge p4, p2, :cond_18

    .line 2244
    iget-object p5, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p6, p5

    add-int/2addr p6, p2

    sub-int/2addr p6, p4

    invoke-static {p5, p6}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object p5

    .line 2245
    iput-object p5, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 2246
    iget p5, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr p2, p4

    sub-int/2addr p5, p2

    iput p5, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const p2, -0x3b9ac9ff

    if-lt p5, p2, :cond_17

    goto :goto_9

    .line 2248
    :cond_17
    new-instance p1, Ljava/lang/ArithmeticException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Exponent Overflow: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    sub-int/2addr p4, p2

    .line 2255
    iget-object p5, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, p5

    if-le p4, v0, :cond_19

    .line 2257
    sget-object p4, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    iget-object p4, p4, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    iput-object p4, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 2258
    iput-byte v1, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 2259
    iput v1, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_7

    .line 2264
    :cond_19
    array-length p5, p5

    sub-int/2addr p5, p4

    .line 2265
    iget v0, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 2266
    invoke-direct {v5, p5, p6}, Lcom/ibm/icu/math/BigDecimal;->round(II)Lcom/ibm/icu/math/BigDecimal;

    .line 2269
    iget p5, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr p5, v0

    if-ne p5, p4, :cond_11

    .line 2275
    :cond_1a
    :goto_9
    invoke-direct {v5}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object p2

    const/16 p4, 0x20

    const/16 p5, 0x45

    if-lez p1, :cond_20

    .line 2282
    array-length p6, p2

    const/4 v0, 0x0

    :goto_a
    if-lez p6, :cond_1d

    .line 2285
    aget-char v5, p2, v0

    const/16 v7, 0x2e

    if-ne v5, v7, :cond_1b

    goto :goto_b

    .line 2287
    :cond_1b
    aget-char v5, p2, v0

    if-ne v5, p5, :cond_1c

    goto :goto_b

    :cond_1c
    add-int/lit8 p6, p6, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1d
    :goto_b
    if-le v0, p1, :cond_1e

    .line 2294
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p6

    invoke-direct {p0, v4, v2, p6}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_1e
    if-ge v0, p1, :cond_20

    .line 2296
    array-length p6, p2

    add-int/2addr p6, p1

    sub-int/2addr p6, v0

    new-array p6, p6, [C

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    :goto_c
    if-lez p1, :cond_1f

    .line 2301
    aput-char p4, p6, v0

    add-int/lit8 p1, p1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 2304
    :cond_1f
    array-length p1, p2

    invoke-static {p2, v1, p6, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p2, p6

    :cond_20
    if-lez p3, :cond_27

    .line 2313
    array-length p1, p2

    sub-int/2addr p1, v2

    .line 2314
    array-length p6, p2

    sub-int/2addr p6, v2

    :goto_d
    if-lez p1, :cond_22

    .line 2316
    aget-char v0, p2, p6

    if-ne v0, p5, :cond_21

    goto :goto_e

    :cond_21
    add-int/lit8 p1, p1, -0x1

    add-int/lit8 p6, p6, -0x1

    goto :goto_d

    :cond_22
    :goto_e
    if-nez p6, :cond_24

    .line 2322
    array-length p1, p2

    add-int/2addr p1, p3

    add-int/2addr p1, v3

    new-array p1, p1, [C

    .line 2323
    array-length p5, p2

    invoke-static {p2, v1, p1, v1, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p3, v3

    .line 2326
    array-length p2, p2

    :goto_f
    if-lez p3, :cond_23

    .line 2328
    aput-char p4, p1, p2

    add-int/lit8 p3, p3, -0x1

    add-int/2addr p2, v2

    goto :goto_f

    :cond_23
    move-object p2, p1

    goto :goto_11

    .line 2333
    :cond_24
    array-length p1, p2

    sub-int/2addr p1, p6

    sub-int/2addr p1, v3

    if-le p1, p3, :cond_25

    .line 2335
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, v4, v6, p4}, Lcom/ibm/icu/math/BigDecimal;->badarg(Ljava/lang/String;ILjava/lang/String;)V

    :cond_25
    if-ge p1, p3, :cond_27

    .line 2337
    array-length p4, p2

    add-int/2addr p4, p3

    sub-int/2addr p4, p1

    new-array p4, p4, [C

    add-int/2addr p6, v3

    .line 2338
    invoke-static {p2, v1, p4, v1, p6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr p3, p1

    move p5, p6

    :goto_10
    if-lez p3, :cond_26

    const/16 v0, 0x30

    .line 2344
    aput-char v0, p4, p5

    add-int/lit8 p3, p3, -0x1

    add-int/lit8 p5, p5, 0x1

    goto :goto_10

    .line 2347
    :cond_26
    invoke-static {p2, p6, p4, p5, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p2, p4

    .line 2355
    :cond_27
    :goto_11
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 2373
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public intValue()I
    .locals 1

    .line 2388
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0
.end method

.method public intValueExact()I
    .locals 9

    .line 2410
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2413
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 2414
    iget v4, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const-string v5, "Conversion overflow: "

    const/16 v6, 0x9

    if-gez v4, :cond_3

    add-int/2addr v2, v4

    add-int/lit8 v4, v2, 0x1

    .line 2417
    invoke-static {v0, v4}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result v0

    if-eqz v0, :cond_2

    if-gez v2, :cond_1

    return v1

    :cond_1
    const/4 v4, 0x0

    goto :goto_0

    .line 2418
    :cond_2
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Decimal part non-zero: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    add-int v0, v4, v2

    if-gt v0, v6, :cond_9

    :goto_0
    add-int/2addr v4, v2

    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_1
    if-gt v0, v4, :cond_5

    mul-int/lit8 v7, v7, 0xa

    if-gt v0, v2, :cond_4

    .line 2435
    iget-object v8, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v8, v8, v0

    add-int/2addr v7, v8

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    if-ne v4, v6, :cond_7

    const v0, 0x3b9aca00

    .line 2443
    div-int v0, v7, v0

    .line 2444
    iget-object v2, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v4, v2, v1

    if-eq v0, v4, :cond_7

    const/high16 v0, -0x80000000

    if-ne v7, v0, :cond_6

    .line 2447
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v3, -0x1

    if-ne v0, v3, :cond_6

    .line 2448
    aget-byte v0, v2, v1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    return v7

    .line 2450
    :cond_6
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2455
    :cond_7
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ne v0, v3, :cond_8

    return v7

    :cond_8
    neg-int v0, v7

    return v0

    .line 2424
    :cond_9
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public longValue()J
    .locals 2

    .line 2472
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public longValueExact()J
    .locals 13

    .line 2493
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 2495
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v3, v0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 2496
    iget v5, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const-string v6, "Conversion overflow: "

    const/16 v7, 0x12

    const/4 v8, 0x0

    if-gez v5, :cond_4

    add-int/2addr v3, v5

    if-gez v3, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v3, 0x1

    .line 2503
    :goto_0
    iget-object v5, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    invoke-static {v5, v0}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result v0

    if-eqz v0, :cond_3

    if-gez v3, :cond_2

    return-wide v1

    :cond_2
    const/4 v5, 0x0

    goto :goto_1

    .line 2504
    :cond_3
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Decimal part non-zero: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2509
    :cond_4
    array-length v0, v0

    add-int/2addr v0, v5

    if-gt v0, v7, :cond_a

    :goto_1
    add-int/2addr v5, v3

    const/4 v0, 0x0

    :goto_2
    if-gt v0, v5, :cond_6

    const-wide/16 v9, 0xa

    mul-long v1, v1, v9

    if-gt v0, v3, :cond_5

    .line 2525
    iget-object v9, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v9, v9, v0

    int-to-long v9, v9

    add-long/2addr v1, v9

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    if-ne v5, v7, :cond_8

    const-wide v9, 0xde0b6b3a7640000L

    .line 2531
    div-long v9, v1, v9

    .line 2532
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    aget-byte v3, v0, v8

    int-to-long v11, v3

    cmp-long v3, v9, v11

    if-eqz v3, :cond_8

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v5, v1, v3

    if-nez v5, :cond_7

    .line 2535
    iget-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v4, -0x1

    if-ne v3, v4, :cond_7

    .line 2536
    aget-byte v0, v0, v8

    const/16 v3, 0x9

    if-ne v0, v3, :cond_7

    return-wide v1

    .line 2538
    :cond_7
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2543
    :cond_8
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-ne v0, v4, :cond_9

    return-wide v1

    :cond_9
    neg-long v0, v1

    return-wide v0

    .line 2510
    :cond_a
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public max(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1449
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->max(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public max(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1470
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/math/BigDecimal;->compareTo(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1471
    invoke-virtual {p0, p2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 1473
    :cond_0
    invoke-virtual {p1, p2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public min(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1488
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->min(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public min(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1509
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/math/BigDecimal;->compareTo(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)I

    move-result v0

    if-gtz v0, :cond_0

    .line 1510
    invoke-virtual {p0, p2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 1512
    :cond_0
    invoke-virtual {p1, p2}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public movePointLeft(I)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 2567
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 2568
    iget v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    sub-int/2addr v1, p1

    iput v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 2569
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public movePointRight(I)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 2590
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 2591
    iget v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 2592
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public multiply(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1530
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1557
    iget-boolean v3, v2, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v3, :cond_0

    .line 1558
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1563
    :cond_0
    iget v3, v2, Lcom/ibm/icu/math/MathContext;->digits:I

    const/4 v4, 0x0

    if-lez v3, :cond_3

    .line 1565
    iget-object v5, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v5, v5

    if-le v5, v3, :cond_1

    .line 1566
    invoke-static/range {p0 .. p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v5

    invoke-direct {v5, v2}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v5

    goto :goto_0

    :cond_1
    move-object v5, v0

    .line 1567
    :goto_0
    iget-object v6, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v6, v6

    if-le v6, v3, :cond_2

    .line 1568
    invoke-static/range {p1 .. p1}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    invoke-direct {v1, v2}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    :cond_2
    const/4 v3, 0x0

    goto :goto_2

    .line 1573
    :cond_3
    iget v3, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-lez v3, :cond_4

    add-int/2addr v3, v4

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    .line 1575
    :goto_1
    iget v5, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-lez v5, :cond_5

    add-int/2addr v3, v5

    :cond_5
    move-object v5, v0

    .line 1583
    :goto_2
    iget-object v6, v5, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v7, v6

    iget-object v8, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v9, v8

    if-ge v7, v9, :cond_6

    move-object v13, v8

    goto :goto_3

    :cond_6
    move-object v13, v6

    move-object v6, v8

    .line 1592
    :goto_3
    array-length v7, v6

    array-length v8, v13

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    .line 1594
    aget-byte v8, v6, v4

    aget-byte v9, v13, v4

    mul-int v8, v8, v9

    const/16 v9, 0x9

    if-le v8, v9, :cond_7

    add-int/lit8 v8, v7, 0x1

    goto :goto_4

    :cond_7
    move v8, v7

    .line 1600
    :goto_4
    new-instance v14, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v14}, Lcom/ibm/icu/math/BigDecimal;-><init>()V

    .line 1601
    new-array v8, v8, [B

    .line 1607
    array-length v9, v6

    move v15, v7

    move-object v7, v8

    move/from16 v16, v9

    const/16 v17, 0x0

    :goto_5
    if-lez v16, :cond_9

    .line 1610
    aget-byte v11, v6, v17

    if-eqz v11, :cond_8

    .line 1613
    array-length v8, v7

    const/4 v12, 0x1

    move-object v9, v13

    move v10, v15

    invoke-static/range {v7 .. v12}, Lcom/ibm/icu/math/BigDecimal;->byteaddsub([BI[BIIZ)[B

    move-result-object v7

    :cond_8
    add-int/lit8 v15, v15, -0x1

    add-int/lit8 v16, v16, -0x1

    add-int/lit8 v17, v17, 0x1

    goto :goto_5

    .line 1620
    :cond_9
    iget-byte v6, v5, Lcom/ibm/icu/math/BigDecimal;->ind:B

    iget-byte v8, v1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    mul-int v6, v6, v8

    int-to-byte v6, v6

    iput-byte v6, v14, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 1621
    iget v5, v5, Lcom/ibm/icu/math/BigDecimal;->exp:I

    iget v1, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v5, v1

    sub-int/2addr v5, v3

    iput v5, v14, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-nez v3, :cond_a

    .line 1626
    iput-object v7, v14, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    goto :goto_6

    .line 1628
    :cond_a
    array-length v1, v7

    add-int/2addr v1, v3

    invoke-static {v7, v1}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object v1

    iput-object v1, v14, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 1629
    :goto_6
    invoke-direct {v14, v2, v4}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    return-object v1
.end method

.method public negate()Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1646
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/math/BigDecimal;->negate(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public negate(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 1664
    iget-boolean v0, p1, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1665
    check-cast v0, Lcom/ibm/icu/math/BigDecimal;

    iget v1, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1666
    :cond_0
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 1667
    iget-byte v1, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int v1, v1

    int-to-byte v1, v1

    iput-byte v1, v0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v1, 0x0

    .line 1668
    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public plus()Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1684
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/math/BigDecimal;->plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public plus(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    .line 1703
    iget-boolean v0, p1, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1704
    check-cast v0, Lcom/ibm/icu/math/BigDecimal;

    iget v1, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1706
    :cond_0
    iget v0, p1, Lcom/ibm/icu/math/MathContext;->form:I

    if-nez v0, :cond_2

    .line 1707
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-nez v0, :cond_2

    .line 1708
    iget-object v0, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v0, v0

    iget v1, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-gt v0, v1, :cond_1

    return-object p0

    .line 1710
    :cond_1
    iget v0, p1, Lcom/ibm/icu/math/MathContext;->digits:I

    if-nez v0, :cond_2

    return-object p0

    .line 1713
    :cond_2
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public pow(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1736
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->pow(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public pow(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 8

    .line 1772
    iget-boolean v0, p2, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v0, :cond_0

    .line 1773
    iget v0, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    :cond_0
    const v0, -0x3b9ac9ff

    const v1, 0x3b9ac9ff

    .line 1774
    invoke-direct {p1, v0, v1}, Lcom/ibm/icu/math/BigDecimal;->intcheck(II)I

    move-result v0

    .line 1777
    iget v1, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 1779
    iget-byte v1, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    const/4 v4, -0x1

    if-eq v1, v4, :cond_1

    move-object v4, p0

    const/4 v1, 0x0

    goto :goto_1

    .line 1780
    :cond_1
    new-instance p2, Ljava/lang/ArithmeticException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Negative power: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1783
    :cond_2
    iget-object v4, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v4, v4

    iget v5, p1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v4, v5

    if-gt v4, v1, :cond_a

    .line 1787
    iget-object v4, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v4, v4

    if-le v4, v1, :cond_3

    .line 1788
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v4

    invoke-direct {v4, p2}, Lcom/ibm/icu/math/BigDecimal;->round(Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v4

    goto :goto_0

    :cond_3
    move-object v4, p0

    .line 1791
    :goto_0
    iget-object v5, p1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v5, v5

    iget v6, p1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v5, v6

    add-int/2addr v1, v5

    add-int/2addr v1, v3

    .line 1798
    :goto_1
    new-instance v5, Lcom/ibm/icu/math/MathContext;

    iget v6, p2, Lcom/ibm/icu/math/MathContext;->form:I

    iget v7, p2, Lcom/ibm/icu/math/MathContext;->roundingMode:I

    invoke-direct {v5, v1, v6, v2, v7}, Lcom/ibm/icu/math/MathContext;-><init>(IIZI)V

    .line 1800
    sget-object v1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    if-nez v0, :cond_4

    return-object v1

    :cond_4
    if-gez v0, :cond_5

    neg-int v0, v0

    :cond_5
    const/4 v6, 0x1

    :goto_2
    add-int/2addr v0, v0

    if-gez v0, :cond_6

    .line 1812
    invoke-virtual {v1, v4, v5}, Lcom/ibm/icu/math/BigDecimal;->multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    const/4 v2, 0x1

    :cond_6
    const/16 v7, 0x1f

    if-ne v6, v7, :cond_8

    .line 1821
    iget-byte p1, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    if-gez p1, :cond_7

    .line 1822
    sget-object p1, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {p1, v1, v5}, Lcom/ibm/icu/math/BigDecimal;->divide(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    .line 1823
    :cond_7
    invoke-direct {v1, p2, v3}, Lcom/ibm/icu/math/BigDecimal;->finish(Lcom/ibm/icu/math/MathContext;Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1

    :cond_8
    if-nez v2, :cond_9

    goto :goto_3

    .line 1818
    :cond_9
    invoke-virtual {v1, v1, v5}, Lcom/ibm/icu/math/BigDecimal;->multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 1784
    :cond_a
    new-instance p2, Ljava/lang/ArithmeticException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Too many digits: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw p2

    :goto_5
    goto :goto_4
.end method

.method public remainder(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 3

    .line 1843
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    const/16 v1, 0x52

    const/4 v2, -0x1

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public remainder(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 2

    const/16 v0, 0x52

    const/4 v1, -0x1

    .line 1863
    invoke-direct {p0, v0, p1, p2, v1}, Lcom/ibm/icu/math/BigDecimal;->dodivide(CLcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public scale()I
    .locals 1

    .line 2605
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ltz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    neg-int v0, v0

    return v0
.end method

.method public setScale(I)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    const/4 v0, 0x7

    .line 2631
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->setScale(II)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public setScale(II)Lcom/ibm/icu/math/BigDecimal;
    .locals 3

    .line 2665
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->scale()I

    move-result v0

    if-ne v0, p1, :cond_0

    .line 2667
    iget-byte v1, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-nez v1, :cond_0

    return-object p0

    .line 2669
    :cond_0
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    if-gt v0, p1, :cond_2

    if-nez v0, :cond_1

    .line 2673
    iget p2, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr p2, p1

    goto :goto_0

    :cond_1
    sub-int p2, p1, v0

    .line 2676
    :goto_0
    iget-object v0, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v0

    add-int/2addr v2, p2

    invoke-static {v0, v2}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object p2

    iput-object p2, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    neg-int p1, p1

    .line 2677
    iput p1, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    goto :goto_1

    :cond_2
    if-ltz p1, :cond_4

    .line 2682
    iget-object v2, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v2

    sub-int/2addr v0, p1

    sub-int/2addr v2, v0

    .line 2683
    invoke-direct {v1, v2, p2}, Lcom/ibm/icu/math/BigDecimal;->round(II)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    .line 2686
    iget p2, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    neg-int p1, p1

    if-eq p2, p1, :cond_3

    .line 2687
    iget-object p1, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length p2, p1

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/ibm/icu/math/BigDecimal;->extend([BI)[B

    move-result-object p1

    iput-object p1, v1, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 2688
    iget p1, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v1, Lcom/ibm/icu/math/BigDecimal;->exp:I

    :cond_3
    :goto_1
    const/4 p1, 0x0

    .line 2691
    iput-byte p1, v1, Lcom/ibm/icu/math/BigDecimal;->form:B

    return-object v1

    .line 2680
    :cond_4
    new-instance p2, Ljava/lang/ArithmeticException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Negative scale: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public shortValueExact()S
    .locals 5

    .line 2707
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->intValueExact()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x7fff

    if-le v0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, -0x8000

    if-ge v0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    or-int/2addr v1, v3

    if-nez v1, :cond_2

    int-to-short v0, v0

    return v0

    .line 2709
    :cond_2
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Conversion overflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public signum()I
    .locals 1

    .line 2724
    iget-byte v0, p0, Lcom/ibm/icu/math/BigDecimal;->ind:B

    return v0
.end method

.method public subtract(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1880
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->plainMC:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->subtract(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public subtract(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;
    .locals 1

    .line 1897
    iget-boolean v0, p2, Lcom/ibm/icu/math/MathContext;->lostDigits:Z

    if-eqz v0, :cond_0

    .line 1898
    iget v0, p2, Lcom/ibm/icu/math/MathContext;->digits:I

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/math/BigDecimal;->checkdigits(Lcom/ibm/icu/math/BigDecimal;I)V

    .line 1902
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    .line 1903
    iget-byte v0, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    neg-int v0, v0

    int-to-byte v0, v0

    iput-byte v0, p1, Lcom/ibm/icu/math/BigDecimal;->ind:B

    .line 1904
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/math/BigDecimal;->add(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public toBigDecimal()Ljava/math/BigDecimal;
    .locals 3

    .line 2742
    new-instance v0, Ljava/math/BigDecimal;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->scale()I

    move-result v2

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    return-object v0
.end method

.method public toBigInteger()Ljava/math/BigInteger;
    .locals 5

    .line 2760
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-byte v3, p0, Lcom/ibm/icu/math/BigDecimal;->form:B

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    move-object v0, p0

    goto :goto_2

    .line 2762
    :cond_2
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ltz v0, :cond_3

    .line 2763
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 2764
    iput-byte v2, v0, Lcom/ibm/icu/math/BigDecimal;->form:B

    goto :goto_2

    :cond_3
    neg-int v0, v0

    .line 2768
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v1, v1

    if-lt v0, v1, :cond_4

    .line 2769
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    goto :goto_2

    .line 2771
    :cond_4
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 2772
    iget-object v1, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v3, v1

    iget v4, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    add-int/2addr v3, v4

    .line 2773
    new-array v4, v3, [B

    .line 2774
    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2776
    iput-object v4, v0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    .line 2777
    iput-byte v2, v0, Lcom/ibm/icu/math/BigDecimal;->form:B

    .line 2778
    iput v2, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 2783
    :goto_2
    new-instance v1, Ljava/math/BigInteger;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v0}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([C)V

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method public toBigIntegerExact()Ljava/math/BigInteger;
    .locals 3

    .line 2798
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-gez v0, :cond_1

    .line 2800
    iget-object v1, p0, Lcom/ibm/icu/math/BigDecimal;->mant:[B

    array-length v2, v1

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Lcom/ibm/icu/math/BigDecimal;->allzero([BI)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2801
    :cond_0
    new-instance v0, Ljava/lang/ArithmeticException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Decimal part non-zero: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2803
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method public toCharArray()[C
    .locals 1

    .line 2816
    invoke-direct {p0}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 2835
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0}, Lcom/ibm/icu/math/BigDecimal;->layout()[C

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public unscaledValue()Ljava/math/BigInteger;
    .locals 2

    .line 2850
    iget v0, p0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    if-ltz v0, :cond_0

    move-object v0, p0

    goto :goto_0

    .line 2853
    :cond_0
    invoke-static {p0}, Lcom/ibm/icu/math/BigDecimal;->clone(Lcom/ibm/icu/math/BigDecimal;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    const/4 v1, 0x0

    .line 2854
    iput v1, v0, Lcom/ibm/icu/math/BigDecimal;->exp:I

    .line 2856
    :goto_0
    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method
