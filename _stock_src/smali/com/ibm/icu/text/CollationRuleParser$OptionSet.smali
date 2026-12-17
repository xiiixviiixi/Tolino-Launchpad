.class Lcom/ibm/icu/text/CollationRuleParser$OptionSet;
.super Ljava/lang/Object;
.source "CollationRuleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationRuleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OptionSet"
.end annotation


# instance fields
.field m_caseFirst_:I

.field m_decomposition_:I

.field m_isAlternateHandlingShifted_:Z

.field m_isCaseLevel_:Z

.field m_isFrenchCollation_:Z

.field m_isHiragana4_:Z

.field m_scriptOrder_:[I

.field m_strength_:I

.field m_variableTopValue_:I


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 3

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_variableTopValue_:I

    .line 88
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrenchCollation()Z

    move-result v0

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isFrenchCollation_:Z

    .line 89
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isAlternateHandlingShifted()Z

    move-result v0

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isAlternateHandlingShifted_:Z

    .line 91
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_caseFirst_:I

    .line 92
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isCaseLevel()Z

    move-result v0

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isCaseLevel_:Z

    .line 93
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_decomposition_:I

    .line 94
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_strength_:I

    .line 95
    iget-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isHiragana4_:Z

    .line 97
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    const/4 v0, 0x0

    .line 99
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 100
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    aget v2, v2, v0

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
