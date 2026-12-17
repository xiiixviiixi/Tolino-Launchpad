.class Lcom/ibm/icu/text/ModulusSubstitution;
.super Lcom/ibm/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# instance fields
.field divisor:D

.field ruleToUse:Lcom/ibm/icu/text/NFRule;


# direct methods
.method constructor <init>(IDLcom/ibm/icu/text/NFRule;Lcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V
    .locals 1

    .line 830
    invoke-direct {p0, p1, p5, p6, p7}, Lcom/ibm/icu/text/NFSubstitution;-><init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    .line 835
    iput-wide p2, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    const-wide/16 p5, 0x0

    cmpl-double v0, p2, p5

    if-eqz v0, :cond_1

    const-string p1, ">>>"

    .line 847
    invoke-virtual {p7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 848
    iput-object p4, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 850
    iput-object p1, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    :goto_0
    return-void

    .line 838
    :cond_1
    new-instance p4, Ljava/lang/IllegalStateException;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "Substitution with bad divisor ("

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p2, ") "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x0

    invoke-virtual {p7, p2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " | "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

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

    .line 1023
    iget-wide p1, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    return-wide p1
.end method

.method public composeRuleValue(DD)D
    .locals 2

    .line 1014
    iget-wide v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    rem-double v0, p3, v0

    sub-double/2addr p3, v0

    add-double/2addr p3, p1

    return-wide p3
.end method

.method public doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZ)Ljava/lang/Number;
    .locals 6

    .line 976
    iget-object v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    if-nez v0, :cond_0

    .line 977
    invoke-super/range {p0 .. p7}, Lcom/ibm/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZ)Ljava/lang/Number;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p5

    .line 983
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/NFRule;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;ZD)Ljava/lang/Number;

    move-result-object p1

    .line 985
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result p2

    if-eqz p2, :cond_2

    .line 986
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    .line 988
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/ModulusSubstitution;->composeRuleValue(DD)D

    move-result-wide p1

    double-to-long p3, p1

    long-to-double p5, p3

    cmpl-double p7, p1, p5

    if-nez p7, :cond_1

    .line 990
    new-instance p1, Ljava/lang/Long;

    invoke-direct {p1, p3, p4}, Ljava/lang/Long;-><init>(J)V

    return-object p1

    .line 992
    :cond_1
    new-instance p3, Ljava/lang/Double;

    invoke-direct {p3, p1, p2}, Ljava/lang/Double;-><init>(D)V

    return-object p3

    :cond_2
    return-object p1
.end method

.method public doSubstitution(DLjava/lang/StringBuffer;I)V
    .locals 2

    .line 927
    iget-object v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    if-nez v0, :cond_0

    .line 928
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFSubstitution;->doSubstitution(DLjava/lang/StringBuffer;I)V

    goto :goto_0

    .line 933
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/ModulusSubstitution;->transformNumber(D)D

    move-result-wide p1

    .line 935
    iget-object v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    iget v1, p0, Lcom/ibm/icu/text/ModulusSubstitution;->pos:I

    add-int/2addr p4, v1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFRule;->doFormat(DLjava/lang/StringBuffer;I)V

    :goto_0
    return-void
.end method

.method public doSubstitution(JLjava/lang/StringBuffer;I)V
    .locals 2

    .line 904
    iget-object v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    if-nez v0, :cond_0

    .line 905
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFSubstitution;->doSubstitution(JLjava/lang/StringBuffer;I)V

    goto :goto_0

    .line 910
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/ModulusSubstitution;->transformNumber(J)J

    move-result-wide p1

    .line 911
    iget-object v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->ruleToUse:Lcom/ibm/icu/text/NFRule;

    iget v1, p0, Lcom/ibm/icu/text/ModulusSubstitution;->pos:I

    add-int/2addr p4, v1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFRule;->doFormat(JLjava/lang/StringBuffer;I)V

    :goto_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    .line 879
    invoke-super {p0, p1}, Lcom/ibm/icu/text/NFSubstitution;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 880
    check-cast p1, Lcom/ibm/icu/text/ModulusSubstitution;

    .line 882
    iget-wide v2, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    iget-wide v4, p1, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isModulusSubstitution()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setDivisor(II)V
    .locals 3

    int-to-double v0, p1

    int-to-double p1, p2

    .line 861
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-eqz v2, :cond_0

    return-void

    .line 864
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Substitution with bad divisor"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method tokenChar()C
    .locals 1

    const/16 v0, 0x3e

    return v0
.end method

.method public transformNumber(D)D
    .locals 2

    .line 956
    iget-wide v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    rem-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public transformNumber(J)J
    .locals 2

    long-to-double p1, p1

    .line 946
    iget-wide v0, p0, Lcom/ibm/icu/text/ModulusSubstitution;->divisor:D

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-long p1, p1

    return-wide p1
.end method
