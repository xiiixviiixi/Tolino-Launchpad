.class Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CombinClassTable"
.end annotation


# instance fields
.field cPoints:[C

.field curClass:I

.field index:[I

.field pos:I

.field size:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 910
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 897
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->index:[I

    const/4 v0, 0x0

    .line 911
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    const/4 v0, 0x0

    .line 912
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->size:I

    .line 913
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->pos:I

    const/4 v0, 0x1

    .line 914
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->curClass:I

    return-void
.end method


# virtual methods
.method GetFirstCM(I)C
    .locals 5

    .line 949
    iput p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->curClass:I

    .line 950
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->index:[I

    aget v2, v1, p1

    const/4 v3, 0x1

    sub-int/2addr p1, v3

    aget v4, v1, p1

    if-ne v2, v4, :cond_0

    goto :goto_0

    .line 954
    :cond_0
    iput v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->pos:I

    .line 955
    aget p1, v1, p1

    aget-char p1, v0, p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method GetNextCM()C
    .locals 6

    .line 963
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->index:[I

    iget v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->curClass:I

    aget v3, v1, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, v1, v4

    iget v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->pos:I

    add-int/2addr v4, v5

    if-ne v3, v4, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, -0x1

    .line 967
    aget v1, v1, v2

    add-int/lit8 v2, v5, 0x1

    iput v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->pos:I

    add-int/2addr v1, v5

    aget-char v0, v0, v1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method generate([CI[I)V
    .locals 6

    .line 930
    new-array p2, p2, [C

    iput-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x100

    if-ge v0, v2, :cond_1

    const/4 v2, 0x0

    .line 932
    :goto_1
    aget v3, p3, v0

    if-ge v2, v3, :cond_0

    .line 933
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    add-int/lit8 v4, v1, 0x1

    shl-int/lit8 v5, v0, 0x8

    add-int/2addr v5, v2

    aget-char v5, p1, v5

    aput-char v5, v3, v1

    add-int/lit8 v2, v2, 0x1

    move v1, v4

    goto :goto_1

    .line 935
    :cond_0
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->index:[I

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 937
    :cond_1
    iput v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->size:I

    return-void
.end method
