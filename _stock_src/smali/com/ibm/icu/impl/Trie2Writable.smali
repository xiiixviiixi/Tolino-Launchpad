.class public Lcom/ibm/icu/impl/Trie2Writable;
.super Lcom/ibm/icu/impl/Trie2;
.source "Trie2Writable.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final UNEWTRIE2_DATA_0800_OFFSET:I = 0x880

.field private static final UNEWTRIE2_DATA_NULL_OFFSET:I = 0xc0

.field private static final UNEWTRIE2_DATA_START_OFFSET:I = 0x100

.field private static final UNEWTRIE2_INDEX_2_NULL_OFFSET:I = 0xa60

.field private static final UNEWTRIE2_INDEX_2_START_OFFSET:I = 0xaa0

.field private static final UNEWTRIE2_INITIAL_DATA_LENGTH:I = 0x4000

.field private static final UNEWTRIE2_MEDIUM_DATA_LENGTH:I = 0x20000

.field private static final UTRIE2_MAX_DATA_LENGTH:I = 0x3fffc

.field private static final UTRIE2_MAX_INDEX_LENGTH:I = 0xffff


# instance fields
.field private UTRIE2_DEBUG:Z

.field private data:[I

.field private dataCapacity:I

.field private firstFreeBlock:I

.field private index1:[I

.field private index2:[I

.field private index2Length:I

.field private index2NullOffset:I

.field private isCompacted:Z

.field private map:[I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 25
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2;-><init>()V

    const/16 v0, 0x220

    new-array v0, v0, [I

    .line 1186
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    const v0, 0x8aa0

    new-array v0, v0, [I

    .line 1187
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    const v0, 0x8824

    new-array v0, v0, [I

    .line 1212
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    const/4 v0, 0x0

    .line 1215
    iput-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Trie2Writable;->init(II)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/impl/Trie2;)V
    .locals 2

    .line 143
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2;-><init>()V

    const/16 v0, 0x220

    new-array v0, v0, [I

    .line 1186
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    const v0, 0x8aa0

    new-array v0, v0, [I

    .line 1187
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    const v0, 0x8824

    new-array v0, v0, [I

    .line 1212
    iput-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    const/4 v0, 0x0

    .line 1215
    iput-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    .line 144
    iget v0, p1, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    iget v1, p1, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->init(II)V

    .line 146
    invoke-virtual {p1}, Lcom/ibm/icu/impl/Trie2;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/Trie2$Range;

    const/4 v1, 0x1

    .line 147
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->setRange(Lcom/ibm/icu/impl/Trie2$Range;Z)Lcom/ibm/icu/impl/Trie2Writable;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private allocDataBlock(I)I
    .locals 7

    .line 203
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->firstFreeBlock:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 206
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v3, v0, 0x5

    aget v2, v2, v3

    neg-int v2, v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->firstFreeBlock:I

    goto :goto_2

    .line 209
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/lit8 v2, v0, 0x20

    .line 211
    iget v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataCapacity:I

    if-le v2, v3, :cond_3

    const v4, 0x110480

    const/high16 v5, 0x20000

    if-ge v3, v5, :cond_1

    const/high16 v4, 0x20000

    goto :goto_0

    :cond_1
    if-ge v3, v4, :cond_2

    .line 228
    :goto_0
    new-array v3, v4, [I

    .line 229
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v6, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    invoke-static {v5, v1, v3, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 230
    iput-object v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    .line 231
    iput v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataCapacity:I

    goto :goto_1

    .line 226
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Internal error in Trie2 creation."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 233
    :cond_3
    :goto_1
    iput v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    .line 235
    :goto_2
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    const/16 v3, 0x20

    invoke-static {v2, p1, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 236
    iget-object p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v2, v0, 0x5

    aput v1, p1, v2

    return v0
.end method

.method private allocIndex2Block()I
    .locals 4

    .line 169
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    add-int/lit8 v1, v0, 0x40

    .line 171
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    array-length v3, v2

    if-gt v1, v3, :cond_0

    .line 179
    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    .line 180
    iget v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    const/16 v3, 0x40

    invoke-static {v2, v1, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v0

    .line 172
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error in Trie2 creation."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private compactData()V
    .locals 14

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    const/16 v4, 0xc0

    if-ge v1, v4, :cond_0

    .line 745
    iget-object v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aput v1, v4, v2

    add-int/lit8 v1, v1, 0x20

    add-int/2addr v2, v3

    goto :goto_0

    :cond_0
    const/16 v1, 0x40

    const/4 v2, 0x2

    const/16 v5, 0xc0

    const/4 v6, 0x2

    .line 754
    :cond_1
    :goto_1
    iget v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    if-ge v4, v7, :cond_b

    const/16 v7, 0x880

    const/16 v8, 0x20

    if-ne v4, v7, :cond_2

    const/16 v1, 0x20

    const/4 v6, 0x1

    .line 766
    :cond_2
    iget-object v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v9, v4, 0x5

    aget v7, v7, v9

    if-gtz v7, :cond_4

    :cond_3
    add-int/2addr v4, v1

    goto :goto_1

    .line 775
    :cond_4
    invoke-direct {p0, v5, v4, v1}, Lcom/ibm/icu/impl/Trie2Writable;->findSameDataBlock(III)I

    move-result v7

    if-ltz v7, :cond_5

    move v10, v6

    :goto_2
    if-lez v10, :cond_3

    .line 779
    iget-object v11, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    add-int/lit8 v12, v9, 0x1

    aput v7, v11, v9

    add-int/2addr v7, v8

    add-int/lit8 v10, v10, -0x1

    move v9, v12

    goto :goto_2

    :cond_5
    add-int/lit8 v7, v1, -0x4

    :goto_3
    if-lez v7, :cond_6

    .line 793
    iget-object v10, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    sub-int v11, v5, v7

    invoke-direct {p0, v10, v11, v4, v7}, Lcom/ibm/icu/impl/Trie2Writable;->equal_int([IIII)Z

    move-result v10

    if-nez v10, :cond_6

    add-int/lit8 v7, v7, -0x4

    goto :goto_3

    :cond_6
    if-gtz v7, :cond_9

    if-ge v5, v4, :cond_7

    goto :goto_5

    :cond_7
    move v5, v4

    move v4, v6

    :goto_4
    if-lez v4, :cond_8

    .line 811
    iget-object v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    add-int/lit8 v8, v9, 0x1

    aput v5, v7, v9

    add-int/lit8 v5, v5, 0x20

    add-int/lit8 v4, v4, -0x1

    move v9, v8

    goto :goto_4

    :cond_8
    move v4, v5

    goto :goto_1

    :cond_9
    :goto_5
    sub-int v10, v5, v7

    move v11, v6

    :goto_6
    if-lez v11, :cond_a

    .line 800
    iget-object v12, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    add-int/lit8 v13, v9, 0x1

    aput v10, v12, v9

    add-int/2addr v10, v8

    add-int/lit8 v11, v11, -0x1

    move v9, v13

    goto :goto_6

    :cond_a
    add-int/2addr v4, v7

    sub-int v7, v1, v7

    :goto_7
    if-lez v7, :cond_1

    .line 807
    iget-object v8, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    add-int/lit8 v9, v5, 0x1

    add-int/lit8 v10, v4, 0x1

    aget v4, v8, v4

    aput v4, v8, v5

    add-int/lit8 v7, v7, -0x1

    move v5, v9

    move v4, v10

    goto :goto_7

    :cond_b
    const/4 v1, 0x0

    .line 819
    :goto_8
    iget v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    if-ge v1, v4, :cond_d

    const/16 v4, 0x820

    if-ne v1, v4, :cond_c

    add-int/lit16 v1, v1, 0x240

    .line 824
    :cond_c
    iget-object v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    iget-object v6, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aget v7, v4, v1

    shr-int/lit8 v7, v7, 0x5

    aget v6, v6, v7

    aput v6, v4, v1

    add-int/2addr v1, v3

    goto :goto_8

    .line 826
    :cond_d
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    iget v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    shr-int/lit8 v4, v4, 0x5

    aget v1, v1, v4

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    :goto_9
    and-int/lit8 v1, v5, 0x3

    if-eqz v1, :cond_e

    .line 830
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    add-int/lit8 v4, v5, 0x1

    iget v6, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    aput v6, v1, v5

    move v5, v4

    goto :goto_9

    .line 833
    :cond_e
    iget-boolean v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v1, :cond_f

    .line 835
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v2, v2, [Ljava/lang/Object;

    iget v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "compacting UTrie2: count of 32-bit data words %d->%d\n"

    invoke-virtual {v1, v0, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 839
    :cond_f
    iput v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    return-void
.end method

.method private compactIndex2()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    const/16 v4, 0x820

    if-ge v1, v4, :cond_0

    .line 848
    iget-object v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aput v1, v4, v2

    add-int/lit8 v1, v1, 0x40

    add-int/2addr v2, v3

    goto :goto_0

    .line 852
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const/high16 v2, 0x10000

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0xb

    add-int/lit8 v1, v1, 0x20

    add-int/2addr v4, v1

    const/16 v1, 0xa60

    .line 854
    :cond_1
    :goto_1
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    if-ge v1, v2, :cond_6

    .line 862
    invoke-direct {p0, v4, v1}, Lcom/ibm/icu/impl/Trie2Writable;->findSameIndex2Block(II)I

    move-result v2

    if-ltz v2, :cond_2

    .line 866
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v6, v1, 0x6

    aput v2, v5, v6

    add-int/lit8 v1, v1, 0x40

    goto :goto_1

    :cond_2
    const/16 v2, 0x3f

    :goto_2
    if-lez v2, :cond_3

    .line 878
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    sub-int v6, v4, v2

    invoke-direct {p0, v5, v6, v1, v2}, Lcom/ibm/icu/impl/Trie2Writable;->equal_int([IIII)Z

    move-result v5

    if-nez v5, :cond_3

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_3
    if-gtz v2, :cond_5

    if-ge v4, v1, :cond_4

    goto :goto_3

    .line 891
    :cond_4
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v4, v1, 0x6

    aput v1, v2, v4

    add-int/lit8 v4, v1, 0x40

    move v1, v4

    goto :goto_1

    .line 883
    :cond_5
    :goto_3
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v6, v1, 0x6

    sub-int v7, v4, v2

    aput v7, v5, v6

    add-int/2addr v1, v2

    rsub-int/lit8 v2, v2, 0x40

    :goto_4
    if-lez v2, :cond_1

    .line 888
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int/lit8 v6, v4, 0x1

    add-int/lit8 v7, v1, 0x1

    aget v1, v5, v1

    aput v1, v5, v4

    add-int/lit8 v2, v2, -0x1

    move v4, v6

    move v1, v7

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x220

    if-ge v1, v2, :cond_7

    .line 899
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aget v6, v2, v1

    shr-int/lit8 v6, v6, 0x6

    aget v5, v5, v6

    aput v5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 901
    :cond_7
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    shr-int/lit8 v2, v2, 0x6

    aget v1, v1, v2

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    :goto_6
    and-int/lit8 v1, v4, 0x3

    if-eqz v1, :cond_8

    .line 911
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int/lit8 v2, v4, 0x1

    const v5, 0x3fffc

    aput v5, v1, v4

    move v4, v2

    goto :goto_6

    .line 914
    :cond_8
    iget-boolean v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v1, :cond_9

    .line 916
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "compacting UTrie2: count of 16-bit index-2 words %d->%d\n"

    invoke-virtual {v1, v0, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 920
    :cond_9
    iput v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    return-void
.end method

.method private compactTrie()V
    .locals 10

    const v0, 0x10ffff

    .line 929
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/Trie2Writable;->get(I)I

    move-result v1

    .line 930
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->findHighStart(I)I

    move-result v2

    add-int/lit16 v2, v2, 0x7ff

    and-int/lit16 v2, v2, -0x800

    const/high16 v3, 0x110000

    if-ne v2, v3, :cond_0

    .line 933
    iget v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    .line 940
    :cond_0
    iput v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    .line 942
    iget-boolean v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    .line 943
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v8, v6, [Ljava/lang/Object;

    iget v9, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v7

    iget v9, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v4

    const-string v9, "UTrie2: highStart U+%04x  highValue 0x%x  initialValue 0x%x\n"

    invoke-virtual {v2, v9, v8}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 947
    :cond_1
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const/high16 v8, 0x10000

    if-ge v2, v3, :cond_3

    .line 949
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    if-gt v2, v8, :cond_2

    const/high16 v2, 0x10000

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    .line 950
    :goto_0
    iget v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    invoke-virtual {p0, v2, v0, v3, v7}, Lcom/ibm/icu/impl/Trie2Writable;->setRange(IIIZ)Lcom/ibm/icu/impl/Trie2Writable;

    .line 953
    :cond_3
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2Writable;->compactData()V

    .line 954
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    if-le v0, v8, :cond_4

    .line 955
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2Writable;->compactIndex2()V

    goto :goto_1

    .line 957
    :cond_4
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v0, :cond_5

    .line 958
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v2, v6, [Ljava/lang/Object;

    iget v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    iget v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const/16 v3, 0x840

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "UTrie2: highStart U+%04x  count of 16-bit index-2 words %d->%d\n"

    invoke-virtual {v0, v3, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 968
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    aput v1, v0, v2

    .line 969
    :goto_2
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    and-int/2addr v0, v6

    if-eqz v0, :cond_6

    .line 970
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    aput v2, v0, v1

    goto :goto_2

    .line 973
    :cond_6
    iput-boolean v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    return-void
.end method

.method private equal_int([IIII)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p4, :cond_1

    add-int v2, p2, v1

    .line 617
    aget v2, p1, v2

    add-int v3, p3, v1

    aget v3, p1, v3

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private fillBlock(IIIIIZ)V
    .locals 0

    add-int/2addr p3, p1

    if-eqz p6, :cond_0

    add-int/2addr p1, p2

    :goto_0
    if-ge p1, p3, :cond_2

    .line 366
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    aput p4, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr p1, p2

    :goto_1
    if-ge p1, p3, :cond_2

    .line 370
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    aget p6, p2, p1

    if-ne p6, p5, :cond_1

    .line 371
    aput p4, p2, p1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private findHighStart(I)I
    .locals 9

    .line 666
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    .line 667
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    .line 668
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    const/4 v2, -0x1

    :goto_0
    const/high16 v3, 0x110000

    const/16 v4, 0x220

    :goto_1
    if-lez v3, :cond_a

    .line 679
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    add-int/2addr v4, v1

    aget v5, v5, v4

    if-ne v5, v0, :cond_1

    add-int/lit16 v3, v3, -0x800

    goto :goto_1

    .line 686
    :cond_1
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    if-ne v5, v0, :cond_3

    .line 688
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-eq p1, v0, :cond_2

    return v3

    :cond_2
    add-int/lit16 v3, v3, -0x800

    goto :goto_5

    :cond_3
    const/16 v0, 0x40

    :goto_2
    if-lez v0, :cond_9

    .line 695
    iget-object v6, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int/lit8 v0, v0, -0x1

    add-int v7, v5, v0

    aget v6, v6, v7

    if-ne v6, v2, :cond_4

    add-int/lit8 v3, v3, -0x20

    goto :goto_2

    .line 702
    :cond_4
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    if-ne v6, v2, :cond_6

    .line 704
    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-eq p1, v2, :cond_5

    return v3

    :cond_5
    add-int/lit8 v3, v3, -0x20

    goto :goto_4

    :cond_6
    const/16 v2, 0x20

    :goto_3
    if-lez v2, :cond_8

    .line 710
    iget-object v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    add-int/lit8 v2, v2, -0x1

    add-int v8, v6, v2

    aget v7, v7, v8

    if-eq v7, p1, :cond_7

    return v3

    :cond_7
    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    :cond_8
    :goto_4
    move v2, v6

    goto :goto_2

    :cond_9
    :goto_5
    move v0, v5

    goto :goto_1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method private findSameDataBlock(III)I
    .locals 2

    sub-int/2addr p1, p3

    const/4 v0, 0x0

    :goto_0
    if-gt v0, p1, :cond_1

    .line 647
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    invoke-direct {p0, v1, v0, p2, p3}, Lcom/ibm/icu/impl/Trie2Writable;->equal_int([IIII)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private findSameIndex2Block(II)I
    .locals 3

    add-int/lit8 p1, p1, -0x40

    const/4 v0, 0x0

    :goto_0
    if-gt v0, p1, :cond_1

    .line 632
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    const/16 v2, 0x40

    invoke-direct {p0, v1, v0, p2, v2}, Lcom/ibm/icu/impl/Trie2Writable;->equal_int([IIII)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private freeze(Lcom/ibm/icu/impl/Trie2;Lcom/ibm/icu/impl/Trie2$ValueWidth;)V
    .locals 12

    .line 1023
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    if-nez v0, :cond_0

    .line 1024
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2Writable;->compactTrie()V

    .line 1027
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_1

    const/16 v0, 0x840

    goto :goto_0

    .line 1030
    :cond_1
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    .line 1032
    :goto_0
    sget-object v2, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    const/4 v3, 0x0

    if-ne p2, v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    const v4, 0xffff

    if-gt v0, v4, :cond_12

    .line 1039
    iget v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    add-int/2addr v5, v2

    if-gt v5, v4, :cond_12

    add-int/lit16 v5, v2, 0x880

    if-gt v5, v4, :cond_12

    iget v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/2addr v5, v2

    const v6, 0x3fffc

    if-gt v5, v6, :cond_12

    .line 1052
    sget-object v5, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    if-ne p2, v5, :cond_3

    .line 1053
    iget v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/2addr v5, v0

    goto :goto_2

    .line 1055
    :cond_3
    iget v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    new-array v5, v5, [I

    iput-object v5, p1, Lcom/ibm/icu/impl/Trie2;->data32:[I

    move v5, v0

    .line 1057
    :goto_2
    new-array v5, v5, [C

    iput-object v5, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    .line 1059
    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    .line 1060
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    .line 1061
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    if-gt v0, v1, :cond_4

    .line 1062
    iput v4, p1, Lcom/ibm/icu/impl/Trie2;->index2NullOffset:I

    goto :goto_3

    .line 1064
    :cond_4
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->index2NullOffset:I

    .line 1066
    :goto_3
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    .line 1067
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    .line 1068
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->highStart:I

    .line 1069
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->highValueIndex:I

    .line 1070
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    add-int/2addr v0, v2

    iput v0, p1, Lcom/ibm/icu/impl/Trie2;->dataNullOffset:I

    .line 1075
    new-instance v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    invoke-direct {v0}, Lcom/ibm/icu/impl/Trie2$UTrie2Header;-><init>()V

    iput-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    .line 1076
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    const v4, 0x54726932

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    .line 1077
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    sget-object v4, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    const/4 v5, 0x1

    if-ne p2, v4, :cond_5

    const/4 v4, 0x0

    goto :goto_4

    :cond_5
    const/4 v4, 0x1

    :goto_4
    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->options:I

    .line 1078
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v4, p1, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    .line 1079
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v4, p1, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    const/4 v6, 0x2

    shr-int/2addr v4, v6

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedDataLength:I

    .line 1080
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v4, p1, Lcom/ibm/icu/impl/Trie2;->index2NullOffset:I

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->index2NullOffset:I

    .line 1081
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v4, p1, Lcom/ibm/icu/impl/Trie2;->dataNullOffset:I

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->dataNullOffset:I

    .line 1082
    iget-object v0, p1, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v4, p1, Lcom/ibm/icu/impl/Trie2;->highStart:I

    shr-int/lit8 v4, v4, 0xb

    iput v4, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedHighStart:I

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_5
    const/16 v7, 0x820

    if-ge v0, v7, :cond_6

    .line 1089
    iget-object v7, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v8, v4, 0x1

    iget-object v9, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget v9, v9, v0

    add-int/2addr v9, v2

    shr-int/2addr v9, v6

    int-to-char v9, v9

    aput-char v9, v7, v4

    add-int/lit8 v0, v0, 0x1

    move v4, v8

    goto :goto_5

    .line 1091
    :cond_6
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v0, :cond_7

    .line 1092
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\n\nIndex2 for BMP limit is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_7
    const/4 v0, 0x0

    :goto_6
    if-ge v0, v6, :cond_8

    .line 1097
    iget-object v7, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v8, v4, 0x1

    add-int/lit16 v9, v2, 0x80

    int-to-char v9, v9

    aput-char v9, v7, v4

    add-int/lit8 v0, v0, 0x1

    move v4, v8

    goto :goto_6

    :cond_8
    :goto_7
    const/16 v7, 0x20

    if-ge v0, v7, :cond_9

    .line 1100
    iget-object v7, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v8, v4, 0x1

    iget-object v9, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    shl-int/lit8 v10, v0, 0x1

    aget v9, v9, v10

    add-int/2addr v9, v2

    int-to-char v9, v9

    aput-char v9, v7, v4

    add-int/lit8 v0, v0, 0x1

    move v4, v8

    goto :goto_7

    .line 1102
    :cond_9
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v0, :cond_a

    .line 1103
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Index2 for UTF-8 2byte values limit is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1106
    :cond_a
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    if-le v0, v1, :cond_e

    .line 1107
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    sub-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0xb

    add-int/lit16 v1, v0, 0x840

    const/4 v7, 0x0

    :goto_8
    if-ge v7, v0, :cond_b

    .line 1114
    iget-object v8, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v9, v4, 0x1

    iget-object v10, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    add-int/lit8 v11, v7, 0x20

    aget v10, v10, v11

    add-int/2addr v10, v3

    int-to-char v10, v10

    aput-char v10, v8, v4

    add-int/lit8 v7, v7, 0x1

    move v4, v9

    goto :goto_8

    .line 1116
    :cond_b
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v0, :cond_c

    .line 1117
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Index 1 for supplementals, limit is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_c
    const/4 v0, 0x0

    .line 1124
    :goto_9
    iget v7, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    sub-int/2addr v7, v1

    if-ge v0, v7, :cond_d

    .line 1125
    iget-object v7, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v8, v4, 0x1

    iget-object v9, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int v10, v1, v0

    aget v9, v9, v10

    add-int/2addr v9, v2

    shr-int/2addr v9, v6

    int-to-char v9, v9

    aput-char v9, v7, v4

    add-int/lit8 v0, v0, 0x1

    move v4, v8

    goto :goto_9

    .line 1127
    :cond_d
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->UTRIE2_DEBUG:Z

    if-eqz v0, :cond_e

    .line 1128
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Index 2 for supplementals, limit is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1133
    :cond_e
    sget-object v0, Lcom/ibm/icu/impl/Trie2Writable$1;->$SwitchMap$com$ibm$icu$impl$Trie2$ValueWidth:[I

    invoke-virtual {p2}, Lcom/ibm/icu/impl/Trie2$ValueWidth;->ordinal()I

    move-result p2

    aget p2, v0, p2

    if-eq p2, v5, :cond_10

    if-eq p2, v6, :cond_f

    goto :goto_c

    .line 1144
    :cond_f
    :goto_a
    iget p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    if-ge v3, p2, :cond_11

    .line 1145
    iget-object p2, p1, Lcom/ibm/icu/impl/Trie2;->data32:[I

    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    aget v0, v0, v3

    aput v0, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1137
    :cond_10
    iput v4, p1, Lcom/ibm/icu/impl/Trie2;->data16:I

    .line 1138
    :goto_b
    iget p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    if-ge v3, p2, :cond_11

    .line 1139
    iget-object p2, p1, Lcom/ibm/icu/impl/Trie2;->index:[C

    add-int/lit8 v0, v4, 0x1

    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    aget v1, v1, v3

    int-to-char v1, v1

    aput-char v1, p2, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v0

    goto :goto_b

    :cond_11
    :goto_c
    return-void

    .line 1047
    :cond_12
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Trie2 data is too large."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    goto :goto_e

    :goto_d
    throw p1

    :goto_e
    goto :goto_d
.end method

.method private get(IZ)I
    .locals 3

    .line 580
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const v1, 0xdc00

    const v2, 0xd800

    if-lt p1, v0, :cond_1

    if-lt p1, v2, :cond_0

    if-ge p1, v1, :cond_0

    if-eqz p2, :cond_1

    .line 581
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    add-int/lit8 p2, p2, -0x4

    aget p1, p1, p2

    return p1

    :cond_1
    if-lt p1, v2, :cond_2

    if-ge p1, v1, :cond_2

    if-eqz p2, :cond_2

    shr-int/lit8 p2, p1, 0x5

    add-int/lit16 p2, p2, 0x140

    goto :goto_0

    .line 588
    :cond_2
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    shr-int/lit8 v0, p1, 0xb

    aget p2, p2, v0

    shr-int/lit8 v0, p1, 0x5

    and-int/lit8 v0, v0, 0x3f

    add-int/2addr p2, v0

    .line 591
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget p2, v0, p2

    .line 592
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    and-int/lit8 p1, p1, 0x1f

    add-int/2addr p2, p1

    aget p1, v0, p2

    return p1
.end method

.method private getDataBlock(IZ)I
    .locals 1

    .line 272
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Trie2Writable;->getIndex2Block(IZ)I

    move-result p2

    shr-int/lit8 p1, p1, 0x5

    and-int/lit8 p1, p1, 0x3f

    add-int/2addr p2, p1

    .line 275
    iget-object p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget p1, p1, p2

    .line 276
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Trie2Writable;->isWritableBlock(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 281
    :cond_0
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Trie2Writable;->allocDataBlock(I)I

    move-result p1

    .line 282
    invoke-direct {p0, p2, p1}, Lcom/ibm/icu/impl/Trie2Writable;->setIndex2Entry(II)V

    return p1
.end method

.method private getIndex2Block(IZ)I
    .locals 1

    const v0, 0xd800

    if-lt p1, v0, :cond_0

    const v0, 0xdc00

    if-ge p1, v0, :cond_0

    if-eqz p2, :cond_0

    const/16 p1, 0x800

    return p1

    :cond_0
    shr-int/lit8 p1, p1, 0xb

    .line 192
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    aget p2, p2, p1

    .line 193
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    if-ne p2, v0, :cond_1

    .line 194
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2Writable;->allocIndex2Block()I

    move-result p2

    .line 195
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    aput p2, v0, p1

    :cond_1
    return p2
.end method

.method private init(II)V
    .locals 8

    .line 32
    iput p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    .line 33
    iput p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    const/high16 v0, 0x110000

    .line 34
    iput v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const/16 v1, 0x4000

    new-array v2, v1, [I

    .line 36
    iput-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    .line 37
    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataCapacity:I

    .line 38
    iput p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    .line 39
    iput p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    .line 40
    iput v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    const/4 p1, 0x0

    .line 41
    iput p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->firstFreeBlock:I

    .line 42
    iput-boolean p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    const/4 p2, 0x0

    :goto_0
    const/16 v0, 0x80

    if-ge p2, v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    aput v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    const/16 v1, 0xc0

    if-ge p2, v1, :cond_1

    .line 55
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    aput v2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    const/16 p2, 0xc0

    :goto_2
    const/16 v2, 0x100

    if-ge p2, v2, :cond_2

    .line 58
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iget v3, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    aput v3, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 60
    :cond_2
    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    .line 61
    iput v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    const/4 p2, 0x0

    const/4 v3, 0x0

    :goto_3
    const/4 v4, 0x1

    if-ge p2, v0, :cond_3

    .line 65
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aput p2, v5, v3

    .line 66
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, 0x20

    goto :goto_3

    :cond_3
    :goto_4
    if-ge p2, v1, :cond_4

    .line 71
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aput p1, v5, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, 0x20

    goto :goto_4

    .line 80
    :cond_4
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    add-int/lit8 v6, v3, 0x1

    const v7, 0x881d

    aput v7, v5, v3

    const/16 v3, 0x20

    add-int/2addr p2, v3

    :goto_5
    if-ge p2, v2, :cond_5

    .line 87
    iget-object v5, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    aput p1, v5, v6

    add-int/2addr v6, v4

    add-int/lit8 p2, p2, 0x20

    goto :goto_5

    :cond_5
    const/4 p2, 0x4

    :goto_6
    const/16 v2, 0x820

    if-ge p2, v2, :cond_6

    .line 95
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aput v1, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    :cond_6
    const/4 p2, 0x0

    :goto_7
    const/16 v2, 0x240

    if-ge p2, v2, :cond_7

    .line 103
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int/lit16 v4, p2, 0x820

    const/4 v5, -0x1

    aput v5, v2, v4

    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    :cond_7
    const/4 p2, 0x0

    :goto_8
    const/16 v2, 0x40

    if-ge p2, v2, :cond_8

    .line 108
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    add-int/lit16 v4, p2, 0xa60

    aput v1, v2, v4

    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    :cond_8
    const/16 p2, 0xa60

    .line 110
    iput p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    const/16 v1, 0xaa0

    .line 111
    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    const/4 v1, 0x0

    :goto_9
    if-ge p1, v3, :cond_9

    .line 118
    iget-object v4, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    aput v1, v4, p1

    add-int/lit8 p1, p1, 0x1

    add-int/2addr v1, v2

    goto :goto_9

    :cond_9
    :goto_a
    const/16 v1, 0x220

    if-ge p1, v1, :cond_a

    .line 123
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    aput p2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_a
    :goto_b
    const/16 p1, 0x800

    if-ge v0, p1, :cond_b

    .line 132
    iget p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/impl/Trie2Writable;->set(II)Lcom/ibm/icu/impl/Trie2Writable;

    add-int/lit8 v0, v0, 0x20

    goto :goto_b

    :cond_b
    return-void
.end method

.method private isInNullBlock(IZ)Z
    .locals 1

    int-to-char v0, p1

    .line 155
    invoke-static {v0}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    shr-int/lit8 p1, p1, 0x5

    add-int/lit16 p1, p1, 0x140

    goto :goto_0

    .line 159
    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    shr-int/lit8 v0, p1, 0xb

    aget p2, p2, v0

    shr-int/lit8 p1, p1, 0x5

    and-int/lit8 p1, p1, 0x3f

    add-int/2addr p1, p2

    .line 162
    :goto_0
    iget-object p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget p1, p2, p1

    .line 163
    iget p2, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    if-ne p1, p2, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method private isWritableBlock(I)Z
    .locals 2

    .line 250
    iget v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 p1, p1, 0x5

    aget p1, v0, p1

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private releaseDataBlock(I)V
    .locals 3

    .line 244
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v1, p1, 0x5

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->firstFreeBlock:I

    neg-int v2, v2

    aput v2, v0, v1

    .line 245
    iput p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->firstFreeBlock:I

    return-void
.end method

.method private set(IZI)Lcom/ibm/icu/impl/Trie2Writable;
    .locals 1

    .line 302
    iget-boolean v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    if-eqz v0, :cond_0

    .line 303
    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2Writable;->uncompact()V

    .line 305
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Trie2Writable;->getDataBlock(IZ)I

    move-result p2

    .line 306
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    and-int/lit8 p1, p1, 0x1f

    add-int/2addr p2, p1

    aput p3, v0, p2

    return-object p0
.end method

.method private setIndex2Entry(II)V
    .locals 4

    .line 255
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->map:[I

    shr-int/lit8 v1, p2, 0x5

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 256
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget v1, v1, p1

    shr-int/lit8 v2, v1, 0x5

    .line 257
    aget v3, v0, v2

    add-int/lit8 v3, v3, -0x1

    aput v3, v0, v2

    if-nez v3, :cond_0

    .line 258
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->releaseDataBlock(I)V

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aput p2, v0, p1

    return-void
.end method

.method private uncompact()V
    .locals 2

    .line 323
    new-instance v0, Lcom/ibm/icu/impl/Trie2Writable;

    invoke-direct {v0, p0}, Lcom/ibm/icu/impl/Trie2Writable;-><init>(Lcom/ibm/icu/impl/Trie2;)V

    .line 326
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index1:[I

    .line 327
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    .line 328
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    .line 329
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2Length:I

    .line 330
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->dataCapacity:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataCapacity:I

    .line 331
    iget-boolean v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    iput-boolean v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    .line 334
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    .line 335
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->index:[C

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index:[C

    .line 336
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->data16:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data16:I

    .line 337
    iget-object v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->data32:[I

    iput-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data32:[I

    .line 338
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->indexLength:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->indexLength:I

    .line 339
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataLength:I

    .line 340
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->index2NullOffset:I

    .line 341
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    .line 342
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    .line 343
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->highStart:I

    .line 344
    iget v1, v0, Lcom/ibm/icu/impl/Trie2Writable;->highValueIndex:I

    iput v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->highValueIndex:I

    .line 345
    iget v0, v0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    iput v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    return-void
.end method

.method private writeBlock(II)V
    .locals 3

    add-int/lit8 v0, p1, 0x20

    :goto_0
    if-ge p1, v0, :cond_0

    .line 352
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    add-int/lit8 v2, p1, 0x1

    aput p2, v1, p1

    move p1, v2

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public get(I)I
    .locals 1

    if-ltz p1, :cond_1

    const v0, 0x10ffff

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 572
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/impl/Trie2Writable;->get(IZ)I

    move-result p1

    return p1

    .line 570
    :cond_1
    :goto_0
    iget p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->errorValue:I

    return p1
.end method

.method public getFromU16SingleLead(C)I
    .locals 1

    const/4 v0, 0x0

    .line 610
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/impl/Trie2Writable;->get(IZ)I

    move-result p1

    return p1
.end method

.method public set(II)Lcom/ibm/icu/impl/Trie2Writable;
    .locals 1

    if-ltz p1, :cond_0

    const v0, 0x10ffff

    if-gt p1, v0, :cond_0

    const/4 v0, 0x1

    .line 295
    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/impl/Trie2Writable;->set(IZI)Lcom/ibm/icu/impl/Trie2Writable;

    const/4 p1, 0x0

    .line 296
    iput p1, p0, Lcom/ibm/icu/impl/Trie2Writable;->fHash:I

    return-object p0

    .line 293
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid code point."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setForLeadSurrogateCodeUnit(CI)Lcom/ibm/icu/impl/Trie2Writable;
    .locals 1

    const/4 v0, 0x0

    .line 555
    iput v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->fHash:I

    .line 556
    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/impl/Trie2Writable;->set(IZI)Lcom/ibm/icu/impl/Trie2Writable;

    return-object p0
.end method

.method public setRange(IIIZ)Lcom/ibm/icu/impl/Trie2Writable;
    .locals 16

    move-object/from16 v7, p0

    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v8, p3

    const v2, 0x10ffff

    if-gt v0, v2, :cond_e

    if-ltz v0, :cond_e

    if-gt v1, v2, :cond_e

    if-ltz v1, :cond_e

    if-gt v0, v1, :cond_e

    if-nez p4, :cond_0

    .line 400
    iget v2, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-ne v8, v2, :cond_0

    return-object v7

    :cond_0
    const/4 v9, 0x0

    .line 403
    iput v9, v7, Lcom/ibm/icu/impl/Trie2Writable;->fHash:I

    .line 404
    iget-boolean v2, v7, Lcom/ibm/icu/impl/Trie2Writable;->isCompacted:Z

    if-eqz v2, :cond_1

    .line 405
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/impl/Trie2Writable;->uncompact()V

    :cond_1
    const/4 v10, 0x1

    add-int/lit8 v11, v1, 0x1

    and-int/lit8 v2, v0, 0x1f

    if-eqz v2, :cond_3

    .line 413
    invoke-direct {v7, v0, v10}, Lcom/ibm/icu/impl/Trie2Writable;->getDataBlock(IZ)I

    move-result v1

    add-int/lit8 v0, v0, 0x20

    and-int/lit8 v12, v0, -0x20

    if-gt v12, v11, :cond_2

    const/16 v3, 0x20

    .line 417
    iget v5, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    move-object/from16 v0, p0

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/Trie2Writable;->fillBlock(IIIIIZ)V

    goto :goto_0

    :cond_2
    and-int/lit8 v3, v11, 0x1f

    .line 421
    iget v5, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    move-object/from16 v0, p0

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/Trie2Writable;->fillBlock(IIIIIZ)V

    return-object v7

    :cond_3
    move v12, v0

    :goto_0
    and-int/lit8 v13, v11, 0x1f

    and-int/lit8 v11, v11, -0x20

    .line 434
    iget v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-ne v8, v0, :cond_4

    .line 435
    iget v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    move v14, v12

    move v12, v0

    goto :goto_1

    :cond_4
    const/4 v0, -0x1

    move v14, v12

    const/4 v12, -0x1

    :goto_1
    if-ge v14, v11, :cond_c

    .line 444
    iget v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-ne v8, v0, :cond_6

    invoke-direct {v7, v14, v10}, Lcom/ibm/icu/impl/Trie2Writable;->isInNullBlock(IZ)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    :goto_2
    add-int/lit8 v14, v14, 0x20

    goto :goto_1

    .line 450
    :cond_6
    invoke-direct {v7, v14, v10}, Lcom/ibm/icu/impl/Trie2Writable;->getIndex2Block(IZ)I

    move-result v0

    shr-int/lit8 v1, v14, 0x5

    and-int/lit8 v1, v1, 0x3f

    add-int v15, v0, v1

    .line 452
    iget-object v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->index2:[I

    aget v1, v0, v15

    .line 453
    invoke-direct {v7, v1}, Lcom/ibm/icu/impl/Trie2Writable;->isWritableBlock(I)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p4, :cond_7

    const/16 v0, 0x880

    if-lt v1, v0, :cond_7

    goto :goto_3

    :cond_7
    const/4 v2, 0x0

    const/16 v3, 0x20

    .line 464
    iget v5, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    move-object/from16 v0, p0

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/Trie2Writable;->fillBlock(IIIIIZ)V

    goto :goto_4

    .line 468
    :cond_8
    iget-object v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->data:[I

    aget v0, v0, v1

    if-eq v0, v8, :cond_a

    if-nez p4, :cond_9

    iget v0, v7, Lcom/ibm/icu/impl/Trie2Writable;->dataNullOffset:I

    if-ne v1, v0, :cond_a

    :cond_9
    :goto_3
    const/4 v0, 0x1

    goto :goto_5

    :cond_a
    :goto_4
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_5

    if-ltz v12, :cond_b

    .line 489
    invoke-direct {v7, v15, v12}, Lcom/ibm/icu/impl/Trie2Writable;->setIndex2Entry(II)V

    goto :goto_2

    .line 492
    :cond_b
    invoke-direct {v7, v14, v10}, Lcom/ibm/icu/impl/Trie2Writable;->getDataBlock(IZ)I

    move-result v0

    .line 493
    invoke-direct {v7, v0, v8}, Lcom/ibm/icu/impl/Trie2Writable;->writeBlock(II)V

    move v12, v0

    goto :goto_2

    :cond_c
    if-lez v13, :cond_d

    .line 502
    invoke-direct {v7, v14, v10}, Lcom/ibm/icu/impl/Trie2Writable;->getDataBlock(IZ)I

    move-result v1

    const/4 v2, 0x0

    .line 503
    iget v5, v7, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    move-object/from16 v0, p0

    move v3, v13

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/Trie2Writable;->fillBlock(IIIIIZ)V

    :cond_d
    return-object v7

    .line 398
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid code point range."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method public setRange(Lcom/ibm/icu/impl/Trie2$Range;Z)Lcom/ibm/icu/impl/Trie2Writable;
    .locals 3

    const/4 v0, 0x0

    .line 525
    iput v0, p0, Lcom/ibm/icu/impl/Trie2Writable;->fHash:I

    .line 526
    iget-boolean v0, p1, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-eqz v0, :cond_2

    .line 527
    iget v0, p1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    :goto_0
    iget v1, p1, Lcom/ibm/icu/impl/Trie2$Range;->endCodePoint:I

    if-gt v0, v1, :cond_3

    if-nez p2, :cond_0

    int-to-char v1, v0

    .line 528
    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->getFromU16SingleLead(C)I

    move-result v1

    iget v2, p0, Lcom/ibm/icu/impl/Trie2Writable;->initialValue:I

    if-ne v1, v2, :cond_1

    :cond_0
    int-to-char v1, v0

    .line 529
    iget v2, p1, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    invoke-virtual {p0, v1, v2}, Lcom/ibm/icu/impl/Trie2Writable;->setForLeadSurrogateCodeUnit(CI)Lcom/ibm/icu/impl/Trie2Writable;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 533
    :cond_2
    iget v0, p1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    iget v1, p1, Lcom/ibm/icu/impl/Trie2$Range;->endCodePoint:I

    iget p1, p1, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/ibm/icu/impl/Trie2Writable;->setRange(IIIZ)Lcom/ibm/icu/impl/Trie2Writable;

    :cond_3
    return-object p0
.end method

.method public toTrie2_16()Lcom/ibm/icu/impl/Trie2_16;
    .locals 2

    .line 983
    new-instance v0, Lcom/ibm/icu/impl/Trie2_16;

    invoke-direct {v0}, Lcom/ibm/icu/impl/Trie2_16;-><init>()V

    .line 984
    sget-object v1, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->freeze(Lcom/ibm/icu/impl/Trie2;Lcom/ibm/icu/impl/Trie2$ValueWidth;)V

    return-object v0
.end method

.method public toTrie2_32()Lcom/ibm/icu/impl/Trie2_32;
    .locals 2

    .line 994
    new-instance v0, Lcom/ibm/icu/impl/Trie2_32;

    invoke-direct {v0}, Lcom/ibm/icu/impl/Trie2_32;-><init>()V

    .line 995
    sget-object v1, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_32:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->freeze(Lcom/ibm/icu/impl/Trie2;Lcom/ibm/icu/impl/Trie2$ValueWidth;)V

    return-object v0
.end method
