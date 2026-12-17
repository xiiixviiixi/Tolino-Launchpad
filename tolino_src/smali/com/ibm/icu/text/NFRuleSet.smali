.class final Lcom/ibm/icu/text/NFRuleSet;
.super Ljava/lang/Object;
.source "NFRuleSet.java"


# static fields
.field private static final RECURSION_LIMIT:I = 0x32


# instance fields
.field private fractionRules:[Lcom/ibm/icu/text/NFRule;

.field private isFractionRuleSet:Z

.field private name:Ljava/lang/String;

.field private negativeNumberRule:Lcom/ibm/icu/text/NFRule;

.field private recursionCount:I

.field private rules:[Lcom/ibm/icu/text/NFRule;


# direct methods
.method public constructor <init>([Ljava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/ibm/icu/text/NFRule;

    .line 49
    iput-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    .line 64
    iput v0, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    .line 84
    aget-object v1, p1, p2

    .line 86
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "Empty rule set description"

    if-eqz v2, :cond_4

    .line 94
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x25

    if-ne v2, v4, :cond_2

    const/16 v2, 0x3a

    .line 95
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_1

    .line 99
    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    .line 100
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v2, v0, :cond_0

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 104
    aput-object v1, p1, p2

    goto :goto_1

    .line 97
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Rule set name doesn\'t end in colon"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    const-string p1, "%default"

    .line 110
    iput-object p1, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    .line 113
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    return-void

    .line 114
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 87
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method private findFractionRuleSetRule(D)Lcom/ibm/icu/text/NFRule;
    .locals 13

    .line 591
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v2

    const/4 v0, 0x1

    .line 592
    :goto_0
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v5, v4

    if-ge v0, v5, :cond_0

    .line 593
    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/ibm/icu/text/NFRuleSet;->lcm(JJ)J

    move-result-wide v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    long-to-double v4, v2

    .line 595
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    const-wide v6, 0x7fffffffffffffffL

    const/4 v0, 0x0

    .line 601
    :goto_1
    iget-object v8, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v9, v8

    if-ge v1, v9, :cond_4

    .line 608
    aget-object v8, v8, v1

    invoke-virtual {v8}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v8

    mul-long v8, v8, v4

    rem-long/2addr v8, v2

    sub-long v10, v2, v8

    cmp-long v12, v10, v8

    if-gez v12, :cond_1

    move-wide v8, v10

    :cond_1
    cmp-long v10, v8, v6

    if-gez v10, :cond_3

    const-wide/16 v6, 0x0

    cmp-long v0, v8, v6

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    move-wide v6, v8

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    move v1, v0

    :goto_2
    add-int/lit8 v0, v1, 0x1

    .line 636
    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v3, v2

    if-ge v0, v3, :cond_6

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v2

    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-nez v6, :cond_6

    .line 638
    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    cmp-long v6, v2, v4

    if-ltz v6, :cond_5

    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    const-wide/16 v2, 0x2

    cmp-long v4, p1, v2

    if-ltz v4, :cond_6

    :cond_5
    move v1, v0

    .line 645
    :cond_6
    iget-object p1, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object p1, p1, v1

    return-object p1
.end method

.method private findNormalRule(J)Lcom/ibm/icu/text/NFRule;
    .locals 7

    .line 502
    iget-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-eqz v0, :cond_0

    long-to-double p1, p1

    .line 503
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/NFRuleSet;->findFractionRuleSetRule(D)Lcom/ibm/icu/text/NFRule;

    move-result-object p1

    return-object p1

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_2

    .line 509
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    neg-long p1, p1

    :cond_2
    const/4 v0, 0x0

    .line 529
    iget-object v1, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v1, v1

    const/4 v2, 0x2

    if-lez v1, :cond_9

    :goto_0
    if-ge v0, v1, :cond_5

    add-int v3, v0, v1

    .line 532
    div-int/2addr v3, v2

    .line 533
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-nez v6, :cond_3

    .line 534
    iget-object p1, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object p1, p1, v3

    return-object p1

    .line 536
    :cond_3
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-lez v6, :cond_4

    move v1, v3

    goto :goto_0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    move v0, v3

    goto :goto_0

    :cond_5
    const-string v0, "The rule set "

    if-eqz v1, :cond_8

    .line 546
    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    add-int/lit8 v4, v1, -0x1

    aget-object v3, v3, v4

    long-to-double p1, p1

    .line 553
    invoke-virtual {v3, p1, p2}, Lcom/ibm/icu/text/NFRule;->shouldRollBack(D)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    if-eq v1, p1, :cond_6

    .line 558
    iget-object p1, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    sub-int/2addr v1, v2

    aget-object v3, p1, v1

    goto :goto_1

    .line 555
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " cannot roll back from the rule \'"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_1
    return-object v3

    .line 544
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " cannot format the value "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 563
    :cond_9
    iget-object p1, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object p1, p1, v2

    return-object p1
.end method

.method private findRule(D)Lcom/ibm/icu/text/NFRule;
    .locals 3

    .line 442
    iget-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-eqz v0, :cond_0

    .line 443
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/NFRuleSet;->findFractionRuleSetRule(D)Lcom/ibm/icu/text/NFRule;

    move-result-object p1

    return-object p1

    :cond_0
    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_2

    .line 450
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    neg-double p1, p1

    .line 458
    :cond_2
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    cmpl-double v2, p1, v0

    if-eqz v2, :cond_4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_3

    .line 461
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    if-eqz v2, :cond_3

    .line 462
    aget-object p1, v0, v1

    return-object p1

    .line 466
    :cond_3
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    if-eqz v2, :cond_4

    .line 467
    aget-object p1, v0, v1

    return-object p1

    .line 472
    :cond_4
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v1, 0x2

    aget-object v2, v0, v1

    if-eqz v2, :cond_5

    .line 473
    aget-object p1, v0, v1

    return-object p1

    .line 478
    :cond_5
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/NFRuleSet;->findNormalRule(J)Lcom/ibm/icu/text/NFRule;

    move-result-object p1

    return-object p1
.end method

.method private static lcm(JJ)J
    .locals 17

    const/4 v0, 0x0

    move-wide/from16 v1, p0

    move-wide/from16 v3, p2

    :goto_0
    const-wide/16 v5, 0x1

    and-long v7, v1, v5

    const/4 v9, 0x1

    const-wide/16 v10, 0x0

    cmp-long v12, v7, v10

    if-nez v12, :cond_0

    and-long v12, v3, v5

    cmp-long v14, v12, v10

    if-nez v14, :cond_0

    add-int/lit8 v0, v0, 0x1

    shr-long/2addr v1, v9

    shr-long/2addr v3, v9

    goto :goto_0

    :cond_0
    cmp-long v12, v7, v5

    if-nez v12, :cond_1

    neg-long v7, v3

    move-wide v15, v1

    move-wide v1, v7

    move-wide v7, v3

    move-wide v3, v15

    goto :goto_1

    :cond_1
    move-wide v7, v3

    move-wide v3, v1

    :goto_1
    cmp-long v12, v1, v10

    if-eqz v12, :cond_4

    :goto_2
    and-long v12, v1, v5

    cmp-long v14, v12, v10

    if-nez v14, :cond_2

    shr-long/2addr v1, v9

    goto :goto_2

    :cond_2
    cmp-long v12, v1, v10

    if-lez v12, :cond_3

    move-wide v3, v1

    goto :goto_3

    :cond_3
    neg-long v1, v1

    move-wide v7, v1

    :goto_3
    sub-long v1, v3, v7

    goto :goto_1

    :cond_4
    shl-long v0, v3, v0

    .line 685
    div-long v0, p0, v0

    mul-long v0, v0, p2

    return-wide v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5

    .line 286
    instance-of v0, p1, Lcom/ibm/icu/text/NFRuleSet;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 290
    :cond_0
    check-cast p1, Lcom/ibm/icu/text/NFRuleSet;

    .line 292
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    iget-object v2, p1, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    invoke-static {v0, v2}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v0, v0, v1

    iget-object v2, p1, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v2, v1

    invoke-static {v0, v2}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iget-object v3, p1, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v3, v3, v2

    invoke-static {v0, v3}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v3, 0x2

    aget-object v0, v0, v3

    iget-object v4, p1, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v3, v4, v3

    invoke-static {v0, v3}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v0, v0

    iget-object v3, p1, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v3, v3

    if-ne v0, v3, :cond_4

    iget-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    iget-boolean v3, p1, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-eq v0, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 304
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v4, v3

    if-ge v0, v4, :cond_3

    .line 305
    aget-object v3, v3, v0

    iget-object v4, p1, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Lcom/ibm/icu/text/NFRule;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    :goto_1
    return v1
.end method

.method public format(DLjava/lang/StringBuffer;I)V
    .locals 3

    .line 425
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/NFRuleSet;->findRule(D)Lcom/ibm/icu/text/NFRule;

    move-result-object v0

    .line 427
    iget v1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    const/16 v2, 0x32

    if-ge v1, v2, :cond_0

    .line 431
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFRule;->doFormat(DLjava/lang/StringBuffer;I)V

    .line 432
    iget p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 428
    iput p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    .line 429
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Recursion limit exceeded when applying ruleSet "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public format(JLjava/lang/StringBuffer;I)V
    .locals 3

    .line 406
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/NFRuleSet;->findNormalRule(J)Lcom/ibm/icu/text/NFRule;

    move-result-object v0

    .line 408
    iget v1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    const/16 v2, 0x32

    if-ge v1, v2, :cond_0

    .line 412
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFRule;->doFormat(JLjava/lang/StringBuffer;I)V

    .line 413
    iget p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 409
    iput p1, p0, Lcom/ibm/icu/text/NFRuleSet;->recursionCount:I

    .line 410
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Recursion limit exceeded when applying ruleSet "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isFractionSet()Z
    .locals 1

    .line 359
    iget-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    return v0
.end method

.method public isParseable()Z
    .locals 2

    .line 388
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    const-string v1, "-prefixpart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    const-string v1, "-postfixpart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    const-string v1, "-postfx"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPublic()Z
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    const-string v1, "%%"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public makeIntoFractionRuleSet()V
    .locals 1

    const/4 v0, 0x1

    .line 272
    iput-boolean v0, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    return-void
.end method

.method public parse(Ljava/lang/String;Ljava/text/ParsePosition;D)Ljava/lang/Number;
    .locals 12

    move-object v0, p0

    move-object v7, p2

    .line 718
    new-instance v8, Ljava/text/ParsePosition;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Ljava/text/ParsePosition;-><init>(I)V

    .line 719
    new-instance v10, Ljava/lang/Long;

    const-wide/16 v1, 0x0

    invoke-direct {v10, v1, v2}, Ljava/lang/Long;-><init>(J)V

    .line 723
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-object v10

    .line 728
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    if-eqz v1, :cond_2

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    move-wide v5, p3

    .line 729
    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/text/NFRule;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;ZD)Ljava/lang/Number;

    move-result-object v1

    .line 730
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-le v2, v3, :cond_1

    .line 732
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    move-object v10, v1

    .line 738
    :cond_1
    invoke-virtual {p2, v9}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_2
    const/4 v11, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v11, v1, :cond_5

    .line 743
    iget-object v1, v0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v1, v11

    if-eqz v2, :cond_4

    .line 744
    aget-object v1, v1, v11

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    move-wide v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/text/NFRule;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;ZD)Ljava/lang/Number;

    move-result-object v1

    .line 745
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-le v2, v3, :cond_3

    .line 747
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    move-object v10, v1

    .line 753
    :cond_3
    invoke-virtual {p2, v9}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 766
    :cond_5
    iget-object v1, v0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    move-object v11, v10

    move v10, v1

    :goto_1
    if-ltz v10, :cond_8

    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 767
    iget-boolean v1, v0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v1

    long-to-double v1, v1

    cmpl-double v3, v1, p3

    if-ltz v3, :cond_6

    goto :goto_2

    .line 771
    :cond_6
    iget-object v1, v0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v1, v1, v10

    iget-boolean v4, v0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    move-object v2, p1

    move-object v3, p2

    move-wide v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/text/NFRule;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;ZD)Ljava/lang/Number;

    move-result-object v1

    .line 772
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-le v2, v3, :cond_7

    .line 774
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v8, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    move-object v11, v1

    .line 780
    :cond_7
    invoke-virtual {p2, v9}, Ljava/text/ParsePosition;->setIndex(I)V

    :goto_2
    add-int/lit8 v10, v10, -0x1

    goto :goto_1

    .line 786
    :cond_8
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    return-object v11
.end method

.method public parseRules(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedNumberFormat;)V
    .locals 10

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x3b

    .line 140
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    if-eq v2, v5, :cond_0

    .line 143
    invoke-virtual {p1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v2, 0x1

    goto :goto_1

    .line 146
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 147
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    move v4, v2

    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 151
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    goto :goto_0

    .line 157
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 162
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_5

    .line 166
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4, p0, v1, p2}, Lcom/ibm/icu/text/NFRule;->makeRules(Ljava/lang/String;Lcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/NFRule;Lcom/ibm/icu/text/RuleBasedNumberFormat;)Ljava/lang/Object;

    move-result-object v4

    .line 169
    instance-of v6, v4, Lcom/ibm/icu/text/NFRule;

    if-eqz v6, :cond_3

    .line 170
    check-cast v4, Lcom/ibm/icu/text/NFRule;

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, v4

    goto :goto_4

    .line 173
    :cond_3
    instance-of v6, v4, [Lcom/ibm/icu/text/NFRule;

    if-eqz v6, :cond_4

    .line 174
    check-cast v4, [Lcom/ibm/icu/text/NFRule;

    check-cast v4, [Lcom/ibm/icu/text/NFRule;

    const/4 v6, 0x0

    .line 176
    :goto_3
    array-length v7, v4

    if-ge v6, v7, :cond_4

    .line 177
    aget-object v1, v4, v6

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    aget-object v1, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    const-wide/16 v0, 0x0

    const/4 p2, 0x0

    .line 195
    :goto_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_d

    .line 196
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/NFRule;

    .line 198
    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v6

    long-to-int v4, v6

    const/4 v6, -0x4

    if-eq v4, v6, :cond_c

    const/4 v6, -0x3

    if-eq v4, v6, :cond_b

    const/4 v6, -0x2

    if-eq v4, v6, :cond_a

    if-eq v4, v5, :cond_9

    const-wide/16 v6, 0x1

    if-eqz v4, :cond_7

    .line 244
    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v8

    cmp-long v4, v8, v0

    if-ltz v4, :cond_6

    .line 248
    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v0

    .line 249
    iget-boolean v2, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-nez v2, :cond_8

    goto :goto_6

    .line 245
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Rules are not in order, base: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->getBaseValue()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " < "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 205
    :cond_7
    invoke-virtual {v2, v0, v1}, Lcom/ibm/icu/text/NFRule;->setBaseValue(J)V

    .line 206
    iget-boolean v2, p0, Lcom/ibm/icu/text/NFRuleSet;->isFractionRuleSet:Z

    if-nez v2, :cond_8

    :goto_6
    add-long/2addr v0, v6

    :cond_8
    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 215
    :cond_9
    iput-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    .line 216
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 222
    :cond_a
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aput-object v2, v4, v3

    .line 223
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 229
    :cond_b
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v6, 0x1

    aput-object v2, v4, v6

    .line 230
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 236
    :cond_c
    iget-object v4, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v6, 0x2

    aput-object v2, v4, v6

    .line 237
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 259
    :cond_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Lcom/ibm/icu/text/NFRule;

    iput-object p2, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    .line 260
    invoke-interface {p1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 329
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    array-length v3, v3

    const-string v4, "\n"

    const-string v5, "    "

    if-ge v2, v3, :cond_0

    .line 330
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ibm/icu/text/NFRuleSet;->rules:[Lcom/ibm/icu/text/NFRule;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Lcom/ibm/icu/text/NFRule;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 334
    :cond_0
    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    if-eqz v2, :cond_1

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->negativeNumberRule:Lcom/ibm/icu/text/NFRule;

    invoke-virtual {v3}, Lcom/ibm/icu/text/NFRule;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    :cond_1
    iget-object v2, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2

    .line 338
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v1, v3, v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/NFRule;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    if-eqz v1, :cond_3

    .line 341
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v3, v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    if-eqz v1, :cond_4

    .line 344
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ibm/icu/text/NFRuleSet;->fractionRules:[Lcom/ibm/icu/text/NFRule;

    aget-object v2, v3, v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/NFRule;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
