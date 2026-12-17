.class Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;
.super Ljava/lang/Object;
.source "CollationRuleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationRuleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IndirectBoundaries"
.end annotation


# instance fields
.field m_limitCE_:I

.field m_limitContCE_:I

.field m_startCE_:I

.field m_startContCE_:I


# direct methods
.method constructor <init>([I[I)V
    .locals 2

    .line 364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 367
    aget v1, p1, v0

    iput v1, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startCE_:I

    const/4 v1, 0x1

    .line 368
    aget p1, p1, v1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    if-eqz p2, :cond_0

    .line 370
    aget p1, p2, v0

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitCE_:I

    .line 371
    aget p1, p2, v1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitContCE_:I

    goto :goto_0

    .line 374
    :cond_0
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitCE_:I

    .line 375
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitContCE_:I

    :goto_0
    return-void
.end method
