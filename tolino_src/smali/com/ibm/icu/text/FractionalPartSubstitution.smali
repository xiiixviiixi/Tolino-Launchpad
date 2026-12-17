.class Lcom/ibm/icu/text/FractionalPartSubstitution;
.super Lcom/ibm/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# instance fields
.field private byDigits:Z

.field private useSpaces:Z


# direct methods
.method constructor <init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V
    .locals 2

    .line 1179
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFSubstitution;-><init>(ILcom/ibm/icu/text/NFRuleSet;Lcom/ibm/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1152
    iput-boolean p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->byDigits:Z

    const/4 p3, 0x1

    .line 1158
    iput-boolean p3, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->useSpaces:Z

    const-string v0, ">>"

    .line 1183
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ">>>"

    if-nez v0, :cond_1

    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 1189
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    invoke-virtual {p1}, Lcom/ibm/icu/text/NFRuleSet;->makeIntoFractionRuleSet()V

    goto :goto_1

    .line 1184
    :cond_1
    :goto_0
    iput-boolean p3, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->byDigits:Z

    .line 1185
    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1186
    iput-boolean p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->useSpaces:Z

    :cond_2
    :goto_1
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

    add-double/2addr p1, p3

    return-wide p1
.end method

.method public doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZ)Ljava/lang/Number;
    .locals 8

    .line 1312
    iget-boolean p5, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->byDigits:Z

    if-nez p5, :cond_0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v7, p7

    .line 1313
    invoke-super/range {v0 .. v7}, Lcom/ibm/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZ)Ljava/lang/Number;

    move-result-object p1

    return-object p1

    .line 1321
    :cond_0
    new-instance p5, Ljava/text/ParsePosition;

    const/4 p6, 0x1

    invoke-direct {p5, p6}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1346
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    .line 1347
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {p5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    .line 1348
    invoke-virtual {p5, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1349
    iget-object v2, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-virtual {v2, p1, p5, v3, v4}, Lcom/ibm/icu/text/NFRuleSet;->parse(Ljava/lang/String;Ljava/text/ParsePosition;D)Ljava/lang/Number;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eqz p7, :cond_2

    .line 1350
    invoke-virtual {p5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-nez v3, :cond_2

    .line 1351
    iget-object v3, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->rbnf:Lcom/ibm/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v3}, Lcom/ibm/icu/text/RuleBasedNumberFormat;->getDecimalFormat()Lcom/ibm/icu/text/DecimalFormat;

    move-result-object v3

    invoke-virtual {v3, p1, p5}, Lcom/ibm/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 1353
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 1357
    :cond_2
    invoke-virtual {p5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x30

    .line 1358
    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/DigitList;->append(I)V

    .line 1360
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {p5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p2, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1361
    invoke-virtual {p5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1362
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_1

    .line 1363
    invoke-virtual {p1, p6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1364
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int/2addr v2, p6

    invoke-virtual {p2, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_0

    .line 1368
    :cond_3
    iget p1, v0, Lcom/ibm/icu/text/DigitList;->count:I

    if-nez p1, :cond_4

    const-wide/16 p1, 0x0

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lcom/ibm/icu/text/DigitList;->getDouble()D

    move-result-wide p1

    .line 1370
    :goto_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/FractionalPartSubstitution;->composeRuleValue(DD)D

    move-result-wide p1

    .line 1371
    new-instance p3, Ljava/lang/Double;

    invoke-direct {p3, p1, p2}, Ljava/lang/Double;-><init>(D)V

    return-object p3
.end method

.method public doSubstitution(DLjava/lang/StringBuffer;I)V
    .locals 7

    .line 1210
    iget-boolean v0, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->byDigits:Z

    if-nez v0, :cond_0

    .line 1211
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/NFSubstitution;->doSubstitution(DLjava/lang/StringBuffer;I)V

    goto :goto_4

    .line 1225
    :cond_0
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    const/16 v1, 0x14

    const/4 v2, 0x1

    .line 1226
    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/ibm/icu/text/DigitList;->set(DIZ)V

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 1249
    :goto_0
    iget v1, v0, Lcom/ibm/icu/text/DigitList;->count:I

    iget v3, v0, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, 0x20

    if-le v1, v3, :cond_2

    if-eqz p2, :cond_1

    .line 1250
    iget-boolean v1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->useSpaces:Z

    if-eqz v1, :cond_1

    .line 1251
    iget v1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->pos:I

    add-int/2addr v1, p4

    invoke-virtual {p3, v1, v4}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_1
    const/4 p2, 0x1

    .line 1255
    :goto_1
    iget-object v1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    iget-object v3, v0, Lcom/ibm/icu/text/DigitList;->digits:[B

    iget v4, v0, Lcom/ibm/icu/text/DigitList;->count:I

    sub-int/2addr v4, v2

    iput v4, v0, Lcom/ibm/icu/text/DigitList;->count:I

    aget-byte v3, v3, v4

    add-int/lit8 v3, v3, -0x30

    int-to-long v3, v3

    iget v5, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->pos:I

    add-int/2addr v5, p4

    invoke-virtual {v1, v3, v4, p3, v5}, Lcom/ibm/icu/text/NFRuleSet;->format(JLjava/lang/StringBuffer;I)V

    goto :goto_0

    .line 1257
    :cond_2
    :goto_2
    iget p1, v0, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-gez p1, :cond_4

    if-eqz p2, :cond_3

    .line 1258
    iget-boolean p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->useSpaces:Z

    if-eqz p1, :cond_3

    .line 1259
    iget p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->pos:I

    add-int/2addr p1, p4

    invoke-virtual {p3, p1, v4}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    goto :goto_3

    :cond_3
    const/4 p2, 0x1

    .line 1263
    :goto_3
    iget-object p1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->ruleSet:Lcom/ibm/icu/text/NFRuleSet;

    const-wide/16 v5, 0x0

    iget v1, p0, Lcom/ibm/icu/text/FractionalPartSubstitution;->pos:I

    add-int/2addr v1, p4

    invoke-virtual {p1, v5, v6, p3, v1}, Lcom/ibm/icu/text/NFRuleSet;->format(JLjava/lang/StringBuffer;I)V

    .line 1264
    iget p1, v0, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    add-int/2addr p1, v2

    iput p1, v0, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    goto :goto_2

    :cond_4
    :goto_4
    return-void
.end method

.method tokenChar()C
    .locals 1

    const/16 v0, 0x3e

    return v0
.end method

.method public transformNumber(D)D
    .locals 2

    .line 1285
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    sub-double/2addr p1, v0

    return-wide p1
.end method

.method public transformNumber(J)J
    .locals 0

    const-wide/16 p1, 0x0

    return-wide p1
.end method
