.class Lcom/ibm/icu/text/MultiplierSubstitution;
.super Lcom/ibm/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# instance fields
.field divisor:D


# direct methods
.method constructor <init>(IDLcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V
    .locals 1

    .line 668
    invoke-direct {p0, p1, p4, p5, p6}, Lcom/ibm/icu/text/NFSubstitution;-><init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    .line 673
    iput-wide p2, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    const-wide/16 p4, 0x0

    cmpl-double v0, p2, p4

    if-eqz v0, :cond_0

    return-void

    .line 676
    :cond_0
    new-instance p4, Ljava/lang/IllegalStateException;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Substitution with bad divisor ("

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p2, ") "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x0

    invoke-virtual {p6, p2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " | "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p4
.end method


# virtual methods
.method public calcUpperBound(D)D
    .locals 0

    .line 766
    iget-wide p1, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    return-wide p1
.end method

.method public composeRuleValue(DD)D
    .locals 0

    .line 757
    iget-wide p3, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    mul-double p1, p1, p3

    return-wide p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    .line 704
    invoke-super {p0, p1}, Lcom/ibm/icu/text/NFSubstitution;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 705
    check-cast p1, Lcom/ibm/icu/text/MultiplierSubstitution;

    .line 707
    iget-wide v2, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    iget-wide v4, p1, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public setDivisor(II)V
    .locals 3

    int-to-double v0, p1

    int-to-double p1, p2

    .line 687
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-eqz v2, :cond_0

    return-void

    .line 690
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Substitution with divisor 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method tokenChar()C
    .locals 1

    const/16 v0, 0x3c

    return v0
.end method

.method public transformNumber(D)D
    .locals 2

    .line 736
    iget-object v0, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    if-nez v0, :cond_0

    .line 737
    iget-wide v0, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    div-double/2addr p1, v0

    return-wide p1

    .line 739
    :cond_0
    iget-wide v0, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public transformNumber(J)J
    .locals 2

    long-to-double p1, p1

    .line 723
    iget-wide v0, p0, Lcom/ibm/icu/text/MultiplierSubstitution;->divisor:D

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-long p1, p1

    return-wide p1
.end method
