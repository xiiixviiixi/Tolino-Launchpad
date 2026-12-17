.class Lcom/ibm/icu/text/PluralRules$RangeConstraint;
.super Ljava/lang/Object;
.source "PluralRules.java"

# interfaces
.implements Lcom/ibm/icu/text/PluralRules$Constraint;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/PluralRules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RangeConstraint"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private inRange:Z

.field private integersOnly:Z

.field private lowerBound:J

.field private mod:I

.field private range_list:[J

.field private upperBound:J


# direct methods
.method constructor <init>(IZZJJ[J)V
    .locals 0

    .line 522
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 523
    iput p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->mod:I

    .line 524
    iput-boolean p2, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->inRange:Z

    .line 525
    iput-boolean p3, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->integersOnly:Z

    .line 526
    iput-wide p4, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->lowerBound:J

    .line 527
    iput-wide p6, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->upperBound:J

    .line 528
    iput-object p8, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->range_list:[J

    return-void
.end method


# virtual methods
.method public isFulfilled(D)Z
    .locals 7

    .line 532
    iget-boolean v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->integersOnly:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    double-to-long v2, p1

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v2, p1, v2

    const-wide/16 v4, 0x0

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_0

    .line 533
    iget-boolean p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->inRange:Z

    xor-int/2addr p1, v1

    return p1

    .line 535
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->mod:I

    if-eqz v0, :cond_1

    int-to-double v2, v0

    .line 536
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr p1, v2

    .line 538
    :cond_1
    iget-wide v2, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->lowerBound:J

    long-to-double v2, v2

    const/4 v0, 0x0

    cmpl-double v4, p1, v2

    if-ltz v4, :cond_2

    iget-wide v2, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->upperBound:J

    long-to-double v2, v2

    cmpg-double v4, p1, v2

    if-gtz v4, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_4

    .line 539
    iget-object v3, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->range_list:[J

    if-eqz v3, :cond_4

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-nez v2, :cond_4

    .line 541
    iget-object v4, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->range_list:[J

    array-length v5, v4

    if-ge v3, v5, :cond_4

    .line 542
    aget-wide v5, v4, v3

    long-to-double v5, v5

    cmpl-double v2, p1, v5

    if-ltz v2, :cond_3

    add-int/lit8 v2, v3, 0x1

    aget-wide v5, v4, v2

    long-to-double v4, v5

    cmpg-double v2, p1, v4

    if-gtz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    add-int/lit8 v3, v3, 0x2

    goto :goto_1

    .line 545
    :cond_4
    iget-boolean p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->inRange:Z

    if-ne p1, v2, :cond_5

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    return v1
.end method

.method public isLimited()Z
    .locals 1

    .line 549
    iget-boolean v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->integersOnly:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->inRange:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->mod:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 579
    new-instance v0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;-><init>(Lcom/ibm/icu/text/PluralRules$RangeConstraint;)V

    .line 580
    iget v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->mod:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 581
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mod"

    invoke-virtual {v0, v2, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    .line 583
    :cond_0
    iget-boolean v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->inRange:Z

    if-eqz v1, :cond_1

    const-string v1, "in"

    .line 584
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    goto :goto_0

    :cond_1
    const-string v1, "except"

    .line 586
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    .line 588
    :goto_0
    iget-boolean v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->integersOnly:Z

    if-eqz v1, :cond_2

    const-string v1, "ints"

    .line 589
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    .line 591
    :cond_2
    iget-wide v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->lowerBound:J

    iget-wide v3, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->upperBound:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_3

    .line 592
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    goto :goto_1

    .line 594
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->lowerBound:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->upperBound:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    .line 596
    :goto_1
    iget-object v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->range_list:[J

    if-eqz v1, :cond_4

    .line 597
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    .line 599
    :cond_4
    invoke-virtual {v0}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateRepeatLimit(I)I
    .locals 2

    .line 553
    iget v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->mod:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint;->upperBound:J

    long-to-int v0, v0

    .line 554
    :cond_0
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method
