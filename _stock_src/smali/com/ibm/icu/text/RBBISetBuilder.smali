.class Lcom/ibm/icu/text/RBBISetBuilder;
.super Ljava/lang/Object;
.source "RBBISetBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;,
        Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;
    }
.end annotation


# instance fields
.field dm:Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;

.field fGroupCount:I

.field fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

.field fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

.field fSawBOF:Z

.field fTrie:Lcom/ibm/icu/impl/IntTrieBuilder;

.field fTrieSize:I


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/RBBIRuleBuilder;)V
    .locals 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 324
    new-instance v0, Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;-><init>(Lcom/ibm/icu/text/RBBISetBuilder;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->dm:Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;

    .line 145
    iput-object p1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    return-void
.end method


# virtual methods
.method addValToSet(Lcom/ibm/icu/text/RBBINode;I)V
    .locals 2

    .line 374
    new-instance v0, Lcom/ibm/icu/text/RBBINode;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    .line 375
    iput p2, v0, Lcom/ibm/icu/text/RBBINode;->fVal:I

    .line 376
    iget-object p2, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    if-nez p2, :cond_0

    .line 377
    iput-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 378
    iput-object p1, v0, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    goto :goto_0

    .line 383
    :cond_0
    new-instance p2, Lcom/ibm/icu/text/RBBINode;

    const/16 v1, 0x9

    invoke-direct {p2, v1}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    .line 384
    iget-object v1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iput-object v1, p2, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 385
    iput-object v0, p2, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    .line 386
    iget-object v0, p2, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iput-object p2, v0, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    .line 387
    iget-object v0, p2, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iput-object p2, v0, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    .line 388
    iput-object p2, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 389
    iput-object p1, p2, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    :goto_0
    return-void
.end method

.method addValToSets(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ibm/icu/text/RBBINode;",
            ">;I)V"
        }
    .end annotation

    .line 368
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RBBINode;

    .line 369
    invoke-virtual {p0, v0, p2}, Lcom/ibm/icu/text/RBBISetBuilder;->addValToSet(Lcom/ibm/icu/text/RBBINode;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method build()V
    .locals 10

    .line 158
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string/jumbo v1, "usets"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBISetBuilder;->printSets()V

    .line 163
    :cond_0
    new-instance v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    invoke-direct {v0}, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    const/4 v1, 0x0

    .line 164
    iput v1, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    .line 165
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    const v2, 0x10ffff

    iput v2, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    .line 170
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fUSetNodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/RBBINode;

    .line 171
    iget-object v3, v2, Lcom/ibm/icu/text/RBBINode;->fInputSet:Lcom/ibm/icu/text/UnicodeSet;

    .line 172
    invoke-virtual {v3}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v4

    .line 174
    iget-object v5, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    const/4 v6, 0x0

    :goto_1
    if-lt v6, v4, :cond_1

    goto :goto_0

    .line 180
    :cond_1
    invoke-virtual {v3, v6}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v7

    .line 181
    invoke-virtual {v3, v6}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v8

    .line 185
    :goto_2
    iget v9, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    if-ge v9, v7, :cond_2

    .line 186
    iget-object v5, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_2

    .line 195
    :cond_2
    iget v9, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    if-ge v9, v7, :cond_3

    .line 196
    invoke-virtual {v5, v7}, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->split(I)V

    goto :goto_1

    .line 205
    :cond_3
    iget v7, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    if-le v7, v8, :cond_4

    add-int/lit8 v7, v8, 0x1

    .line 206
    invoke-virtual {v5, v7}, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->split(I)V

    .line 211
    :cond_4
    iget-object v7, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    const/4 v9, -0x1

    if-ne v7, v9, :cond_5

    .line 212
    iget-object v7, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_5
    iget v7, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    if-ne v8, v7, :cond_6

    add-int/lit8 v6, v6, 0x1

    .line 219
    :cond_6
    iget-object v5, v5, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_1

    .line 223
    :cond_7
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string v1, "range"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_8

    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBISetBuilder;->printRanges()V

    .line 237
    :cond_8
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    :goto_3
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    .line 238
    iget-object v3, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    :goto_4
    if-eq v3, v0, :cond_a

    .line 239
    iget-object v4, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    iget-object v5, v3, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 240
    iget v3, v3, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    iput v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    goto :goto_5

    .line 238
    :cond_9
    iget-object v3, v3, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_4

    .line 244
    :cond_a
    :goto_5
    iget v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    if-nez v3, :cond_b

    .line 245
    iget v3, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fGroupCount:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fGroupCount:I

    add-int/2addr v3, v1

    .line 246
    iput v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    .line 247
    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->setDictionaryFlag()V

    .line 248
    iget-object v2, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    iget v3, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fGroupCount:I

    add-int/2addr v3, v1

    invoke-virtual {p0, v2, v3}, Lcom/ibm/icu/text/RBBISetBuilder;->addValToSets(Ljava/util/List;I)V

    .line 237
    :cond_b
    iget-object v0, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_3

    .line 265
    :cond_c
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fUSetNodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBINode;

    .line 266
    iget-object v4, v3, Lcom/ibm/icu/text/RBBINode;->fInputSet:Lcom/ibm/icu/text/UnicodeSet;

    const-string v5, "eof"

    .line 267
    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/UnicodeSet;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 268
    invoke-virtual {p0, v3, v2}, Lcom/ibm/icu/text/RBBISetBuilder;->addValToSet(Lcom/ibm/icu/text/RBBINode;I)V

    :cond_e
    const-string v5, "bof"

    .line 270
    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/UnicodeSet;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 271
    invoke-virtual {p0, v3, v1}, Lcom/ibm/icu/text/RBBISetBuilder;->addValToSet(Lcom/ibm/icu/text/RBBINode;I)V

    .line 272
    iput-boolean v2, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fSawBOF:Z

    goto :goto_6

    .line 277
    :cond_f
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string v1, "rgroup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_10

    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBISetBuilder;->printRangeGroups()V

    .line 278
    :cond_10
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string v1, "esets"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_11

    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBISetBuilder;->printSets()V

    .line 285
    :cond_11
    new-instance v0, Lcom/ibm/icu/impl/IntTrieBuilder;

    const/4 v4, 0x0

    const v5, 0x186a0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/IntTrieBuilder;-><init>([IIIIZ)V

    iput-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fTrie:Lcom/ibm/icu/impl/IntTrieBuilder;

    .line 291
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    :goto_7
    if-eqz v0, :cond_12

    .line 292
    iget-object v1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fTrie:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    iget v4, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    add-int/2addr v4, v2

    iget v5, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    invoke-virtual {v1, v3, v4, v5, v2}, Lcom/ibm/icu/impl/IntTrieBuilder;->setRange(IIIZ)Z

    .line 291
    iget-object v0, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_7

    :cond_12
    return-void
.end method

.method getFirstChar(I)I
    .locals 2

    .line 423
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    :goto_0
    if-eqz v0, :cond_1

    .line 424
    iget v1, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    if-ne v1, p1, :cond_0

    .line 425
    iget p1, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    goto :goto_1

    .line 423
    :cond_0
    iget-object v0, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method getNumCharCategories()I
    .locals 1

    .line 400
    iget v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fGroupCount:I

    add-int/lit8 v0, v0, 0x3

    return v0
.end method

.method getTrieSize()I
    .locals 5

    const/4 v0, 0x0

    .line 336
    :try_start_0
    iget-object v1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fTrie:Lcom/ibm/icu/impl/IntTrieBuilder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/ibm/icu/text/RBBISetBuilder;->dm:Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;

    invoke-virtual {v1, v2, v3, v4}, Lcom/ibm/icu/impl/IntTrieBuilder;->serialize(Ljava/io/OutputStream;ZLcom/ibm/icu/impl/TrieBuilder$DataManipulate;)I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 338
    :catch_0
    invoke-static {v0}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    :goto_0
    return v0
.end method

.method printRangeGroups()V
    .locals 9

    .line 480
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\nRanges grouped by Unicode Set Membership...\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 481
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const-string v3, "\n"

    if-eqz v0, :cond_8

    .line 482
    iget v4, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    const v5, 0xbfff

    and-int/2addr v4, v5

    if-le v4, v2, :cond_7

    const/16 v2, 0xa

    const-string v5, " "

    if-ge v4, v2, :cond_0

    .line 485
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 486
    :cond_0
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 488
    iget v2, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    and-int/lit16 v2, v2, 0x4000

    if-eqz v2, :cond_1

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, " <DICT> "

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    :cond_1
    const/4 v2, 0x0

    .line 490
    :goto_1
    iget-object v6, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_3

    .line 491
    iget-object v6, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/text/RBBINode;

    .line 493
    iget-object v6, v6, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v6, :cond_2

    .line 495
    iget-object v6, v6, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v6, :cond_2

    .line 496
    iget v7, v6, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    .line 497
    iget-object v6, v6, Lcom/ibm/icu/text/RBBINode;->fText:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v6, "anon"

    .line 500
    :goto_2
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v7, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move-object v2, v0

    const/4 v5, 0x0

    :goto_3
    if-eqz v2, :cond_6

    .line 505
    iget v6, v2, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    iget v7, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    if-ne v6, v7, :cond_5

    add-int/lit8 v6, v5, 0x1

    .line 506
    rem-int/lit8 v5, v5, 0x5

    if-nez v5, :cond_4

    .line 507
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "\n    "

    invoke-virtual {v5, v7}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 509
    :cond_4
    iget v5, v2, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    const/4 v7, -0x1

    invoke-static {v5, v7}, Lcom/ibm/icu/text/RBBINode;->printHex(II)V

    .line 510
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "-"

    invoke-virtual {v5, v7}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 511
    iget v5, v2, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    invoke-static {v5, v1}, Lcom/ibm/icu/text/RBBINode;->printHex(II)V

    move v5, v6

    .line 504
    :cond_5
    iget-object v2, v2, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_3

    .line 514
    :cond_6
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    move v2, v4

    .line 481
    :cond_7
    iget-object v0, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto/16 :goto_0

    .line 517
    :cond_8
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method printRanges()V
    .locals 5

    .line 445
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n\n Nonoverlapping Ranges ...\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 446
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRangeList:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    :goto_0
    if-eqz v0, :cond_2

    .line 447
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNum:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fStartChar:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fEndChar:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 449
    :goto_1
    iget-object v2, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 450
    iget-object v2, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fIncludesSets:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/RBBINode;

    .line 452
    iget-object v2, v2, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v2, :cond_0

    .line 454
    iget-object v2, v2, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v2, :cond_0

    .line 455
    iget v3, v2, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 456
    iget-object v2, v2, Lcom/ibm/icu/text/RBBINode;->fText:Ljava/lang/String;

    goto :goto_2

    :cond_0
    const-string v2, "anon"

    .line 459
    :goto_2
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 461
    :cond_1
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 446
    iget-object v0, v0, Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;->fNext:Lcom/ibm/icu/text/RBBISetBuilder$RangeDescriptor;

    goto :goto_0

    :cond_2
    return-void
.end method

.method printSets()V
    .locals 7

    .line 531
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n\nUnicode Sets List\n------------------\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 532
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fUSetNodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "\n"

    if-ge v0, v1, :cond_2

    .line 538
    iget-object v1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fUSetNodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/RBBINode;

    const/4 v3, 0x2

    .line 541
    invoke-static {v3, v0}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    .line 543
    iget-object v4, v1, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v4, :cond_0

    .line 545
    iget-object v4, v4, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    if-eqz v4, :cond_0

    .line 546
    iget v5, v4, Lcom/ibm/icu/text/RBBINode;->fType:I

    if-ne v5, v3, :cond_0

    .line 547
    iget-object v3, v4, Lcom/ibm/icu/text/RBBINode;->fText:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const-string v3, "anonymous"

    .line 550
    :goto_1
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 551
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "   "

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 552
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v4, v1, Lcom/ibm/icu/text/RBBINode;->fText:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 553
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 554
    iget-object v2, v1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    if-eqz v2, :cond_1

    .line 555
    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/RBBINode;->printTree(Z)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 558
    :cond_2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method sawBOF()Z
    .locals 1

    .line 410
    iget-boolean v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fSawBOF:Z

    return v0
.end method

.method serializeTrie(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lcom/ibm/icu/text/RBBISetBuilder;->fTrie:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget-object v1, p0, Lcom/ibm/icu/text/RBBISetBuilder;->dm:Lcom/ibm/icu/text/RBBISetBuilder$RBBIDataManipulate;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2, v1}, Lcom/ibm/icu/impl/IntTrieBuilder;->serialize(Ljava/io/OutputStream;ZLcom/ibm/icu/impl/TrieBuilder$DataManipulate;)I

    return-void
.end method
