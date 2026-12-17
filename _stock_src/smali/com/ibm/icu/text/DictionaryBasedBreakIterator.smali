.class public Lcom/ibm/icu/text/DictionaryBasedBreakIterator;
.super Lcom/ibm/icu/text/RuleBasedBreakIterator;
.source "DictionaryBasedBreakIterator.java"


# instance fields
.field cachedBreakPositions:[I

.field private dictionary:Lcom/ibm/icu/text/BreakDictionary;

.field positionInCache:I

.field private usingCTDictionary:Z


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->usingCTDictionary:Z

    .line 91
    invoke-static {p1}, Lcom/ibm/icu/text/RBBIDataWrapper;->get(Ljava/io/InputStream;)Lcom/ibm/icu/text/RBBIDataWrapper;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->dictionary:Lcom/ibm/icu/text/BreakDictionary;

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->usingCTDictionary:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->usingCTDictionary:Z

    .line 119
    invoke-static {p1}, Lcom/ibm/icu/text/RBBIDataWrapper;->get(Ljava/io/InputStream;)Lcom/ibm/icu/text/RBBIDataWrapper;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    .line 120
    new-instance p1, Lcom/ibm/icu/text/BreakDictionary;

    invoke-direct {p1, p2}, Lcom/ibm/icu/text/BreakDictionary;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->dictionary:Lcom/ibm/icu/text/BreakDictionary;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 50
    iput-boolean p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->usingCTDictionary:Z

    .line 106
    new-instance p1, Lcom/ibm/icu/text/BreakDictionary;

    invoke-direct {p1, p2}, Lcom/ibm/icu/text/BreakDictionary;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->dictionary:Lcom/ibm/icu/text/BreakDictionary;

    return-void
.end method

.method private divideUpDictionaryRange(II)V
    .locals 12

    .line 380
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->getText()Ljava/text/CharacterIterator;

    move-result-object v0

    .line 386
    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 387
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CICurrent32(Ljava/text/CharacterIterator;)I

    move-result v1

    .line 388
    :goto_0
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->isDictionaryChar(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 389
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    move-result v1

    goto :goto_0

    .line 405
    :cond_0
    new-instance v1, Ljava/util/Stack;

    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    .line 406
    new-instance v2, Ljava/util/Stack;

    invoke-direct {v2}, Ljava/util/Stack;-><init>()V

    .line 407
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 422
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v4

    const/4 v5, 0x0

    .line 426
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CICurrent32(Ljava/text/CharacterIterator;)I

    move-result v6

    const/4 v7, 0x0

    :cond_1
    const/4 v8, 0x0

    .line 433
    :goto_1
    iget-object v9, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->dictionary:Lcom/ibm/icu/text/BreakDictionary;

    invoke-virtual {v9, v8, v7}, Lcom/ibm/icu/text/BreakDictionary;->at(II)S

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_2

    .line 434
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    :cond_2
    iget-object v9, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->dictionary:Lcom/ibm/icu/text/BreakDictionary;

    int-to-char v6, v6

    invoke-virtual {v9, v8, v6}, Lcom/ibm/icu/text/BreakDictionary;->at(IC)S

    move-result v6

    const v8, 0xffff

    and-int/2addr v6, v8

    if-ne v6, v8, :cond_3

    .line 449
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_6

    :cond_3
    if-eqz v6, :cond_5

    .line 457
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v8

    if-lt v8, p2, :cond_4

    goto :goto_2

    .line 537
    :cond_4
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    move-result v8

    move v11, v8

    move v8, v6

    move v6, v11

    goto :goto_1

    .line 461
    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v6

    if-le v6, v4, :cond_6

    .line 462
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v4

    .line 463
    invoke-virtual {v1}, Ljava/util/Stack;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Stack;

    check-cast v5, Ljava/util/Stack;

    .line 477
    :cond_6
    :goto_3
    invoke-virtual {v2}, Ljava/util/Stack;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 479
    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    goto :goto_3

    .line 487
    :cond_7
    invoke-virtual {v2}, Ljava/util/Stack;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    if-eqz v5, :cond_9

    if-ge v4, p2, :cond_8

    add-int/lit8 v1, v4, 0x1

    .line 491
    invoke-interface {v0, v1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-object v1, v5

    goto :goto_5

    :cond_8
    move-object v1, v5

    goto/16 :goto_6

    .line 498
    :cond_9
    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v6

    if-eqz v6, :cond_a

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v8

    if-eq v6, v8, :cond_b

    :cond_a
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v6

    if-eq v6, p1, :cond_b

    .line 501
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    :cond_b
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    .line 504
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 514
    :cond_c
    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 516
    :goto_4
    invoke-virtual {v1}, Ljava/util/Stack;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ge v8, v9, :cond_d

    .line 518
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 519
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 521
    :cond_d
    invoke-virtual {v1, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v0, v6}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 527
    :goto_5
    invoke-static {v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->CICurrent32(Ljava/text/CharacterIterator;)I

    move-result v6

    .line 529
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v8

    if-lt v8, p2, :cond_1

    .line 547
    :goto_6
    invoke-virtual {v1}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 548
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 550
    :cond_e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    .line 558
    aput p1, p2, v7

    const/4 p1, 0x0

    .line 560
    :goto_7
    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result p2

    if-ge p1, p2, :cond_f

    .line 561
    iget-object p2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/util/Stack;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, p2, v0

    move p1, v0

    goto :goto_7

    .line 563
    :cond_f
    iput v7, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    return-void
.end method


# virtual methods
.method public first()I
    .locals 1

    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    const/4 v0, 0x0

    .line 140
    iput v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fDictionaryCharCount:I

    .line 141
    iput v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 142
    invoke-super {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->first()I

    move-result v0

    return v0
.end method

.method public following(I)I
    .locals 4

    .line 255
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->getText()Ljava/text/CharacterIterator;

    move-result-object v0

    .line 256
    invoke-static {p1, v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->checkOffset(ILjava/text/CharacterIterator;)V

    .line 262
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    aget v3, v1, v2

    if-lt p1, v3, :cond_2

    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    aget v1, v1, v3

    if-lt p1, v1, :cond_0

    goto :goto_1

    .line 272
    :cond_0
    iput v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 274
    :goto_0
    iget v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    iget-object v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget v2, v2, v1

    if-lt p1, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 275
    iput v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    goto :goto_0

    .line 276
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    iget v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    aget p1, p1, v1

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 277
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result p1

    return p1

    :cond_2
    :goto_1
    const/4 v0, 0x0

    .line 264
    iput-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    .line 265
    invoke-super {p0, p1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->following(I)I

    move-result p1

    return p1
.end method

.method public getRuleStatus()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getRuleStatusVec([I)I
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 316
    array-length v1, p1

    if-lt v1, v0, :cond_0

    const/4 v1, 0x0

    .line 317
    aput v1, p1, v1

    :cond_0
    return v0
.end method

.method protected handleNext()I
    .locals 6

    .line 327
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->getText()Ljava/text/CharacterIterator;

    move-result-object v0

    .line 332
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    iget v4, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    array-length v1, v1

    sub-int/2addr v1, v3

    if-ne v4, v1, :cond_1

    .line 337
    :cond_0
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v1

    .line 338
    iput v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fDictionaryCharCount:I

    .line 339
    invoke-super {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext()I

    move-result v4

    .line 344
    iget-boolean v5, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->usingCTDictionary:Z

    if-nez v5, :cond_3

    iget v5, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fDictionaryCharCount:I

    if-le v5, v3, :cond_3

    sub-int v5, v4, v1

    if-le v5, v3, :cond_3

    .line 345
    invoke-direct {p0, v1, v4}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->divideUpDictionaryRange(II)V

    .line 359
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v1, :cond_2

    .line 360
    iget v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 361
    aget v1, v1, v2

    invoke-interface {v0, v1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 362
    iget-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    iget v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    aget v0, v0, v1

    return v0

    .line 365
    :cond_2
    invoke-static {v2}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    const/16 v0, -0x270f

    return v0

    :cond_3
    const/4 v0, 0x0

    .line 351
    iput-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    return v4
.end method

.method public last()I
    .locals 1

    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    const/4 v0, 0x0

    .line 153
    iput v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fDictionaryCharCount:I

    .line 154
    iput v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 155
    invoke-super {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->last()I

    move-result v0

    return v0
.end method

.method public preceding(I)I
    .locals 4

    .line 220
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->getText()Ljava/text/CharacterIterator;

    move-result-object v0

    .line 221
    invoke-static {p1, v0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->checkOffset(ILjava/text/CharacterIterator;)V

    .line 227
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    aget v3, v1, v2

    if-le p1, v3, :cond_2

    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    aget v1, v1, v3

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 237
    :cond_0
    iput v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 239
    :goto_0
    iget v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    iget-object v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget v2, v2, v1

    if-le p1, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 240
    iput v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    goto :goto_0

    .line 241
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 242
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    aget p1, v1, p1

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 243
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result p1

    return p1

    :cond_2
    :goto_1
    const/4 v0, 0x0

    .line 229
    iput-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    .line 230
    invoke-super {p0, p1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->preceding(I)I

    move-result p1

    return p1
.end method

.method public previous()I
    .locals 4

    .line 165
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->getText()Ljava/text/CharacterIterator;

    move-result-object v0

    .line 169
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v1, :cond_0

    iget v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    if-lez v2, :cond_0

    add-int/lit8 v2, v2, -0x1

    .line 170
    iput v2, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    .line 171
    aget v1, v1, v2

    invoke-interface {v0, v1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 172
    iget-object v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    iget v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    aget v0, v0, v1

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 181
    iput-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    .line 182
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->current()I

    move-result v1

    .line 183
    invoke-super {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v2

    .line 185
    iget-object v3, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v3, :cond_1

    .line 186
    array-length v0, v3

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    return v2

    :cond_1
    :goto_0
    if-ge v2, v1, :cond_3

    .line 191
    invoke-virtual {p0}, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->next()I

    move-result v3

    if-lt v3, v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    goto :goto_0

    .line 200
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    if-eqz v1, :cond_4

    .line 201
    array-length v1, v1

    add-int/lit8 v1, v1, -0x2

    iput v1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    :cond_4
    const/4 v1, -0x1

    if-eq v2, v1, :cond_5

    .line 205
    invoke-interface {v0, v2}, Ljava/text/CharacterIterator;->setIndex(I)C

    :cond_5
    return v2
.end method

.method public setText(Ljava/text/CharacterIterator;)V
    .locals 0

    .line 126
    invoke-super {p0, p1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->setText(Ljava/text/CharacterIterator;)V

    const/4 p1, 0x0

    .line 127
    iput-object p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->cachedBreakPositions:[I

    const/4 p1, 0x0

    .line 128
    iput p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->fDictionaryCharCount:I

    .line 129
    iput p1, p0, Lcom/ibm/icu/text/DictionaryBasedBreakIterator;->positionInCache:I

    return-void
.end method
