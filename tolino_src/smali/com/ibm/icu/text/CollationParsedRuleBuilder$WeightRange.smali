.class Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WeightRange"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;",
        ">;"
    }
.end annotation


# instance fields
.field m_count2_:I

.field m_count_:I

.field m_end_:I

.field m_length2_:I

.field m_length_:I

.field m_start_:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 756
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 757
    invoke-virtual {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->clear()V

    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)V
    .locals 1

    .line 767
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 768
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 769
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 770
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 771
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 772
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    .line 773
    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    iput p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 737
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 738
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 739
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 740
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 741
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    .line 742
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    return-void
.end method

.method public compareTo(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I
    .locals 1

    .line 730
    iget v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    invoke-static {v0, p1}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 720
    check-cast p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->compareTo(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I

    move-result p1

    return p1
.end method
