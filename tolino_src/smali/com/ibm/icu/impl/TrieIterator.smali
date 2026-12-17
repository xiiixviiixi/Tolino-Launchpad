.class public Lcom/ibm/icu/impl/TrieIterator;
.super Ljava/lang/Object;
.source "TrieIterator.java"

# interfaces
.implements Lcom/ibm/icu/util/RangeValueIterator;


# static fields
.field private static final BMP_INDEX_LENGTH_:I = 0x800

.field private static final DATA_BLOCK_LENGTH_:I = 0x20

.field private static final LEAD_SURROGATE_MIN_VALUE_:I = 0xd800

.field private static final TRAIL_SURROGATE_COUNT_:I = 0x400

.field private static final TRAIL_SURROGATE_INDEX_BLOCK_LENGTH_:I = 0x20

.field private static final TRAIL_SURROGATE_MIN_VALUE_:I = 0xdc00


# instance fields
.field private m_currentCodepoint_:I

.field private m_initialValue_:I

.field private m_nextBlockIndex_:I

.field private m_nextBlock_:I

.field private m_nextCodepoint_:I

.field private m_nextIndex_:I

.field private m_nextTrailIndexOffset_:I

.field private m_nextValue_:I

.field private m_trie_:Lcom/ibm/icu/impl/Trie;


