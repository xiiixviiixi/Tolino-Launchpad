.class Lcom/ibm/icu/text/NullSubstitution;
.super Lcom/ibm/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# direct methods
.method constructor <init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V
    .locals 0

    .line 1754
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFSubstitution;-><init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public calcUpperBound(D)D
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public composeRuleValue(DD)D
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZ)Ljava/lang/Number;
    .locals 0

    double-to-long p1, p3

    long-to-double p5, p1

    cmpl-double p7, p3, p5

    if-nez p7, :cond_0

    .line 1820
    new-instance p3, Ljava/lang/Long;

    invoke-direct {p3, p1, p2}, Ljava/lang/Long;-><init>(J)V

    return-object p3

    .line 1822
    :cond_0
    new-instance p1, Ljava/lang/Double;

    invoke-direct {p1, p3, p4}, Ljava/lang/Double;-><init>(D)V

    return-object p1
.end method

.method public doSubstitution(DLjava/lang/StringBuffer;I)V
    .locals 0

    return-void
.end method

.method public doSubstitution(JLjava/lang/StringBuffer;I)V
    .locals 0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1765
    invoke-super {p0, p1}, Lcom/ibm/icu/text/NFSubstitution;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isNullSubstitution()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method tokenChar()C
    .locals 1

    const/16 v0, 0x20

    return v0
.end method

.method public transformNumber(D)D
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public transformNumber(J)J
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method
