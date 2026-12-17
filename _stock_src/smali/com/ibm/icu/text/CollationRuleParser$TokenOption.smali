.class Lcom/ibm/icu/text/CollationRuleParser$TokenOption;
.super Ljava/lang/Object;
.source "CollationRuleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationRuleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TokenOption"
.end annotation


# instance fields
.field private m_attribute_:I

.field private m_name_:Ljava/lang/String;

.field private m_subOptionAttributeValues_:[I

.field private m_subOptions_:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I[Ljava/lang/String;[I)V
    .locals 0

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_name_:Ljava/lang/String;

    .line 398
    iput p2, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_attribute_:I

    .line 399
    iput-object p3, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_subOptions_:[Ljava/lang/String;

    .line 400
    iput-object p4, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_subOptionAttributeValues_:[I

    return-void
.end method

.method static synthetic access$000(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)Ljava/lang/String;
    .locals 0

    .line 390
    iget-object p0, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_name_:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;
    .locals 0

    .line 390
    iget-object p0, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_subOptions_:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)I
    .locals 0

    .line 390
    iget p0, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_attribute_:I

    return p0
.end method

.method static synthetic access$300(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[I
    .locals 0

    .line 390
    iget-object p0, p0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->m_subOptionAttributeValues_:[I

    return-object p0
.end method