# direct methods
.method public constructor <init>(Lcom/ibm/icu/impl/Trie;)V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 100
    iput-object p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    .line 102
    invoke-virtual {p1}, Lcom/ibm/icu/impl/Trie;->getInitialValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/TrieIterator;->extract(I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_initialValue_:I

    .line 103
    invoke-virtual {p0}, Lcom/ibm/icu/impl/TrieIterator;->reset()V

    return-void

    .line 97
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Argument trie cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final calculateNextBMPElement(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z
    .locals 5

    .line 196
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 197
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 198
    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    .line 199
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 200
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->checkBlockDetail(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 201
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v3, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    return v2

    .line 207
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    const/high16 v3, 0x10000

    const/4 v4, 0x0

    if-ge v1, v3, :cond_3

    const v3, 0xd800

    if-ne v1, v3, :cond_1

    const/16 v1, 0x800

    .line 214
    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    goto :goto_0

    :cond_1
    const v3, 0xdc00

    if-ne v1, v3, :cond_2

    shr-int/lit8 v1, v1, 0x5

    .line 218
    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    goto :goto_0

    .line 220
    :cond_2
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    .line 223
    :goto_0
    iput v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 224
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->checkBlock(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 225
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v3, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    return v2

    :cond_3
    sub-int/2addr v1, v2

    .line 230
    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    .line 231
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    return v4
.end method

.method private final calculateNextSupplementaryElement(Lcom/ibm/icu/util/RangeValueIterator$Element;)V
    .locals 8

    .line 254
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 255
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    .line 256
    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 258
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v1

    const v2, 0xdc00

    if-eq v1, v2, :cond_1

    .line 262
    invoke-direct {p0}, Lcom/ibm/icu/impl/TrieIterator;->checkNullNextTrailIndex()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->checkBlockDetail(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 263
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    .line 265
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    return-void

    .line 269
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    .line 270
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    .line 271
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->checkTrailBlock(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 272
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    .line 274
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    return-void

    .line 278
    :cond_1
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v1

    :goto_0
    if-ge v1, v2, :cond_8

    .line 282
    iget-object v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v3, v3, Lcom/ibm/icu/impl/Trie;->m_index_:[C

    shr-int/lit8 v4, v1, 0x5

    aget-char v3, v3, v4

    shl-int/lit8 v3, v3, 0x2

    .line 285
    iget-object v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v4, v4, Lcom/ibm/icu/impl/Trie;->m_dataOffset_:I

    const/4 v5, 0x0

    if-ne v3, v4, :cond_3

    .line 287
    iget v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_initialValue_:I

    if-eq v0, v4, :cond_2

    .line 288
    iput v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 289
    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    .line 290
    iput v5, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 291
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    .line 293
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x20

    int-to-char v3, v1

    .line 303
    invoke-static {v3, v2}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result v3

    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    goto :goto_0

    .line 308
    :cond_3
    iget-object v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v4, v4, Lcom/ibm/icu/impl/Trie;->m_dataManipulate_:Lcom/ibm/icu/impl/Trie$DataManipulate;

    if-eqz v4, :cond_7

    .line 313
    iget-object v4, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v4, v4, Lcom/ibm/icu/impl/Trie;->m_dataManipulate_:Lcom/ibm/icu/impl/Trie$DataManipulate;

    iget-object v6, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    and-int/lit8 v7, v1, 0x1f

    add-int/2addr v3, v7

    invoke-virtual {v6, v3}, Lcom/ibm/icu/impl/Trie;->getValue(I)I

    move-result v3

    invoke-interface {v4, v3}, Lcom/ibm/icu/impl/Trie$DataManipulate;->getFoldingOffset(I)I

    move-result v3

    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    if-gtz v3, :cond_5

    .line 318
    iget v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_initialValue_:I

    if-eq v0, v3, :cond_4

    .line 319
    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 320
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v1, v1, Lcom/ibm/icu/impl/Trie;->m_dataOffset_:I

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    .line 321
    iput v5, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 322
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    .line 324
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    return-void

    .line 327
    :cond_4
    iget v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    add-int/lit16 v3, v3, 0x400

    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    goto :goto_1

    .line 329
    :cond_5
    iput v5, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    .line 330
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->checkTrailBlock(I)Z

    move-result v3

    if-nez v3, :cond_6

    .line 331
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    .line 333
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    return-void

    :cond_6
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 309
    :cond_7
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "The field DataManipulate in this Trie is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 341
    :cond_8
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    const/high16 v2, 0x110000

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/ibm/icu/impl/TrieIterator;->setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V

    return-void
.end method

.method private final checkBlock(I)Z
    .locals 4

    .line 385
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    .line 386
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v1, v1, Lcom/ibm/icu/impl/Trie;->m_index_:[C

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    aget-char v1, v1, v2

    shl-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    const/16 v2, 0x20

    if-ne v1, v0, :cond_0

    .line 388
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    sub-int v1, v0, v1

    if-lt v1, v2, :cond_0

    add-int/2addr v0, v2

    .line 392
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    goto :goto_0

    .line 394
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v1, v1, Lcom/ibm/icu/impl/Trie;->m_dataOffset_:I

    const/4 v3, 0x0

    if-ne v0, v1, :cond_2

    .line 396
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_initialValue_:I

    if-eq p1, v0, :cond_1

    .line 397
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 398
    iput v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    return v3

    .line 401
    :cond_1
    iget p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    goto :goto_0

    .line 404
    :cond_2
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/TrieIterator;->checkBlockDetail(I)Z

    move-result p1

    if-nez p1, :cond_3

    return v3

    :cond_3
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final checkBlockDetail(I)Z
    .locals 4

    .line 359
    :goto_0
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    .line 360
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    add-int/2addr v3, v0

    invoke-virtual {v1, v3}, Lcom/ibm/icu/impl/Trie;->getValue(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/TrieIterator;->extract(I)I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    if-eq v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 365
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 366
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    goto :goto_0

    :cond_1
    return v2
.end method

.method private final checkNullNextTrailIndex()Z
    .locals 4

    .line 450
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    if-gtz v0, :cond_1

    .line 451
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    add-int/lit16 v0, v0, 0x3ff

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    .line 452
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v0

    .line 453
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v1, v1, Lcom/ibm/icu/impl/Trie;->m_index_:[C

    shr-int/lit8 v2, v0, 0x5

    aget-char v1, v1, v2

    shl-int/lit8 v1, v1, 0x2

    .line 456
    iget-object v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v2, v2, Lcom/ibm/icu/impl/Trie;->m_dataManipulate_:Lcom/ibm/icu/impl/Trie$DataManipulate;

    if-eqz v2, :cond_0

    .line 460
    iget-object v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v2, v2, Lcom/ibm/icu/impl/Trie;->m_dataManipulate_:Lcom/ibm/icu/impl/Trie$DataManipulate;

    iget-object v3, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    and-int/lit8 v0, v0, 0x1f

    add-int/2addr v1, v0

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/Trie;->getValue(I)I

    move-result v0

    invoke-interface {v2, v0}, Lcom/ibm/icu/impl/Trie$DataManipulate;->getFoldingOffset(I)I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 463
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    const/16 v0, 0x20

    .line 464
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    return v1

    .line 457
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "The field DataManipulate in this Trie is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private final checkTrailBlock(I)Z
    .locals 3

    .line 425
    :goto_0
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    const/4 v0, 0x0

    .line 428
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    .line 430
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/TrieIterator;->checkBlock(I)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 433
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    .line 434
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    goto :goto_0

    :cond_1
    return v2
.end method

.method private final setResult(Lcom/ibm/icu/util/RangeValueIterator$Element;III)V
    .locals 0

    .line 178
    iput p2, p1, Lcom/ibm/icu/util/RangeValueIterator$Element;->start:I

    .line 179
    iput p3, p1, Lcom/ibm/icu/util/RangeValueIterator$Element;->limit:I

    .line 180
    iput p4, p1, Lcom/ibm/icu/util/RangeValueIterator$Element;->value:I

    return-void
.end method


# virtual methods
.method protected extract(I)I
    .locals 0

    return p1
.end method

.method public final next(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z
    .locals 3

    .line 120
    iget v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    const v1, 0x10ffff

    if-le v0, v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/high16 v1, 0x10000

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    .line 123
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/TrieIterator;->calculateNextBMPElement(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 127
    :cond_1
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/TrieIterator;->calculateNextSupplementaryElement(Lcom/ibm/icu/util/RangeValueIterator$Element;)V

    return v2
.end method

.method public final reset()V
    .locals 3

    const/4 v0, 0x0

    .line 136
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_currentCodepoint_:I

    .line 137
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextCodepoint_:I

    .line 138
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextIndex_:I

    .line 139
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget-object v1, v1, Lcom/ibm/icu/impl/Trie;->m_index_:[C

    aget-char v1, v1, v0

    shl-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    .line 140
    iget-object v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v2, v2, Lcom/ibm/icu/impl/Trie;->m_dataOffset_:I

    if-ne v1, v2, :cond_0

    .line 141
    iget v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_initialValue_:I

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    goto :goto_0

    .line 144
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_trie_:Lcom/ibm/icu/impl/Trie;

    iget v2, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlock_:I

    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/Trie;->getValue(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/TrieIterator;->extract(I)I

    move-result v1

    iput v1, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextValue_:I

    .line 146
    :goto_0
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextBlockIndex_:I

    const/16 v0, 0x20

    .line 147
    iput v0, p0, Lcom/ibm/icu/impl/TrieIterator;->m_nextTrailIndexOffset_:I

    return-void
.end method
