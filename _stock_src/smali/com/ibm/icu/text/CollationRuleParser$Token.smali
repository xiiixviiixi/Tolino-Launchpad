.class Lcom/ibm/icu/text/CollationRuleParser$Token;
.super Ljava/lang/Object;
.source "CollationRuleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationRuleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Token"
.end annotation


# instance fields
.field m_CELength_:I

.field m_CE_:[I

.field m_expCELength_:I

.field m_expCE_:[I

.field m_expansion_:I

.field m_flags_:C

.field m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

.field m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

.field m_polarity_:I

.field m_prefix_:I

.field m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

.field m_rules_:Ljava/lang/StringBuilder;

.field m_source_:I

.field m_strength_:I

.field m_toInsert_:I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v1, v0, [I

    .line 191
    iput-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    new-array v0, v0, [I

    .line 192
    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCE_:[I

    const/4 v0, 0x1

    .line 194
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_polarity_:I

    const/4 v0, 0x0

    .line 195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 196
    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    const/4 v0, 0x0

    .line 197
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    .line 198
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 233
    :cond_0
    instance-of v1, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 234
    check-cast p1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 235
    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    const v3, 0xffffff

    and-int v4, v1, v3

    .line 236
    iget v5, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    and-int/2addr v3, v5

    const/high16 v6, -0x1000000

    and-int v7, v1, v6

    shr-int/lit8 v7, v7, 0x18

    and-int/2addr v6, v1

    shr-int/lit8 v6, v6, 0x18

    add-int v8, v4, v7

    sub-int/2addr v8, v0

    if-eqz v1, :cond_5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    if-eq v7, v6, :cond_2

    return v2

    :cond_2
    if-ne v1, v5, :cond_3

    return v0

    :cond_3
    :goto_0
    if-ge v4, v8, :cond_4

    .line 253
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    iget-object v5, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    if-ne v1, v5, :cond_4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 258
    :cond_4
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    iget-object p1, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    if-ne v1, p1, :cond_5

    return v0

    :cond_5
    :goto_1
    return v2
.end method

.method public hashCode()I
    .locals 5

    .line 210
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    const/high16 v1, -0x1000000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x18

    add-int/lit8 v2, v1, -0x20

    .line 211
    div-int/lit8 v2, v2, 0x20

    add-int/lit8 v2, v2, 0x1

    const v3, 0xffffff

    and-int/2addr v0, v3

    add-int/2addr v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    mul-int/lit8 v3, v3, 0x25

    .line 217
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v0, v2

    goto :goto_0

    :cond_0
    return v3
.end method
