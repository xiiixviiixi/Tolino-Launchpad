.class final Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;,
        Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;
    }
.end annotation


# static fields
.field private static final CE_BASIC_STRENGTH_LIMIT_:I = 0x3

.field private static final CE_CONTRACTION_TAG_:I = 0x2

.field private static final CE_EXPANSION_TAG_:I = 0x1

.field private static final CE_IMPLICIT_TAG_:I = 0xa

.field private static final CE_LONG_PRIMARY_TAG_:I = 0xc

.field private static final CE_NOT_FOUND_:I = -0x10000000

.field private static final CE_NOT_FOUND_TAG_:I = 0x0

.field private static final CE_SPEC_PROC_TAG_:I = 0xb

.field private static final CE_STRENGTH_LIMIT_:I = 0x10

.field private static final CE_SURROGATE_TAG_:I = 0x5

.field private static final CONTRACTION_TABLE_NEW_ELEMENT_:I = 0xffffff

.field static final INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

.field private static final INV_UCA_VERSION_MISMATCH_:Ljava/lang/String; = "UCA versions of UCA and inverse UCA should match"

.field private static final LOWER_CASE_:I = 0x0

.field private static final MIXED_CASE_:I = 0x40

.field private static final STRENGTH_MASK_:[I

.field private static final UCA_NOT_INSTANTIATED_:Ljava/lang/String; = "UCA is not instantiated!"

.field private static final UNSAFECP_TABLE_MASK_:I = 0x1fff

.field private static final UNSAFECP_TABLE_SIZE_:I = 0x420

.field private static final UPPER_CASE_:I = 0x80

.field private static buildCMTabFlag:Z


# instance fields
.field private final m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

.field private m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

.field private m_utilCEBuffer_:[I

.field private m_utilCanIter_:Lcom/ibm/icu/text/CanonicalIterator;

.field private m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

.field private m_utilCountBuffer_:[I

.field private m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

.field private m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

.field private m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

.field private m_utilIntBuffer_:[I

.field private m_utilLongBuffer_:[J

.field private m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

.field private m_utilStringBuffer_:Ljava/lang/StringBuilder;

.field private m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

.field private m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

.field private m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 407
    :try_start_0
    invoke-static {}, Lcom/ibm/icu/text/CollatorReader;->getInverseUCA()Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 420
    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    if-eqz v1, :cond_1

    .line 421
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    sget-object v2, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v2, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/VersionInfo;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 429
    sput-object v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 1214
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->STRENGTH_MASK_:[I

    const/4 v0, 0x0

    .line 1328
    sput-boolean v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->buildCMTabFlag:Z

    return-void

    .line 423
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "UCA versions of UCA and inverse UCA should match"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "UCA is not instantiated!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        -0x10000
        -0x100
        -0x1
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    .line 1308
    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;-><init>()V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;-><init>()V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;-><init>()V

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    new-array v1, v0, [I

    .line 1310
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    const/16 v1, 0x10

    new-array v1, v1, [I

    .line 1311
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    .line 1312
    new-instance v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 1313
    new-instance v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 1314
    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    const/4 v1, 0x6

    new-array v1, v1, [I

    .line 1315
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCountBuffer_:[I

    const/4 v1, 0x5

    new-array v2, v1, [J

    .line 1316
    iput-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLongBuffer_:[J

    new-array v2, v1, [Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    .line 1317
    new-instance v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v6, v2, v3

    new-instance v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v6, v2, v4

    new-instance v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v6, v2, v5

    new-instance v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v6, v2, v0

    new-instance v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    const/4 v7, 0x4

    aput-object v6, v2, v7

    iput-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    new-array v1, v1, [Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    .line 1320
    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v2, v1, v3

    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v2, v1, v4

    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v2, v1, v5

    new-instance v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v2, v1, v0

    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    aput-object v0, v1, v7

    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    .line 1323
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    .line 1324
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v0

    iget-object v0, v0, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    .line 1325
    new-instance v0, Lcom/ibm/icu/text/CanonicalIterator;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CanonicalIterator;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCanIter_:Lcom/ibm/icu/text/CanonicalIterator;

    .line 1326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    .line 50
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCDTrie()Lcom/ibm/icu/impl/Trie2_16;

    .line 51
    new-instance v0, Lcom/ibm/icu/text/CollationRuleParser;

    invoke-direct {v0, p1}, Lcom/ibm/icu/text/CollationRuleParser;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    .line 52
    invoke-virtual {v0}, Lcom/ibm/icu/text/CollationRuleParser;->assembleTokenList()I

    .line 53
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    return-void
.end method

.method private static final ContrEndCPSet([BC)V
    .locals 3

    const/16 v0, 0x2100

    if-lt p1, v0, :cond_0

    and-int/lit16 p1, p1, 0x1fff

    add-int/lit16 p1, p1, 0x100

    :cond_0
    shr-int/lit8 v0, p1, 0x3

    .line 2498
    aget-byte v1, p0, v0

    const/4 v2, 0x1

    and-int/lit8 p1, p1, 0x7

    shl-int p1, v2, p1

    or-int/2addr p1, v1

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void
.end method

.method static synthetic access$000()[I
    .locals 1

    .line 38
    sget-object v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->STRENGTH_MASK_:[I

    return-object v0
.end method

.method static synthetic access$100(III)I
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->mergeCE(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(I)I
    .locals 0

    .line 38
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(I)Z
    .locals 0

    .line 38
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isSpecial(I)Z

    move-result p0

    return p0
.end method

.method private static addAContractionElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;
    .locals 1

    .line 2536
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;-><init>()V

    .line 2537
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I
    .locals 8

    .line 1990
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    const/4 v1, 0x0

    .line 1991
    iput v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 1993
    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 1994
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v1

    iput v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    goto/16 :goto_2

    .line 2006
    :cond_0
    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    if-ne v2, v3, :cond_1

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v4

    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v4

    const v5, 0xffff3f

    and-int/2addr v2, v5

    if-nez v2, :cond_1

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v1

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v2, v2, 0xff

    const/4 v5, 0x5

    if-ne v2, v5, :cond_1

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v5, :cond_1

    const/high16 v2, -0x4000000

    .line 2021
    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v5, v5, v1

    shr-int/lit8 v5, v5, 0x8

    const v6, 0xffff00

    and-int/2addr v5, v6

    or-int/2addr v2, v5

    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v5, v5, v4

    shr-int/lit8 v5, v5, 0x18

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v2, v5

    iput v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    goto :goto_2

    :cond_1
    const/high16 v2, -0xf000000

    .line 2031
    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v5, v5, v1

    invoke-static {v0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    move-result v5

    shl-int/lit8 v5, v5, 0x4

    const v6, 0xfffff0

    and-int/2addr v5, v6

    or-int/2addr v2, v5

    const/4 v5, 0x1

    .line 2036
    :goto_0
    iget v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    if-ge v5, v6, :cond_2

    .line 2037
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v6, v6, v5

    invoke-static {v0, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 2039
    :cond_2
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    const/16 v6, 0xf

    if-gt v5, v6, :cond_3

    .line 2040
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    or-int/2addr v2, v5

    goto :goto_1

    .line 2042
    :cond_3
    invoke-static {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    .line 2044
    :goto_1
    iput v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2045
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    sub-int/2addr v5, v4

    aget v2, v2, v5

    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    int-to-byte v5, v5

    iget-object v6, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    invoke-static {v2, v5, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    .line 2047
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isJamo(C)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2048
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iput-boolean v4, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    .line 2049
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    sub-int/2addr v6, v4

    aget v5, v5, v6

    iget v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    int-to-byte v6, v6

    iget-object v7, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    invoke-static {v2, v5, v6, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxJamoExpansion(CIBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;)I

    .line 2059
    :cond_4
    :goto_2
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v3, :cond_5

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2061
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v2, v5}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result v2

    goto :goto_3

    .line 2063
    :cond_5
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v4, :cond_6

    .line 2064
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_8

    .line 2074
    invoke-static {v2}, Lcom/ibm/icu/lang/UCharacter;->isDigit(I)Z

    move-result v2

    if-eqz v2, :cond_8

    const v2, -0x2ffffff

    .line 2079
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    if-eqz v5, :cond_7

    .line 2081
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    move-result v0

    goto :goto_4

    .line 2083
    :cond_7
    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v5, v5, v1

    invoke-static {v0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    move-result v0

    :goto_4
    shl-int/lit8 v0, v0, 0x4

    or-int/2addr v0, v2

    .line 2085
    iput v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2092
    :cond_8
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    sub-int/2addr v0, v2

    if-lez v0, :cond_b

    .line 2097
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-boolean v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_caseBit_:Z

    iput-boolean v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_caseBit_:Z

    .line 2098
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 2099
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    .line 2100
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2102
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    .line 2103
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    .line 2104
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    .line 2105
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-boolean v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_variableTop_:Z

    iput-boolean v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_variableTop_:Z

    .line 2106
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 2107
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 2109
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 2110
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2111
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 2113
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    if-eqz v0, :cond_b

    .line 2114
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    if-eqz v0, :cond_9

    .line 2117
    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addPrefix(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    move-result v0

    iput v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    goto :goto_5

    :cond_9
    const/high16 v0, -0x10000000

    .line 2119
    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addPrefix(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    move-result v0

    iput v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2120
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v0, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V

    .line 2121
    iget-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2122
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v2, v0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2124
    :goto_5
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    sub-int/2addr v2, v5

    if-ne v0, v2, :cond_a

    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_b

    .line 2131
    :cond_a
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement2_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, p1, v2, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addPrefix(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    move-result v2

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2140
    :cond_b
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v2

    if-le v0, v4, :cond_f

    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v2

    if-ne v0, v3, :cond_c

    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_f

    .line 2146
    :cond_c
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCanIter_:Lcom/ibm/icu/text/CanonicalIterator;

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/CanonicalIterator;->setSource(Ljava/lang/String;)V

    .line 2147
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCanIter_:Lcom/ibm/icu/text/CanonicalIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/CanonicalIterator;->next()Ljava/lang/String;

    move-result-object v0

    :goto_6
    if-eqz v0, :cond_e

    .line 2148
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_e

    .line 2149
    sget-object v2, Lcom/ibm/icu/text/Normalizer;->FCD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {v0, v2, v1}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object v2

    sget-object v3, Lcom/ibm/icu/text/Normalizer;->NO:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq v2, v3, :cond_d

    .line 2150
    iput-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 2151
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2152
    invoke-static {p1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    .line 2154
    :cond_d
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCanIter_:Lcom/ibm/icu/text/CanonicalIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/CanonicalIterator;->next()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 2157
    :cond_e
    iget p1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    return p1

    .line 2159
    :cond_f
    invoke-static {p1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    move-result p1

    return p1
.end method

.method private static addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I
    .locals 12

    .line 2870
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    const/4 v1, 0x2

    .line 2871
    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    .line 2874
    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v2

    .line 2876
    invoke-static {v2}, Lcom/ibm/icu/lang/UCharacter;->isSupplementary(I)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    const/4 v4, 0x2

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    .line 2879
    :goto_0
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const v7, 0xffff

    if-ge v4, v6, :cond_7

    .line 2882
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    iget v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v6, v8

    const/4 v8, 0x1

    :goto_1
    if-ge v8, v6, :cond_2

    .line 2887
    iget-object v9, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v10, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    add-int/2addr v10, v8

    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v9

    if-nez v9, :cond_1

    .line 2889
    iget-object v9, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    iget-object v10, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v11, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    add-int/2addr v11, v8

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v9, v10}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 2896
    :cond_2
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget-object v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v6

    if-nez v6, :cond_3

    .line 2898
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    iget-object v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget-object v9, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v6, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->ContrEndCPSet([BC)V

    .line 2904
    :cond_3
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isJamo(C)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2905
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iput-boolean v5, v6, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    .line 2909
    :cond_4
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    add-int/2addr v5, v4

    iput v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 2910
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContraction(I)Z

    move-result v5

    const/high16 v6, -0x10000000

    if-nez v5, :cond_5

    const v5, 0xffffff

    .line 2912
    invoke-static {v0, v5, v3, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    move-result v3

    .line 2914
    invoke-static {v0, p2, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v5

    .line 2916
    iget-object v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v0, v3, v6, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2919
    invoke-static {v0, v3, v7, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2921
    invoke-static {v1, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p1

    goto :goto_2

    .line 2929
    :cond_5
    iget-object v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I

    move-result v1

    if-lez v1, :cond_6

    .line 2933
    invoke-static {v0, p1, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    move-result v3

    .line 2934
    invoke-static {v0, p2, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v3

    .line 2935
    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v6, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v0, p1, v1, v5, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IICI)I

    goto :goto_2

    .line 2943
    :cond_6
    invoke-static {v0, p2, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v1

    .line 2945
    iget-object v3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v0, p1, v3, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->insertContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2949
    :goto_2
    iget v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v4

    iput v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 2950
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/impl/IntTrieBuilder;->setValue(II)Z

    goto :goto_3

    .line 2951
    :cond_7
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContraction(I)Z

    move-result v1

    if-nez v1, :cond_8

    .line 2953
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-virtual {p0, v2, p2}, Lcom/ibm/icu/impl/IntTrieBuilder;->setValue(II)Z

    goto :goto_3

    .line 2957
    :cond_8
    iget p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v0, p1, v3, p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->changeContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2958
    iget p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v0, p1, v7, p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->changeContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    :goto_3
    return p1
.end method

.method private static addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I
    .locals 3

    .line 2516
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2518
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAContractionElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    .line 2519
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 2522
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p3}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2523
    iget-object p3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2524
    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p0

    return p0
.end method

.method private static final addExpansion(Ljava/util/List;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)I"
        }
    .end annotation

    .line 2173
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2174
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method private addFCD4AccentedContractions(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationElementIterator;Ljava/lang/String;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V
    .locals 3

    const/4 v0, 0x0

    .line 4200
    invoke-static {p3, v0}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 4201
    invoke-static {p3, v0}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p3

    .line 4203
    iput-object v1, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 4204
    iput v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4205
    iput v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4206
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    if-nez v2, :cond_1

    .line 4208
    iput-object p3, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 4209
    iput v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    const/4 p3, 0x0

    .line 4210
    iput-object p3, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 4211
    iput v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4212
    invoke-virtual {p2, v1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 4213
    invoke-virtual {p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p3

    .line 4214
    iput v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    :goto_0
    const/4 v0, -0x1

    if-eq p3, v0, :cond_0

    .line 4216
    iget-object v0, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v1, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput p3, v0, v1

    .line 4217
    invoke-virtual {p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p3

    goto :goto_0

    .line 4219
    :cond_0
    invoke-direct {p0, p1, p4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    :cond_1
    return-void
.end method

.method private addMultiCMontractions(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationElementIterator;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;[C[IICILjava/lang/String;)I
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move/from16 v3, p7

    .line 4138
    iget-object v4, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    const/4 v5, 0x1

    new-array v6, v5, [C

    const/4 v7, 0x0

    aput-char v3, v6, v7

    .line 4140
    invoke-static/range {p7 .. p7}, Lcom/ibm/icu/lang/UCharacter;->getCombiningClass(I)I

    move-result v8

    and-int/lit16 v8, v8, 0xff

    .line 4141
    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v6}, Ljava/lang/String;-><init>([C)V

    move/from16 v6, p6

    move v11, v6

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v6, :cond_6

    const/4 v12, 0x0

    :goto_1
    if-nez v12, :cond_0

    .line 4152
    new-instance v13, Ljava/lang/String;

    invoke-direct {v13, v2, v10, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v13, v7}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v13

    .line 4154
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4155
    iget-object v13, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    aget-char v13, v13, p8

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4156
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v15, v13

    move-object/from16 v13, p9

    goto :goto_2

    .line 4158
    :cond_0
    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v13, p9

    invoke-direct {v14, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4159
    aget-char v15, v2, v10

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4160
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 4162
    :goto_2
    invoke-static {v15, v7}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15

    .line 4163
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v5, :cond_3

    .line 4164
    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4165
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v7, 0x0

    .line 4166
    iput v7, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4167
    iput v7, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4168
    iget-object v7, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v7, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 4169
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v5, 0x0

    if-nez v7, :cond_2

    const/4 v3, 0x0

    .line 4171
    iput v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4172
    iput-object v5, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 4173
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v14, p2

    invoke-virtual {v14, v5}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 4174
    invoke-virtual/range {p2 .. p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    .line 4175
    iput v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    :goto_3
    const/4 v3, -0x1

    if-eq v5, v3, :cond_1

    .line 4177
    iget-object v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v7, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    move-object/from16 v16, v4

    add-int/lit8 v4, v7, 0x1

    iput v4, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput v5, v3, v7

    .line 4178
    invoke-virtual/range {p2 .. p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    move-object/from16 v4, v16

    goto :goto_3

    :cond_1
    move-object/from16 v16, v4

    move-object/from16 v5, p0

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_4

    :cond_2
    move-object/from16 v14, p2

    move-object/from16 v16, v4

    .line 4181
    iput-object v15, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v3, 0x0

    .line 4182
    iput v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4183
    iput-object v5, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    const/4 v4, 0x1

    .line 4184
    iput v4, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4185
    iget-object v5, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    aput v7, v5, v3

    move-object/from16 v5, p0

    .line 4187
    :goto_4
    invoke-direct {v5, v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMapCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V

    .line 4188
    invoke-static {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    .line 4189
    invoke-virtual {v15, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    aput-char v7, v2, v11

    .line 4190
    aput v8, p5, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_3
    move-object/from16 v5, p0

    move-object/from16 v14, p2

    move-object/from16 v16, v4

    const/4 v3, 0x0

    const/4 v4, 0x1

    :goto_5
    add-int/lit8 v12, v12, 0x1

    const/4 v7, 0x2

    if-ge v12, v7, :cond_5

    .line 4193
    aget v7, p5, v10

    if-eq v7, v8, :cond_4

    goto :goto_6

    :cond_4
    move/from16 v3, p7

    move-object/from16 v4, v16

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_5
    :goto_6
    add-int/lit8 v10, v10, 0x1

    move/from16 v3, p7

    move-object/from16 v4, v16

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto/16 :goto_0

    :cond_6
    move-object/from16 v5, p0

    return v11
.end method

.method private addPrefix(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I
    .locals 11

    .line 2305
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    .line 2306
    iget-object v1, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2307
    iget v2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    const/16 v3, 0xb

    .line 2309
    iput v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    .line 2311
    iget-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iget v5, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    sub-int/2addr v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x1

    :goto_0
    if-ge v6, v4, :cond_1

    .line 2316
    iget-object v7, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget v8, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    add-int/2addr v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 2317
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v8

    if-nez v8, :cond_0

    .line 2318
    iget-object v8, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    invoke-static {v8, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 2323
    :cond_1
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v4, :cond_2

    .line 2327
    iget-object v7, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v6

    sub-int/2addr v7, v5

    .line 2328
    iget-object v9, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    iget-object v10, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v10, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2330
    :cond_2
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 2331
    iput v8, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 2335
    iget-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v4

    if-nez v4, :cond_3

    .line 2336
    iget-object v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    iget-object v6, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v4, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    .line 2339
    :cond_3
    iget-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iput-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2340
    iget v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    iput v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 2345
    iget-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget-object v6, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v4

    if-nez v4, :cond_4

    .line 2347
    iget-object v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    iget-object v6, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget-object v7, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v4, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->ContrEndCPSet([BC)V

    .line 2355
    :cond_4
    iget-object v4, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget v6, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isJamo(C)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 2356
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iput-boolean v5, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    .line 2360
    :cond_5
    invoke-static {p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isPrefix(I)Z

    move-result p1

    const/high16 v4, -0x10000000

    if-nez p1, :cond_6

    const p1, 0xffffff

    .line 2362
    invoke-static {v0, p1, v8, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    move-result p1

    .line 2364
    invoke-static {v0, p3, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v4

    .line 2365
    iget-object v5, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget v6, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v0, p1, v5, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    const v4, 0xffff

    .line 2367
    invoke-static {v0, p1, v4, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2369
    invoke-static {v3, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p2

    goto :goto_2

    .line 2376
    :cond_6
    iget-object p1, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iget v3, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 2377
    invoke-static {v0, p2, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I

    move-result v3

    if-lez v3, :cond_7

    .line 2380
    invoke-static {v0, p2, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    move-result v4

    .line 2381
    invoke-static {v0, p3, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v4

    .line 2382
    invoke-static {v0, p2, v3, p1, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IICI)I

    goto :goto_2

    .line 2385
    :cond_7
    invoke-static {v0, p3, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    .line 2386
    iget v3, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v0, p2, p1, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->insertContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2390
    :goto_2
    iput-object v1, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2391
    iput v2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    return p2
.end method

.method private addTailCanonicalClosures(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationElementIterator;CC)V
    .locals 24

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    move/from16 v13, p5

    .line 4006
    iget-object v0, v11, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    if-nez v0, :cond_0

    return-void

    .line 4009
    :cond_0
    iget-object v14, v11, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    .line 4010
    iget-object v0, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->index:[I

    .line 4011
    iget-object v1, v10, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x100

    new-array v15, v2, [C

    new-array v9, v2, [I

    .line 4016
    new-instance v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>()V

    const/4 v7, 0x1

    const/4 v6, 0x0

    if-lez v1, :cond_1

    sub-int/2addr v1, v7

    .line 4019
    aget v0, v0, v1

    move v5, v0

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v5, :cond_9

    .line 4022
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v3, p4

    .line 4023
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    aget-char v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4024
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 4025
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v7, :cond_8

    .line 4026
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    aput-char v1, v15, v0

    .line 4027
    iget-object v1, v10, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    iget-object v2, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    aget-char v2, v2, v4

    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    aput v1, v9, v0

    add-int/lit8 v2, v0, 0x1

    .line 4029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 4030
    :goto_2
    iget-object v7, v10, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v1, v7, :cond_3

    .line 4031
    iget-object v7, v10, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v13, :cond_2

    .line 4032
    iget-object v7, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->cPoints:[C

    aget-char v7, v7, v4

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 4034
    :cond_2
    iget-object v7, v10, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 4037
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 4038
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4039
    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4040
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4041
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4043
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 4044
    iput v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4045
    iput v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4046
    iget-object v7, v11, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 4047
    iput-object v1, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 4048
    iput-object v1, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v7, :cond_5

    .line 4051
    iput v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4052
    iput-object v3, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 4053
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 4054
    invoke-virtual/range {p3 .. p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v3

    .line 4055
    iput v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    :goto_4
    const/4 v7, -0x1

    if-eq v3, v7, :cond_4

    .line 4057
    iget-object v7, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    move/from16 v17, v4

    add-int/lit8 v4, v6, 0x1

    iput v4, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput v3, v7, v6

    .line 4058
    invoke-virtual/range {p3 .. p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v3

    move/from16 v4, v17

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    move/from16 v17, v4

    goto :goto_5

    :cond_5
    move/from16 v17, v4

    .line 4061
    iput-object v1, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v6, 0x0

    .line 4062
    iput v6, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4063
    iput-object v3, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    const/4 v3, 0x1

    .line 4064
    iput v3, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4065
    iget-object v3, v8, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v4, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    aput v4, v3, v6

    .line 4067
    :goto_5
    invoke-direct {v10, v11, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMapCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V

    .line 4068
    invoke-static {v11, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    .line 4070
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-le v3, v4, :cond_6

    .line 4073
    invoke-direct {v10, v11, v12, v1, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addFCD4AccentedContractions(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationElementIterator;Ljava/lang/String;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V

    :cond_6
    const/4 v7, 0x1

    if-le v2, v7, :cond_7

    .line 4076
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v18, v2

    move-object/from16 v2, p3

    move-object v3, v8

    move-object v4, v15

    move/from16 v19, v5

    move-object v5, v9

    const/16 v20, 0x0

    move/from16 v6, v18

    const/16 v21, 0x1

    move/from16 v7, p5

    move-object/from16 v22, v8

    move/from16 v8, v17

    move-object/from16 v23, v9

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addMultiCMontractions(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationElementIterator;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;[C[IICILjava/lang/String;)I

    move-result v0

    goto :goto_6

    :cond_7
    move/from16 v18, v2

    move/from16 v19, v5

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    const/16 v20, 0x0

    const/16 v21, 0x1

    move/from16 v0, v18

    goto :goto_6

    :cond_8
    move/from16 v17, v4

    move/from16 v19, v5

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    const/16 v20, 0x0

    const/16 v21, 0x1

    :goto_6
    add-int/lit8 v4, v17, 0x1

    move/from16 v5, v19

    move-object/from16 v8, v22

    move-object/from16 v9, v23

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_1

    :cond_9
    return-void
.end method

.method private allocateWeights(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I
    .locals 22

    move-object/from16 v6, p0

    move/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v9, p5

    add-int/lit8 v0, v8, -0x4

    const/4 v10, 0x1

    add-int/lit8 v11, v0, 0x1

    .line 3107
    iget-object v0, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLongBuffer_:[J

    const/4 v12, 0x0

    const-wide/16 v13, 0x1

    aput-wide v13, v0, v12

    int-to-long v4, v11

    .line 3108
    aput-wide v4, v0, v10

    .line 3109
    aget-wide v1, v0, v10

    mul-long v1, v1, v4

    const/4 v15, 0x2

    aput-wide v1, v0, v15

    .line 3110
    aget-wide v1, v0, v15

    mul-long v1, v1, v4

    const/16 v16, 0x3

    aput-wide v1, v0, v16

    .line 3111
    aget-wide v1, v0, v16

    mul-long v1, v1, v4

    const/16 v17, 0x4

    aput-wide v1, v0, v17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move-wide/from16 v18, v4

    move v4, v11

    move-object/from16 v5, p5

    .line 3112
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightRanges(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I

    move-result v0

    if-gtz v0, :cond_0

    return v12

    :cond_0
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 3120
    aget-object v1, v9, v3

    iget v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    int-to-long v1, v1

    iget-object v15, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLongBuffer_:[J

    aget-object v13, v9, v3

    iget v13, v13, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    rsub-int/lit8 v13, v13, 0x4

    aget-wide v13, v15, v13

    mul-long v1, v1, v13

    add-long/2addr v4, v1

    add-int/lit8 v3, v3, 0x1

    const-wide/16 v13, 0x1

    const/4 v15, 0x2

    goto :goto_0

    :cond_1
    int-to-long v1, v7

    cmp-long v3, v4, v1

    if-gez v3, :cond_2

    return v12

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v0, :cond_3

    .line 3128
    aget-object v4, v9, v3

    aget-object v5, v9, v3

    iget v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    .line 3129
    aget-object v4, v9, v3

    aget-object v5, v9, v3

    iget v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3134
    :cond_3
    aget-object v3, v9, v12

    iget v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    .line 3137
    iget-object v4, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCountBuffer_:[I

    invoke-static {v4, v12}, Ljava/util/Arrays;->fill([II)V

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v0, :cond_4

    .line 3139
    iget-object v5, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCountBuffer_:[I

    aget-object v13, v9, v4

    iget v13, v13, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    aget v14, v5, v13

    aget-object v15, v9, v4

    iget v15, v15, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    add-int/2addr v14, v15

    aput v14, v5, v13

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 3142
    :cond_4
    iget-object v4, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCountBuffer_:[I

    aget v5, v4, v3

    add-int/lit8 v13, v3, 0x1

    aget v4, v4, v13

    add-int/2addr v5, v4

    if-gt v7, v5, :cond_6

    const/4 v0, 0x0

    const-wide/16 v3, 0x0

    .line 3148
    :cond_5
    aget-object v5, v9, v0

    iget v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    int-to-long v13, v5

    add-long/2addr v3, v13

    add-int/2addr v0, v10

    cmp-long v5, v1, v3

    if-gtz v5, :cond_5

    move v15, v0

    goto/16 :goto_4

    .line 3152
    :cond_6
    aget-object v4, v9, v12

    iget v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    mul-int v4, v4, v11

    if-gt v7, v4, :cond_a

    .line 3158
    iget-object v0, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLongBuffer_:[J

    aget-object v4, v9, v12

    iget v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    sub-int v4, v3, v4

    aget-wide v4, v0, v4

    mul-long v13, v4, v18

    add-long/2addr v1, v13

    const-wide/16 v20, 0x1

    sub-long v1, v1, v20

    .line 3161
    div-long/2addr v1, v13

    long-to-int v0, v1

    .line 3162
    aget-object v1, v9, v12

    iget v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    sub-int/2addr v1, v0

    if-ge v1, v10, :cond_7

    .line 3166
    invoke-static {v9, v12, v8, v11}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->lengthenRange([Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;III)I

    const/4 v15, 0x1

    goto/16 :goto_4

    .line 3172
    :cond_7
    aget-object v2, v9, v10

    aget-object v7, v9, v12

    iget v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    iput v7, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3173
    aget-object v2, v9, v10

    aget-object v7, v9, v12

    iget v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    iput v7, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 3174
    aget-object v2, v9, v10

    iput v3, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    .line 3176
    aget-object v2, v9, v12

    iget v2, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 3177
    aget-object v7, v9, v12

    iget v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    invoke-static {v7, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v7

    add-int/2addr v7, v1

    sub-int/2addr v7, v10

    if-gt v7, v8, :cond_8

    .line 3181
    aget-object v13, v9, v12

    aget-object v14, v9, v12

    iget v14, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    invoke-static {v14, v2, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightByte(III)I

    move-result v7

    iput v7, v13, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    goto :goto_3

    .line 3184
    :cond_8
    aget-object v13, v9, v12

    aget-object v14, v9, v12

    iget v14, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    add-int/lit8 v15, v2, -0x1

    invoke-static {v14, v15, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeight(III)I

    move-result v14

    sub-int/2addr v7, v11

    invoke-static {v14, v2, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightByte(III)I

    move-result v7

    iput v7, v13, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    :goto_3
    shl-int/lit8 v7, v8, 0x18

    shl-int/lit8 v13, v8, 0x10

    or-int/2addr v7, v13

    shl-int/lit8 v13, v8, 0x8

    or-int/2addr v7, v13

    or-int/2addr v7, v8

    .line 3192
    aget-object v13, v9, v12

    aget-object v14, v9, v12

    iget v14, v14, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    invoke-static {v14, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->truncateWeight(II)I

    move-result v14

    shl-int/lit8 v2, v2, 0x3

    ushr-int v2, v7, v2

    rsub-int/lit8 v15, v3, 0x4

    shl-int/lit8 v15, v15, 0x3

    shl-int/2addr v7, v15

    and-int/2addr v2, v7

    or-int/2addr v2, v14

    iput v2, v13, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3196
    aget-object v2, v9, v10

    aget-object v7, v9, v12

    iget v7, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    invoke-static {v7, v3, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeight(III)I

    move-result v3

    iput v3, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3199
    aget-object v2, v9, v12

    iput v1, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 3200
    aget-object v2, v9, v10

    iput v0, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 3202
    aget-object v2, v9, v12

    int-to-long v13, v1

    mul-long v13, v13, v4

    long-to-int v1, v13

    iput v1, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    .line 3204
    aget-object v1, v9, v10

    int-to-long v2, v0

    mul-long v2, v2, v4

    long-to-int v0, v2

    iput v0, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    .line 3207
    invoke-static {v9, v10, v8, v11}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->lengthenRange([Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;III)I

    const/4 v15, 0x2

    :goto_4
    if-le v15, v10, :cond_9

    .line 3219
    invoke-static {v9, v12, v15}, Ljava/util/Arrays;->sort([Ljava/lang/Object;II)V

    .line 3223
    :cond_9
    aget-object v0, v9, v12

    iput v8, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    return v15

    :cond_a
    const-wide/16 v20, 0x1

    const/4 v4, 0x0

    .line 3212
    :goto_5
    aget-object v5, v9, v4

    iget v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    if-ne v5, v3, :cond_3

    .line 3213
    invoke-static {v9, v4, v8, v11}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->lengthenRange([Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;III)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_5
.end method

.method private assembleTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 10

    .line 3554
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    .line 3555
    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    .line 3556
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    .line 3557
    iget-object v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    const/4 v4, 0x0

    .line 3563
    iput v4, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    .line 3564
    invoke-direct {p0, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)I

    move-result v5

    .line 3569
    iget-object v6, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    iget-boolean v7, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    invoke-static {v0, v3, v6, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getMaxExpansionJamo(Lcom/ibm/icu/impl/IntTrieBuilder;Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;Z)V

    .line 3574
    iget-object v6, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    invoke-static {p2, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setAttributes(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationRuleParser$OptionSet;)V

    .line 3576
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    .line 3577
    new-array v7, v6, [I

    iput-object v7, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_0

    .line 3579
    iget-object v8, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    if-eqz v5, :cond_1

    .line 3584
    new-array v1, v5, [C

    iput-object v1, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    .line 3585
    iget-object v1, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    iget-object v6, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    invoke-virtual {v1, v4, v5, v6, v4}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    .line 3588
    new-array v1, v5, [I

    iput-object v1, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v5, :cond_1

    .line 3590
    iget-object v6, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    iget-object v7, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v6, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 3594
    :cond_1
    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;->getInstance()Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/ibm/icu/impl/IntTrieBuilder;->serialize(Lcom/ibm/icu/impl/TrieBuilder$DataManipulate;Lcom/ibm/icu/impl/Trie$DataManipulate;)Lcom/ibm/icu/impl/IntTrie;

    move-result-object v0

    iput-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    .line 3601
    iput v4, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    .line 3602
    iget-object v0, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    .line 3603
    new-array v2, v1, [I

    iput-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    const/4 v2, 0x1

    const/4 v5, 0x1

    :goto_2
    if-ge v5, v0, :cond_2

    .line 3605
    iget-object v6, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    add-int/lit8 v7, v5, -0x1

    iget-object v8, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 3608
    :cond_2
    new-array v1, v1, [B

    iput-object v1, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    :goto_3
    if-ge v2, v0, :cond_3

    .line 3610
    iget-object v1, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    add-int/lit8 v5, v2, -0x1

    iget-object v6, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_expansionCESize_:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v1, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 3614
    :cond_3
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPAddCCNZ(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V

    const/4 v0, 0x0

    :goto_4
    const/16 v1, 0x420

    if-ge v0, v1, :cond_4

    .line 3617
    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    aget-byte v2, v1, v0

    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    aget-byte v3, v3, v0

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 3619
    :cond_4
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    iput-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    :goto_5
    if-ge v4, v1, :cond_5

    .line 3625
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    aget-byte v2, v0, v4

    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    aget-byte v3, v3, v4

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 3627
    :cond_5
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    iput-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    return-void
.end method

.method private canonicalClosure(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V
    .locals 12

    .line 3928
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;

    invoke-direct {v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V

    .line 3929
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->assembleTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 3931
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;

    move-result-object v1

    .line 3933
    invoke-static {}, Lcom/ibm/icu/lang/UCharacter;->getTypeIterator()Lcom/ibm/icu/util/RangeValueIterator;

    move-result-object v2

    .line 3934
    new-instance v10, Lcom/ibm/icu/util/RangeValueIterator$Element;

    invoke-direct {v10}, Lcom/ibm/icu/util/RangeValueIterator$Element;-><init>()V

    .line 3935
    :goto_0
    invoke-interface {v2, v10}, Lcom/ibm/icu/util/RangeValueIterator;->next(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3936
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v7, v10, Lcom/ibm/icu/util/RangeValueIterator$Element;->start:I

    iget v8, v10, Lcom/ibm/icu/util/RangeValueIterator$Element;->limit:I

    iget v9, v10, Lcom/ibm/icu/util/RangeValueIterator$Element;->value:I

    move-object v3, p0

    move-object v4, p1

    move-object v6, v1

    invoke-direct/range {v3 .. v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->enumCategoryRangeClosureCategory(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationElementIterator;III)Z

    goto :goto_0

    .line 3940
    :cond_0
    iget-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    iput-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    const/4 v2, 0x0

    .line 3941
    iput-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 3943
    :goto_1
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-ge v10, v3, :cond_7

    .line 3949
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    aget-object v3, v3, v10

    iget-object v3, v3, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 3950
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->clear()V

    move-object v11, v3

    :goto_2
    if-eqz v11, :cond_6

    .line 3952
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v9, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 3953
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v9, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 3954
    iget v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    const v4, 0xffffff

    if-eqz v3, :cond_1

    .line 3960
    iget v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v3, v3, 0x18

    .line 3961
    iget v5, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    and-int/2addr v5, v4

    .line 3962
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v7, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v7, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v3, v5

    invoke-virtual {v7, v5, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 3964
    iget v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    shr-int/lit8 v3, v3, 0x18

    iget v5, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v5, v5, 0x18

    sub-int/2addr v3, v5

    .line 3965
    iget v5, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    and-int/2addr v4, v5

    iget v5, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v5, v5, 0x18

    add-int/2addr v4, v5

    .line 3967
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v3, v4

    invoke-virtual {v6, v4, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    goto :goto_3

    .line 3970
    :cond_1
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v2, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 3971
    iget v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    and-int/2addr v3, v4

    .line 3972
    iget v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    ushr-int/lit8 v4, v4, 0x18

    .line 3973
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v4, v3

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 3976
    :goto_3
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v4, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 3980
    :goto_4
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v4, v5

    if-ge v3, v4, :cond_4

    .line 3982
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_2

    .line 3984
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    goto :goto_5

    :cond_2
    if-eqz v7, :cond_3

    if-nez v8, :cond_3

    .line 3987
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    :cond_3
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_4
    if-eqz v7, :cond_5

    if-eqz v8, :cond_5

    .line 3995
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    move-object v3, p0

    move-object v4, p1

    move-object v6, v1

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addTailCanonicalClosures(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationElementIterator;CC)V

    .line 3998
    :cond_5
    iget-object v11, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto/16 :goto_2

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1

    :cond_7
    return-void
.end method

.method private static final changeContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I
    .locals 3

    .line 2705
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2710
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const/high16 v2, -0x10000000

    if-le p2, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 2712
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-le v0, v1, :cond_0

    return v2

    .line 2716
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    if-ne p2, v1, :cond_2

    .line 2717
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    new-instance p2, Ljava/lang/Integer;

    invoke-direct {p2, p3}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p0, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const p0, 0xffffff

    and-int/2addr p0, p1

    return p0

    :cond_2
    return v2
.end method

.method private static final changeLastCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I
    .locals 3

    .line 2976
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2981
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v1, v0, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2982
    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    const p2, 0xffffff

    and-int/2addr p1, p2

    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p0

    return p0
.end method

.method private static final constructSpecialCE(II)I
    .locals 1

    shl-int/lit8 p0, p0, 0x18

    const/high16 v0, -0x10000000

    or-int/2addr p0, v0

    const v0, 0xffffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private constructTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)I
    .locals 16

    move-object/from16 v0, p1

    .line 3663
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3667
    :cond_0
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_offsets_:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 3670
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_offsets_:Ljava/util/List;

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v4}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3671
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3674
    :cond_1
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 3675
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 3677
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    .line 3678
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_CEs_:Ljava/util/List;

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v1, :cond_8

    .line 3680
    iget-object v7, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    .line 3681
    iget-object v8, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    .line 3684
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    .line 3685
    iget-object v10, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v10, 0xff

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/16 v13, 0xff

    const/4 v14, 0x0

    :goto_2
    if-ge v12, v8, :cond_4

    .line 3687
    iget-object v15, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v15

    .line 3688
    invoke-static {v15}, Lcom/ibm/icu/lang/UCharacter;->getCombiningClass(I)I

    move-result v2

    and-int/2addr v2, v10

    int-to-char v2, v2

    if-le v2, v14, :cond_2

    move v14, v2

    :cond_2
    if-ge v2, v13, :cond_3

    move v13, v2

    .line 3695
    :cond_3
    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3696
    iget-object v2, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x0

    goto :goto_2

    :cond_4
    if-ne v13, v14, :cond_5

    goto :goto_3

    :cond_5
    const/4 v11, 0x0

    :goto_3
    or-int v2, v11, v14

    int-to-char v2, v2

    .line 3698
    invoke-virtual {v3, v9, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v8, :cond_7

    add-int v7, v9, v2

    .line 3701
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v10}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 3702
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 3703
    new-instance v11, Ljava/lang/Integer;

    invoke-static {v10}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result v12

    iget-object v13, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_offsets_:Ljava/util/List;

    invoke-static {v10}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getContractionOffset(I)I

    move-result v10

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v12, v10}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result v10

    invoke-direct {v11, v10}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v5, v7, v11}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_7
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_8
    const/4 v2, 0x0

    :goto_5
    const v1, 0x10ffff

    if-gt v2, v1, :cond_a

    .line 3712
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v1

    .line 3713
    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 3714
    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result v3

    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_offsets_:Ljava/util/List;

    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getContractionOffset(I)I

    move-result v1

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result v1

    .line 3716
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v3, v2, v1}, Lcom/ibm/icu/impl/IntTrieBuilder;->setValue(II)Z

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_a
    return v4
.end method

.method private copyRangeFromUCA(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;II)V
    .locals 5

    :goto_0
    if-gt p2, p3, :cond_4

    .line 458
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v0

    const/high16 v1, -0x10000000

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 459
    invoke-static {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    invoke-static {v3, v0, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    move-result v3

    if-ne v3, v1, :cond_3

    .line 467
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-static {p2}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 468
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 469
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v2, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 470
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v2, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 471
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 472
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    :cond_1
    :goto_1
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 474
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 476
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v3, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput v0, v1, v3

    goto :goto_1

    .line 479
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static final countBytes(I)I
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    and-int v2, p0, v0

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    ushr-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_1
    return v1
.end method

.method private createElements(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V
    .locals 11

    .line 1713
    iget-object p2, p2, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1714
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-virtual {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->clear()V

    :goto_0
    if-eqz p2, :cond_d

    .line 1720
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    const v1, 0xffffff

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 1721
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    ushr-int/lit8 v0, v0, 0x18

    .line 1723
    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    and-int/2addr v3, v1

    .line 1724
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    or-int v5, v0, v3

    iput v5, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 1725
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object v5, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    :cond_0
    :goto_1
    if-lez v0, :cond_6

    move v4, v0

    :goto_2
    if-lez v4, :cond_3

    .line 1730
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    shl-int/lit8 v6, v4, 0x18

    or-int/2addr v6, v3

    iput v6, v5, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 1732
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v5, :cond_2

    .line 1733
    iget v6, v5, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    const v7, -0x21524111

    if-eq v6, v7, :cond_2

    .line 1736
    iget v6, v5, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_1

    .line 1738
    iget-object v8, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCE_:[I

    iget v9, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    add-int/2addr v9, v7

    iget-object v10, v5, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget v10, v10, v7

    aput v10, v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1740
    :cond_1
    iget v5, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    add-int/2addr v5, v6

    iput v5, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    add-int/2addr v3, v4

    sub-int/2addr v0, v4

    goto :goto_4

    :cond_2
    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    :cond_3
    :goto_4
    if-nez v4, :cond_0

    .line 1755
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v3, v6}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 1758
    :goto_5
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_4

    add-int/lit8 v0, v0, -0x1

    move v3, v6

    goto :goto_1

    .line 1762
    :cond_4
    iget-object v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCE_:[I

    iget v5, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    add-int/lit8 v7, v5, 0x1

    iput v7, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    aput v3, v4, v5

    goto :goto_5

    .line 1769
    :cond_5
    iput v2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    .line 1773
    :cond_6
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    iget v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    add-int/2addr v3, v4

    iput v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 1776
    iget-object v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    invoke-static {v0, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1778
    iget-object v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCE_:[I

    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    iget v5, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    invoke-static {v0, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1785
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 1786
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 1787
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    if-eqz v0, :cond_7

    .line 1792
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v0, v0, 0x18

    .line 1793
    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    and-int/2addr v3, v1

    .line 1794
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v0, v3

    invoke-virtual {v5, v3, v0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 1796
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    shr-int/lit8 v0, v0, 0x18

    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v3, v3, 0x18

    sub-int/2addr v0, v3

    .line 1797
    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    and-int/2addr v1, v3

    iget v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    shr-int/lit8 v3, v3, 0x18

    add-int/2addr v1, v3

    .line 1798
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v0, v1

    invoke-virtual {v4, v1, v0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    goto :goto_6

    .line 1801
    :cond_7
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 1802
    iget v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    and-int/2addr v0, v1

    .line 1803
    iget v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    ushr-int/lit8 v1, v1, 0x18

    .line 1804
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v1, v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 1807
    :goto_6
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1811
    :goto_7
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v3, v4

    const/4 v4, 0x1

    if-ge v0, v3, :cond_b

    .line 1812
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isJamo(C)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1813
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iput-boolean v4, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    goto :goto_9

    .line 1816
    :cond_8
    sget-boolean v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->buildCMTabFlag:Z

    if-nez v3, :cond_a

    .line 1818
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_9

    const/4 v1, 0x0

    goto :goto_8

    :cond_9
    const/4 v1, 0x1

    :cond_a
    :goto_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1828
    :cond_b
    :goto_9
    sget-boolean v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->buildCMTabFlag:Z

    if-nez v0, :cond_c

    if-eqz v1, :cond_c

    .line 1829
    sput-boolean v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->buildCMTabFlag:Z

    .line 1843
    :cond_c
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    .line 1844
    iget-object p2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method private static decWeightTrail(II)I
    .locals 1

    rsub-int/lit8 p1, p1, 0x4

    shl-int/lit8 p1, p1, 0x3

    const/4 v0, 0x1

    shl-int p1, v0, p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private doCE([ILcom/ibm/icu/text/CollationRuleParser$Token;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    .line 1630
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    aget v3, p1, v1

    invoke-static {v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->countBytes(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    shl-int/lit8 v3, v1, 0x1

    .line 1638
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    aget v5, v4, v0

    const/16 v6, 0xc0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-lt v3, v5, :cond_5

    aget v5, v4, v8

    if-lt v1, v5, :cond_5

    aget v4, v4, v7

    if-ge v1, v4, :cond_1

    goto :goto_4

    :cond_1
    if-nez v1, :cond_2

    .line 1659
    iput v8, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    .line 1660
    iget-object p1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aput v0, p1, v0

    goto :goto_2

    .line 1662
    :cond_2
    iput v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    .line 1666
    :goto_2
    iget-object p1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget p1, p1, v0

    if-eqz p1, :cond_4

    .line 1668
    iget-object p1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget v1, p1, v0

    and-int/lit16 v1, v1, -0xc1

    aput v1, p1, v0

    .line 1669
    iget p1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    const/high16 v1, -0x1000000

    and-int/2addr p1, v1

    ushr-int/lit8 p1, p1, 0x18

    .line 1670
    iget v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    if-le p1, v8, :cond_3

    .line 1674
    iget-object v2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    add-int/2addr p1, v1

    invoke-virtual {v2, v1, p1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1676
    iget-object p2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget v1, p2, v0

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCaseBits(Ljava/lang/String;)I

    move-result p1

    or-int/2addr p1, v1

    aput p1, p2, v0

    goto :goto_3

    .line 1679
    :cond_3
    iget-object p1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getFirstCE(C)I

    move-result p1

    .line 1680
    iget-object p2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget v1, p2, v0

    and-int/2addr p1, v6

    or-int/2addr p1, v1

    aput p1, p2, v0

    :cond_4
    :goto_3
    return-void

    :cond_5
    :goto_4
    if-lez v1, :cond_6

    goto :goto_5

    :cond_6
    const/4 v6, 0x0

    .line 1645
    :goto_5
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    aget v4, v4, v0

    if-ge v3, v4, :cond_7

    .line 1646
    aget v3, p1, v0

    add-int/lit8 v4, v1, 0x1

    shl-int/lit8 v4, v4, 0x4

    rsub-int/lit8 v4, v4, 0x20

    shr-int/2addr v3, v4

    const v4, 0xffff

    and-int/2addr v3, v4

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v6, v3

    .line 1648
    :cond_7
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    aget v3, v3, v8

    if-ge v1, v3, :cond_8

    .line 1649
    aget v3, p1, v8

    add-int/lit8 v4, v1, 0x1

    shl-int/2addr v4, v2

    rsub-int/lit8 v4, v4, 0x20

    shr-int/2addr v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v6, v3

    .line 1652
    :cond_8
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    aget v3, v3, v7

    if-ge v1, v3, :cond_9

    .line 1653
    aget v3, p1, v7

    add-int/lit8 v4, v1, 0x1

    shl-int/2addr v4, v2

    rsub-int/lit8 v4, v4, 0x20

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v6, v3

    .line 1655
    :cond_9
    iget-object v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aput v6, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1
.end method

.method private enumCategoryRangeClosureCategory(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationElementIterator;III)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p6, :cond_3

    const/16 v1, 0x11

    if-eq p6, v1, :cond_3

    :goto_0
    if-ge p4, p5, :cond_3

    .line 3872
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {p6, p4}, Lcom/ibm/icu/impl/Normalizer2Impl;->getDecomposition(I)Ljava/lang/String;

    move-result-object p6

    if-eqz p6, :cond_2

    .line 3874
    invoke-static {p4}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 3875
    invoke-virtual {p2, v1, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 3876
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object p6, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 3877
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v3, 0x0

    iput v3, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 3878
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v4, 0x0

    if-nez v2, :cond_0

    .line 3880
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v1, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 3881
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 3882
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v4, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 3883
    invoke-virtual {p3, p6}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 3884
    invoke-virtual {p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p6

    .line 3885
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v3, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    :goto_1
    const/4 v1, -0x1

    if-eq p6, v1, :cond_1

    .line 3887
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v3, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput p6, v1, v3

    .line 3888
    invoke-virtual {p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p6

    goto :goto_1

    .line 3891
    :cond_0
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v1, p6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 3892
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v3, p6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 3893
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v4, p6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 3894
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v0, p6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 3895
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object p6, p6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v1, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    aput v1, p6, v3

    .line 3904
    :cond_1
    iget-object p6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, p1, p6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    :cond_2
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static final finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I
    .locals 6

    .line 2801
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 2802
    :goto_0
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 2803
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 2804
    invoke-static {v2}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2805
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    invoke-static {v3, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2810
    :cond_1
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v2

    const/4 v2, 0x1

    if-le v0, v2, :cond_2

    .line 2812
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-static {v0, v1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 2813
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v0

    .line 2814
    invoke-static {p0, v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;ILcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    move-result p0

    goto/16 :goto_2

    .line 2817
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget-object v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v0

    const/high16 v3, -0x10000000

    if-eq v0, v3, :cond_4

    .line 2821
    invoke-static {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2824
    iget v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isPrefix(I)Z

    move-result v2

    if-nez v2, :cond_5

    .line 2829
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    iget v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {v2, v0, v1, v1, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IICI)I

    .line 2833
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {p0, v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->changeLastCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    goto :goto_1

    .line 2836
    :cond_3
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget-object v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v5, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    iget v5, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-virtual {v3, v4, v5}, Lcom/ibm/icu/impl/IntTrieBuilder;->setValue(II)Z

    .line 2840
    iget-object v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    if-eqz v3, :cond_5

    iget-object v3, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-static {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_5

    .line 2844
    new-instance v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>()V

    const/4 v4, 0x0

    .line 2845
    iput-object v4, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 2846
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iput-object p1, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 2847
    iget-object p1, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object p1, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 2848
    iget-object p1, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aput v0, p1, v1

    .line 2849
    iput v0, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 2850
    iput v2, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 2851
    invoke-static {p0, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->finalizeAddition(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    goto :goto_1

    .line 2855
    :cond_4
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-virtual {p0, v1, p1}, Lcom/ibm/icu/impl/IntTrieBuilder;->setValue(II)Z

    :cond_5
    :goto_1
    move p0, v0

    :goto_2
    return p0
.end method

.method private static findCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I
    .locals 1

    const/high16 v0, -0x10000000

    if-nez p0, :cond_0

    return v0

    .line 3503
    :cond_0
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 3507
    :cond_1
    invoke-static {p0, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;C)I

    move-result p1

    .line 3508
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-gt p1, p2, :cond_3

    if-gez p1, :cond_2

    goto :goto_0

    .line 3511
    :cond_2
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method private static findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;C)I
    .locals 3

    const/4 v0, 0x0

    .line 3478
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const/4 v2, -0x1

    if-le p1, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 3480
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-le v0, v1, :cond_0

    return v2

    .line 3484
    :cond_1
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    if-ne p1, p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method private static findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I
    .locals 2

    .line 2653
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object p0

    const/4 p1, -0x1

    if-nez p0, :cond_0

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 2659
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    if-le p2, v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 2661
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-le v0, v1, :cond_1

    return p1

    .line 2665
    :cond_2
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    if-ne p2, p0, :cond_3

    return v0

    :cond_3
    return p1
.end method

.method private static final getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;
    .locals 1

    const v0, 0xffffff

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2687
    :cond_0
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    return-object p0
.end method

.method private static final getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p1, v0

    .line 2452
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object p0

    const/high16 p1, -0x10000000

    if-nez p0, :cond_0

    return p1

    .line 2457
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt p2, v0, :cond_2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 2460
    :cond_1
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return p1
.end method

.method private getCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;[I[ILcom/ibm/icu/text/CollationRuleParser$Token;I)I
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v0, p1

    move-object/from16 v1, p4

    .line 1535
    iget v2, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    mul-int/lit8 v3, p5, 0x3

    add-int v4, v3, v2

    .line 1536
    aget v5, p2, v4

    .line 1537
    aget v4, p3, v4

    const/4 v6, 0x2

    if-ne v2, v6, :cond_0

    const/16 v6, 0x3f

    const/16 v11, 0x3f

    goto :goto_0

    :cond_0
    if-nez v2, :cond_1

    const/16 v6, 0xfe

    const/16 v11, 0xfe

    goto :goto_0

    :cond_1
    const/16 v6, 0xff

    const/16 v11, 0xff

    .line 1547
    :goto_0
    iget v10, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_toInsert_:I

    .line 1549
    invoke-static {v5, v4}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    const-string v6, "Internal program error"

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/high16 v9, 0x5000000

    const/high16 v12, -0x7a000000

    if-ltz v1, :cond_7

    if-lez v2, :cond_7

    move v1, v2

    :goto_1
    add-int/2addr v1, v7

    add-int v4, v3, v1

    .line 1554
    aget v13, p2, v4

    aget v4, p3, v4

    if-eq v13, v4, :cond_5

    if-ne v2, v8, :cond_3

    if-ge v5, v12, :cond_2

    const/high16 v5, -0x7a000000

    :cond_2
    const/4 v4, -0x1

    goto :goto_2

    :cond_3
    if-ge v5, v9, :cond_4

    const/high16 v5, 0x5000000

    :cond_4
    const/high16 v4, 0x40000000    # 2.0f

    goto :goto_2

    :cond_5
    if-ltz v1, :cond_6

    goto :goto_1

    .line 1573
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    :goto_2
    const/high16 v1, 0x2000000

    if-ltz v5, :cond_8

    if-ge v5, v1, :cond_8

    const/high16 v5, 0x2000000

    :cond_8
    if-ne v2, v8, :cond_c

    .line 1584
    invoke-static {v5, v9}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    if-ltz v1, :cond_9

    invoke-static {v5, v12}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    if-gez v1, :cond_9

    const/high16 v5, -0x7a000000

    .line 1590
    :cond_9
    invoke-static {v4, v9}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    if-lez v1, :cond_a

    invoke-static {v4, v12}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    if-gez v1, :cond_a

    goto :goto_3

    :cond_a
    move v12, v4

    .line 1596
    :goto_3
    invoke-static {v5, v9}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v1

    if-gez v1, :cond_b

    const/high16 v8, 0x3000000

    .line 1598
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    move-object v7, p0

    move v9, v12

    move-object v12, v1

    invoke-direct/range {v7 .. v12}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->allocateWeights(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I

    move-result v1

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    .line 1601
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->nextWeight(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v1

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    .line 1603
    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    return v0

    :cond_b
    move v8, v5

    move v9, v12

    goto :goto_4

    :cond_c
    move v9, v4

    move v8, v5

    .line 1607
    :goto_4
    iget-object v12, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->allocateWeights(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I

    move-result v1

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    .line 1609
    iget v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    if-eqz v1, :cond_d

    .line 1612
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->nextWeight(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v1

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    .line 1613
    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    return v0

    .line 1610
    :cond_d
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method

.method private static final getCETag(I)I
    .locals 1

    const/high16 v0, 0xf000000

    and-int/2addr p0, v0

    ushr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method private final getCaseBits(Ljava/lang/String;)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1860
    invoke-static {p1, v0}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 1861
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1862
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x80

    if-ge v1, v4, :cond_4

    .line 1863
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p1, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 1864
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v4

    .line 1865
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v7

    if-nez v7, :cond_3

    and-int/lit16 v4, v4, 0xc0

    if-ne v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1871
    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1872
    invoke-static {v1}, Lcom/ibm/icu/lang/UCharacter;->isLowerCase(I)Z

    move-result v4

    if-eqz v4, :cond_1

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1875
    :cond_1
    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->toSmallKana(C)C

    move-result v4

    if-ne v4, v1, :cond_2

    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->toLargeKana(C)C

    move-result v4

    if-eq v4, v1, :cond_2

    goto :goto_1

    :cond_2
    :goto_2
    move v1, v6

    goto :goto_0

    .line 1866
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Internal program error"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    if-eqz v2, :cond_5

    if-eqz v3, :cond_5

    const/16 p1, 0x40

    return p1

    :cond_5
    if-eqz v2, :cond_6

    return v5

    :cond_6
    return v0
.end method

.method private static final getContractionOffset(I)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    return p0
.end method

.method private getFirstCE(C)I
    .locals 1

    .line 1977
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 1978
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p1

    return p1
.end method

.method private static getMaxExpansionJamo(Lcom/ibm/icu/impl/IntTrieBuilder;Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;Z)V
    .locals 4

    const/16 v0, 0x1175

    :goto_0
    const/high16 v1, -0x10000000

    const/16 v2, 0x1161

    if-lt v0, v2, :cond_1

    .line 3756
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v2

    and-int v3, v2, v1

    if-eq v3, v1, :cond_0

    const/4 v1, 0x2

    .line 3758
    invoke-static {v2, v1, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x11c3

    :goto_1
    const/16 v2, 0x11a8

    if-lt v0, v2, :cond_3

    .line 3764
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v2

    and-int v3, v2, v1

    if-eq v3, v1, :cond_2

    const/4 v3, 0x3

    .line 3766
    invoke-static {v2, v3, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_3
    if-eqz p3, :cond_5

    .line 3773
    iget-object p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    .line 3774
    iget-byte p3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    iget-byte v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    add-int/2addr p3, v0

    iget-byte v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    add-int/2addr p3, v0

    int-to-byte p3, p3

    .line 3776
    iget-byte v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    iget-byte v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    add-int/2addr v0, v1

    int-to-byte v0, v0

    :goto_2
    if-lez p0, :cond_5

    add-int/lit8 p0, p0, -0x1

    .line 3780
    iget-object v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 3782
    iget-object v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1, v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    goto :goto_2

    .line 3787
    :cond_4
    iget-object v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1, p3, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    goto :goto_2

    :cond_5
    return-void
.end method

.method private getNextGenerated(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I
    .locals 1

    .line 1447
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->nextWeight(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v0

    iput v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    .line 1448
    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    return p1
.end method

.method private getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x2

    if-ne p3, v0, :cond_0

    const/16 v0, 0x3f

    const/16 v5, 0x3f

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    const/16 v5, 0xff

    :goto_0
    const/4 v0, 0x1

    const/high16 v7, 0x5000000

    if-ne p3, v0, :cond_1

    const/high16 v0, -0x7a000000

    const/4 v1, -0x1

    const/16 v2, 0x79

    const/16 v0, 0x79

    const/high16 v2, -0x7a000000

    const/4 v3, -0x1

    goto :goto_1

    :cond_1
    const/high16 v0, 0x40000000    # 2.0f

    const/16 v2, 0x3b

    const/16 v0, 0x3b

    const/high16 v2, 0x5000000

    const/high16 v3, 0x40000000    # 2.0f

    .line 1476
    :goto_1
    iget-object v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v1, :cond_2

    iget-object v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ne v1, p3, :cond_2

    .line 1477
    iget-object p2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget p2, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_toInsert_:I

    move v4, p2

    goto :goto_2

    :cond_2
    move v4, v0

    .line 1480
    :goto_2
    iget-object v6, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->allocateWeights(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I

    move-result p2

    iput p2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    .line 1482
    iput v7, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    .line 1484
    iget p2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    if-eqz p2, :cond_3

    .line 1487
    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_current_:I

    return p1

    .line 1485
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Internal program error"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static final getWeightByte(II)I
    .locals 0

    rsub-int/lit8 p1, p1, 0x4

    shl-int/lit8 p1, p1, 0x3

    shr-int/2addr p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private getWeightRanges(IIII[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)I
    .locals 7

    .line 3280
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->lengthOfWeight(I)I

    move-result v0

    .line 3281
    invoke-static {p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->lengthOfWeight(I)I

    move-result v1

    .line 3282
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    return v3

    :cond_0
    if-ge v0, v1, :cond_1

    .line 3287
    invoke-static {p2, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->truncateWeight(II)I

    move-result v2

    if-ne p1, v2, :cond_1

    return v3

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_2

    .line 3311
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->clear()V

    .line 3312
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->clear()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3314
    :cond_2
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-virtual {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->clear()V

    :goto_1
    const/4 v2, 0x2

    if-lt v0, v2, :cond_4

    .line 3318
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->clear()V

    .line 3319
    invoke-static {p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v2

    if-ge v2, p3, :cond_3

    .line 3321
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v0

    invoke-static {p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeightTrail(II)I

    move-result v5

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3323
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v0

    invoke-static {p1, v0, p3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightTrail(III)I

    move-result v5

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3325
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v0

    iput v0, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 3326
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v4, v4, v0

    sub-int v2, p3, v2

    iput v2, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    :cond_3
    add-int/lit8 v2, v0, -0x1

    .line 3328
    invoke-static {p1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->truncateWeight(II)I

    move-result p1

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 3330
    :cond_4
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    const/4 v4, 0x1

    invoke-static {p1, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeightTrail(II)I

    move-result p1

    iput p1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    :goto_2
    const/4 p1, 0x4

    if-lt v1, v2, :cond_6

    .line 3337
    invoke-static {p2, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v0

    if-le v0, p1, :cond_5

    .line 3339
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v5, v5, v1

    invoke-static {p2, v1, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightTrail(III)I

    move-result p1

    iput p1, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3341
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p1, p1, v1

    invoke-static {p2, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->decWeightTrail(II)I

    move-result v5

    iput v5, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3343
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p1, p1, v1

    iput v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 3344
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p1, p1, v1

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    :cond_5
    add-int/lit8 p1, v1, -0x1

    .line 3347
    invoke-static {p2, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->truncateWeight(II)I

    move-result p2

    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 3349
    :cond_6
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-static {p2, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->decWeightTrail(II)I

    move-result p2

    iput p2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3352
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iput v4, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length_:I

    .line 3353
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    invoke-static {p2, v0}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result p2

    if-ltz p2, :cond_7

    .line 3356
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget p3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    iget-object p4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget p4, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    sub-int/2addr p3, p4

    ushr-int/lit8 p3, p3, 0x18

    add-int/2addr p3, v4

    iput p3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    goto/16 :goto_5

    .line 3360
    :cond_7
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iput v3, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    const/4 p2, 0x4

    :goto_3
    if-lt p2, v2, :cond_a

    .line 3363
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v0, v0, p2

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    if-lez v0, :cond_9

    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v0, v0, p2

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    if-lez v0, :cond_9

    .line 3365
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v0, v0, p2

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3366
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v1, v1, p2

    iget v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    if-ge v1, v0, :cond_8

    .line 3367
    invoke-static {v1, p2, p3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeight(III)I

    move-result v1

    if-ne v1, v0, :cond_9

    .line 3372
    :cond_8
    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p3, p3, p2

    iget p3, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3373
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v0, v0, p2

    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v1, v1, p2

    iget v1, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    iput v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3377
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v0, v0, p2

    invoke-static {v1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v5

    invoke-static {p3, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v6

    sub-int/2addr v5, v6

    add-int/2addr v5, v4

    add-int/lit8 v6, p2, -0x1

    invoke-static {v1, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v1

    invoke-static {p3, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result p3

    sub-int/2addr v1, p3

    mul-int p4, p4, v1

    add-int/2addr v5, p4

    iput v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 3384
    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p3, p3, p2

    iput v3, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    :goto_4
    add-int/lit8 p2, p2, -0x1

    if-lt p2, v2, :cond_a

    .line 3386
    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p3, p3, p2

    iget-object p4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p4, p4, p2

    iput v3, p4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    iput v3, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    goto :goto_4

    :cond_9
    add-int/lit8 p2, p2, -0x1

    goto :goto_3

    .line 3396
    :cond_a
    :goto_5
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    if-lez p2, :cond_b

    .line 3397
    new-instance p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilWeightRange_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    invoke-direct {p2, p3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)V

    aput-object p2, p5, v3

    const/4 v3, 0x1

    :cond_b
    :goto_6
    if-gt v2, p1, :cond_e

    .line 3403
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p2, p2, v2

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    if-lez p2, :cond_c

    .line 3404
    new-instance p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilUpperWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p3, p3, v2

    invoke-direct {p2, p3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)V

    aput-object p2, p5, v3

    add-int/lit8 v3, v3, 0x1

    .line 3408
    :cond_c
    iget-object p2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p2, p2, v2

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    if-lez p2, :cond_d

    .line 3409
    new-instance p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget-object p3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilLowerWeightRange_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p3, p3, v2

    invoke-direct {p2, p3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;)V

    aput-object p2, p5, v3

    add-int/lit8 v3, v3, 0x1

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_e
    return v3
.end method

.method private static final incWeight(III)I
    .locals 1

    .line 3032
    :goto_0
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getWeightByte(II)I

    move-result v0

    if-ge v0, p2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 3034
    invoke-static {p0, p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightByte(III)I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x4

    .line 3038
    invoke-static {p0, p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightByte(III)I

    move-result p0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0
.end method

.method private static final incWeightTrail(II)I
    .locals 1

    rsub-int/lit8 p1, p1, 0x4

    shl-int/lit8 p1, p1, 0x3

    const/4 v0, 0x1

    shl-int p1, v0, p1

    add-int/2addr p0, p1

    return p0
.end method

.method private initBuffers(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1340
    iget-object v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1341
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    const/4 v2, 0x0

    const/16 v3, 0x10

    invoke-static {v1, v2, v3, v2}, Ljava/util/Arrays;->fill([IIII)V

    const/4 v1, 0x1

    .line 1343
    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_toInsert_:I

    .line 1344
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aput v1, v3, v4

    .line 1345
    :goto_0
    iget-object v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v3, :cond_2

    .line 1346
    iget-object v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ge v3, v4, :cond_0

    .line 1348
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aput v2, v3, v4

    .line 1349
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget-object v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aget v5, v3, v4

    add-int/2addr v5, v1

    aput v5, v3, v4

    goto :goto_1

    .line 1350
    :cond_0
    iget-object v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v3, v4, :cond_1

    .line 1352
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget-object v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aput v1, v3, v4

    goto :goto_1

    .line 1354
    :cond_1
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aget v5, v3, v4

    add-int/2addr v5, v1

    aput v5, v3, v4

    .line 1356
    :goto_1
    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1357
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aget v3, v3, v4

    iput v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_toInsert_:I

    goto :goto_0

    .line 1360
    :cond_2
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilIntBuffer_:[I

    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    aget v3, v3, v4

    iput v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_toInsert_:I

    .line 1361
    sget-object v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->getInverseGapPositions(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V

    .line 1363
    iget-object v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    const/16 v3, 0xf

    .line 1367
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    iget v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    invoke-static {v5, v6, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->mergeCE(III)I

    move-result v5

    aput v5, v4, v2

    .line 1369
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    iget v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    invoke-static {v5, v6, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->mergeCE(III)I

    move-result v5

    aput v5, v4, v1

    .line 1371
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    iget v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    const/4 v7, 0x2

    invoke-static {v5, v6, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->mergeCE(III)I

    move-result v5

    aput v5, v4, v7

    :goto_2
    if-eqz v0, :cond_c

    .line 1374
    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ge v4, v3, :cond_8

    .line 1377
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v3, v3, v4

    const/4 v5, -0x1

    if-ne v3, v5, :cond_5

    move v3, v4

    .line 1378
    :goto_3
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v6, v6, v3

    if-ne v6, v5, :cond_3

    if-lez v3, :cond_3

    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    .line 1381
    :cond_3
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v6, v6, v3

    if-eq v6, v5, :cond_4

    move v13, v3

    goto :goto_4

    .line 1382
    :cond_4
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Internal program error"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    move v13, v4

    :goto_4
    if-ne v4, v7, :cond_6

    .line 1387
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    mul-int/lit8 v6, v13, 0x3

    aget v5, v5, v6

    aput v5, v3, v2

    .line 1388
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    add-int/2addr v6, v1

    aget v5, v5, v6

    aput v5, v3, v1

    .line 1389
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v9, v5, v7

    iget-object v10, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    iget-object v11, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    move-object v8, p0

    move-object v12, v0

    invoke-direct/range {v8 .. v13}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;[I[ILcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v7

    goto :goto_5

    :cond_6
    if-ne v4, v1, :cond_7

    .line 1395
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    mul-int/lit8 v6, v13, 0x3

    aget v5, v5, v6

    aput v5, v3, v2

    .line 1396
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v9, v5, v1

    iget-object v10, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    iget-object v11, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    move-object v8, p0

    move-object v12, v0

    invoke-direct/range {v8 .. v13}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;[I[ILcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v1

    .line 1400
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v7

    invoke-direct {p0, v5, v0, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v7

    goto :goto_5

    .line 1405
    :cond_7
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v9, v5, v2

    iget-object v10, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    iget-object v11, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    move-object v8, p0

    move-object v12, v0

    invoke-direct/range {v8 .. v13}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;[I[ILcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v2

    .line 1409
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v1

    invoke-direct {p0, v5, v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v1

    .line 1412
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v7

    invoke-direct {p0, v5, v0, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v3, v7

    :goto_5
    move v3, v4

    goto :goto_6

    .line 1417
    :cond_8
    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ne v4, v7, :cond_9

    .line 1418
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v7

    invoke-direct {p0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getNextGenerated(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v5

    aput v5, v4, v7

    goto :goto_6

    .line 1419
    :cond_9
    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ne v4, v1, :cond_a

    .line 1420
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v1

    invoke-direct {p0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getNextGenerated(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v5

    aput v5, v4, v1

    .line 1421
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v7

    invoke-direct {p0, v5, v0, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v4, v7

    goto :goto_6

    .line 1424
    :cond_a
    iget v4, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-nez v4, :cond_b

    .line 1425
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v2

    invoke-direct {p0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getNextGenerated(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I

    move-result v5

    aput v5, v4, v2

    .line 1426
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v1

    invoke-direct {p0, v5, v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v4, v1

    .line 1429
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilGens_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;

    aget-object v5, v5, v7

    invoke-direct {p0, v5, v0, v7}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getSimpleCEGenerator(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;Lcom/ibm/icu/text/CollationRuleParser$Token;I)I

    move-result v5

    aput v5, v4, v7

    .line 1434
    :cond_b
    :goto_6
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilCEBuffer_:[I

    invoke-direct {p0, v4, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->doCE([ILcom/ibm/icu/text/CollationRuleParser$Token;)V

    .line 1435
    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto/16 :goto_2

    :cond_c
    return-void
.end method

.method private static final insertContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I
    .locals 4

    const v0, 0xffffff

    and-int/2addr p1, v0

    .line 2770
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2772
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAContractionElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    .line 2773
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :cond_0
    const/4 v1, 0x0

    .line 2778
    :goto_0
    iget-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    if-ge v2, p2, :cond_1

    iget-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2782
    :cond_1
    iget-object v2, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, p3}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2783
    iget-object p3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1, p2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 2785
    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p0

    return p0
.end method

.method private static final isContraction(I)Z
    .locals 1

    .line 2404
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final isContractionTableElement(I)Z
    .locals 2

    .line 2636
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result p0

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final isJamo(C)Z
    .locals 1

    const/16 v0, 0x1100

    if-lt p0, v0, :cond_0

    const/16 v0, 0x1112

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x1175

    if-lt p0, v0, :cond_1

    const/16 v0, 0x1161

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x11a8

    if-lt p0, v0, :cond_3

    const/16 v0, 0x11c2

    if-gt p0, v0, :cond_3

    :cond_2
    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final isPrefix(I)Z
    .locals 1

    .line 2415
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result p0

    const/16 v0, 0xb

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final isSpecial(I)Z
    .locals 1

    const/high16 v0, -0x10000000

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isTailored(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I[CI)Z
    .locals 4

    .line 3528
    :goto_0
    aget-char v0, p2, p3

    const/high16 v1, -0x10000000

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 3529
    aget-char v0, p2, p3

    invoke-static {p0, p1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->findCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I

    move-result p1

    if-ne p1, v1, :cond_0

    return v3

    .line 3533
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 3538
    :cond_2
    invoke-static {p0, p1, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    move-result p0

    if-eq p0, v1, :cond_3

    return v2

    :cond_3
    return v3
.end method

.method private static final lengthOfWeight(I)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr v0, p0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0xffff

    and-int/2addr v0, p0

    if-nez v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x4

    return p0
.end method

.method private static final lengthenRange([Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;III)I
    .locals 4

    .line 3241
    aget-object v0, p0, p1

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    add-int/lit8 v0, v0, 0x1

    .line 3242
    aget-object v1, p0, p1

    aget-object v2, p0, p1

    iget v2, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    const/4 v3, 0x4

    invoke-static {v2, v0, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightTrail(III)I

    move-result v2

    iput v2, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3244
    aget-object v1, p0, p1

    aget-object v2, p0, p1

    iget v2, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    invoke-static {v2, v0, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setWeightTrail(III)I

    move-result p2

    iput p2, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    .line 3246
    aget-object p2, p0, p1

    iget v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    mul-int v1, v1, p3

    iput v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count2_:I

    .line 3247
    aget-object p0, p0, p1

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    return v0
.end method

.method private static mergeCE(III)I
    .locals 2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const v1, 0xff00

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    const/high16 v1, -0x10000

    goto :goto_0

    :cond_1
    const/16 v1, 0xff

    :goto_0
    and-int/2addr p0, v1

    and-int/2addr p1, v1

    if-eqz p2, :cond_3

    if-eq p2, v0, :cond_2

    shl-int/lit8 p0, p0, 0x18

    shl-int/lit8 p1, p1, 0x10

    :goto_1
    or-int/2addr p0, p1

    return p0

    :cond_2
    shl-int/lit8 p0, p0, 0x10

    shl-int/lit8 p1, p1, 0x8

    goto :goto_1

    :cond_3
    ushr-int/lit8 p1, p1, 0x10

    goto :goto_1
.end method

.method private static nextWeight(Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;)I
    .locals 7

    .line 2995
    iget v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    if-lez v0, :cond_2

    .line 2997
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    .line 2999
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v2, v2, v1

    iget v2, v2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    .line 3000
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v3, v3, v1

    iget v3, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_end_:I

    if-ne v2, v3, :cond_0

    .line 3003
    iget v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    .line 3004
    iget v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    if-lez v3, :cond_1

    .line 3005
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    iget v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_rangesLength_:I

    invoke-static {v3, v4, v5, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3008
    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p0, p0, v1

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_count_:I

    goto :goto_0

    .line 3013
    :cond_0
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object v3, v3, v1

    iget-object p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CEGenerator;->m_ranges_:[Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;

    aget-object p0, p0, v1

    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_length2_:I

    invoke-static {v2, p0, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->incWeight(III)I

    move-result p0

    iput p0, v3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$WeightRange;->m_start_:I

    :cond_1
    :goto_0
    return v2

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I
    .locals 6

    .line 2569
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v1

    const v1, 0xffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 2570
    invoke-static {p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCETag(I)I

    move-result v0

    iget v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    if-ne v0, v3, :cond_0

    .line 2572
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {p0, p2, v2, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->changeContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2574
    iget p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    invoke-static {p0, p2, v1, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->changeContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    return p2

    .line 2580
    :cond_0
    iget p0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    return p0

    .line 2589
    :cond_1
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 2590
    invoke-static {p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v0

    const/high16 v4, -0x10000000

    if-nez v0, :cond_2

    const v0, 0xffffff

    .line 2592
    invoke-static {p0, v0, v2, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    move-result v0

    .line 2594
    invoke-static {p0, p1, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v2

    .line 2595
    iget-object v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v5, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {p0, v0, v4, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2597
    invoke-static {p0, v0, v1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2599
    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    invoke-static {p0, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p2

    goto :goto_0

    .line 2607
    :cond_2
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {p0, p2, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->findCP(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IC)I

    move-result v0

    if-lez v0, :cond_3

    .line 2611
    invoke-static {p0, p2, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;II)I

    move-result v1

    .line 2612
    invoke-static {p0, p1, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v1

    .line 2613
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {p0, p2, v0, v2, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IICI)I

    goto :goto_0

    .line 2618
    :cond_3
    invoke-static {p0, p1, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;I)I

    move-result v0

    .line 2620
    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {p0, p2, v1, v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->insertContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;ICI)I

    .line 2624
    :goto_0
    iget p0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr p0, v3

    iput p0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    return p2
.end method

.method private processUCACompleteIgnorables(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V
    .locals 7

    .line 4224
    new-instance v0, Lcom/ibm/icu/impl/TrieIterator;

    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/TrieIterator;-><init>(Lcom/ibm/icu/impl/Trie;)V

    .line 4226
    new-instance v1, Lcom/ibm/icu/util/RangeValueIterator$Element;

    invoke-direct {v1}, Lcom/ibm/icu/util/RangeValueIterator$Element;-><init>()V

    .line 4227
    :cond_0
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/TrieIterator;->next(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 4228
    iget v2, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->start:I

    .line 4229
    iget v3, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->limit:I

    .line 4230
    iget v4, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->value:I

    if-nez v4, :cond_0

    :goto_0
    if-ge v2, v3, :cond_0

    .line 4232
    iget-object v4, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v4, v2}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v4

    const/high16 v5, -0x10000000

    if-ne v4, v5, :cond_1

    .line 4234
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v5, 0x0

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 4235
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-static {v2}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 4236
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v6, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 4237
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v5, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 4238
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    const/4 v6, 0x1

    iput v6, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 4239
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aput v5, v4, v5

    .line 4240
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, p1, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final setAttributes(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/CollationRuleParser$OptionSet;)V
    .locals 1

    const/4 v0, 0x1

    .line 3640
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 3641
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_caseFirst_:I

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 3642
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_decomposition_:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 3643
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isAlternateHandlingShifted_:Z

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setAlternateHandlingShifted(Z)V

    .line 3645
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isCaseLevel_:Z

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setCaseLevel(Z)V

    .line 3646
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isFrenchCollation_:Z

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setFrenchCollation(Z)V

    .line 3647
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isHiragana4_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    .line 3648
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_strength_:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setStrength(I)V

    .line 3649
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_variableTopValue_:I

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    .line 3650
    iget-object p1, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    const/4 p1, 0x0

    .line 3651
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    return-void
.end method

.method private static final setContraction(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;IICI)I
    .locals 3

    const v0, 0xffffff

    and-int/2addr p1, v0

    .line 2742
    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->getBasicContractionTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2744
    invoke-static {p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAContractionElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;

    move-result-object v0

    .line 2745
    iget-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_elements_:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 2748
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_CEs_:Ljava/util/List;

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p4}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v1, p2, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2749
    iget-object p4, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BasicContractionTable;->m_codePoints_:Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2750
    iget p0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_currentTag_:I

    invoke-static {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->constructSpecialCE(II)I

    move-result p0

    return p0
.end method

.method private setMapCE(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V
    .locals 6

    .line 4086
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    const/4 v1, 0x0

    .line 4087
    iput v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 4089
    iget v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-ne v2, v4, :cond_0

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v3

    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v3

    const v4, 0xffff3f

    and-int/2addr v2, v4

    if-nez v2, :cond_0

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v1

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v2, v2, 0xff

    const/4 v4, 0x5

    if-ne v2, v4, :cond_0

    iget-object v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v4, :cond_0

    const/high16 p1, -0x4000000

    .line 4104
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x8

    const v1, 0xffff00

    and-int/2addr v0, v1

    or-int/2addr p1, v0

    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v0, v0, v3

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    or-int/2addr p1, v0

    iput p1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    goto :goto_2

    :cond_0
    const/high16 v2, -0xf000000

    .line 4114
    iget-object v4, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v4, v4, v1

    invoke-static {v0, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    const v5, 0xfffff0

    and-int/2addr v4, v5

    or-int/2addr v2, v4

    const/4 v4, 0x1

    .line 4119
    :goto_0
    iget v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    if-ge v4, v5, :cond_1

    .line 4120
    iget-object v5, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    aget v5, v5, v4

    invoke-static {v0, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 4122
    :cond_1
    iget v4, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    const/16 v5, 0xf

    if-gt v4, v5, :cond_2

    .line 4123
    iget v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    or-int/2addr v2, v0

    goto :goto_1

    .line 4125
    :cond_2
    invoke-static {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addExpansion(Ljava/util/List;I)I

    .line 4127
    :goto_1
    iput v2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 4128
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    sub-int/2addr v1, v3

    aget v0, v0, v1

    iget p2, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    int-to-byte p2, p2

    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    invoke-static {v0, p2, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I

    :goto_2
    return-void
.end method

.method private static setMaxExpansion(IBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)I
    .locals 11

    .line 2193
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v1, p0

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-lez v0, :cond_3

    :goto_0
    add-int/lit8 v7, v0, -0x1

    if-ge v6, v7, :cond_1

    add-int v7, v6, v0

    shr-int/lit8 v7, v7, 0x1

    .line 2203
    iget-object v8, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-long v8, v8

    and-long/2addr v8, v3

    cmp-long v10, v1, v8

    if-gez v10, :cond_0

    move v0, v7

    goto :goto_0

    :cond_0
    move v6, v7

    goto :goto_0

    .line 2213
    :cond_1
    iget-object v0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p0, :cond_2

    move v0, v6

    goto :goto_2

    :cond_2
    move v0, v6

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    const/4 v6, -0x1

    :goto_2
    if-le v6, v5, :cond_4

    .line 2220
    iget-object p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_expansionCESize_:Ljava/util/List;

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    .line 2221
    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    if-ge p0, p1, :cond_5

    .line 2222
    iget-object p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_expansionCESize_:Ljava/util/List;

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    invoke-interface {p0, v6, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 2228
    :cond_4
    iget-object v1, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    add-int/lit8 v0, v0, 0x1

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p0}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v1, v0, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2229
    iget-object p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_expansionCESize_:Ljava/util/List;

    new-instance v1, Ljava/lang/Byte;

    invoke-direct {v1, p1}, Ljava/lang/Byte;-><init>(B)V

    invoke-interface {p0, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2231
    :cond_5
    :goto_3
    iget-object p0, p2, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method private static setMaxJamoExpansion(CIBLcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;)I
    .locals 1

    const/16 v0, 0x1100

    if-lt p0, v0, :cond_1

    const/16 v0, 0x1112

    if-gt p0, v0, :cond_1

    .line 2255
    iget-byte p0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    if-ge p0, p2, :cond_0

    .line 2256
    iput-byte p2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    .line 2258
    :cond_0
    iget-object p0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0

    :cond_1
    const/16 v0, 0x1161

    if-lt p0, v0, :cond_2

    const/16 v0, 0x1175

    if-gt p0, v0, :cond_2

    .line 2263
    iget-byte v0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    if-ge v0, p2, :cond_2

    .line 2264
    iput-byte p2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    :cond_2
    const/16 v0, 0x11a8

    if-lt p0, v0, :cond_3

    const/16 v0, 0x11c2

    if-gt p0, v0, :cond_3

    const/4 p0, 0x0

    .line 2271
    iget-byte v0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    if-ge v0, p2, :cond_4

    .line 2272
    iput-byte p2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    .line 2276
    :cond_4
    :goto_0
    iget-object p2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :cond_5
    if-lez p2, :cond_6

    add-int/lit8 p2, p2, -0x1

    .line 2279
    iget-object v0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_5

    .line 2280
    iget-object p0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0

    .line 2283
    :cond_6
    iget-object p2, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2284
    iget-object p1, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    if-eqz p0, :cond_7

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_7
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2286
    iget-object p0, p3, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method private static final setWeightByte(III)I
    .locals 2

    shl-int/lit8 p1, p1, 0x3

    const/16 v0, 0x20

    if-ge p1, v0, :cond_0

    const/4 v1, -0x1

    ushr-int/2addr v1, p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sub-int/2addr v0, p1

    const/16 p1, -0x100

    shl-int/2addr p1, v0

    or-int/2addr p1, v1

    and-int/2addr p0, p1

    shl-int p1, p2, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static final setWeightTrail(III)I
    .locals 1

    rsub-int/lit8 p1, p1, 0x4

    shl-int/lit8 p1, p1, 0x3

    const/16 v0, -0x100

    shl-int/2addr v0, p1

    and-int/2addr p0, v0

    shl-int p1, p2, p1

    or-int/2addr p0, p1

    return p0
.end method

.method private static final toLargeKana(C)C
    .locals 1

    const/16 v0, 0x3042

    if-ge v0, p0, :cond_0

    const/16 v0, 0x30ef

    if-ge p0, v0, :cond_0

    add-int/lit16 v0, p0, -0x3000

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const/16 p0, 0x30b1

    goto :goto_0

    :sswitch_1
    const/16 p0, 0x30ab

    goto :goto_0

    :sswitch_2
    add-int/lit8 p0, p0, 0x1

    int-to-char p0, p0

    :cond_0
    :goto_0
    return p0

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_2
        0x43 -> :sswitch_2
        0x45 -> :sswitch_2
        0x47 -> :sswitch_2
        0x49 -> :sswitch_2
        0x63 -> :sswitch_2
        0x83 -> :sswitch_2
        0x85 -> :sswitch_2
        0x8e -> :sswitch_2
        0xa1 -> :sswitch_2
        0xa3 -> :sswitch_2
        0xa5 -> :sswitch_2
        0xa7 -> :sswitch_2
        0xa9 -> :sswitch_2
        0xc3 -> :sswitch_2
        0xe3 -> :sswitch_2
        0xe5 -> :sswitch_2
        0xee -> :sswitch_2
        0xf5 -> :sswitch_1
        0xf6 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final toSmallKana(C)C
    .locals 1

    const/16 v0, 0x3042

    if-ge v0, p0, :cond_0

    const/16 v0, 0x30ef

    if-ge p0, v0, :cond_0

    add-int/lit16 v0, p0, -0x3000

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const/16 p0, 0x30f6

    goto :goto_0

    :sswitch_1
    const/16 p0, 0x30f5

    goto :goto_0

    :sswitch_2
    add-int/lit8 p0, p0, -0x1

    int-to-char p0, p0

    :cond_0
    :goto_0
    return p0

    :sswitch_data_0
    .sparse-switch
        0x42 -> :sswitch_2
        0x44 -> :sswitch_2
        0x46 -> :sswitch_2
        0x48 -> :sswitch_2
        0x4a -> :sswitch_2
        0x64 -> :sswitch_2
        0x84 -> :sswitch_2
        0x86 -> :sswitch_2
        0x8f -> :sswitch_2
        0xa2 -> :sswitch_2
        0xa4 -> :sswitch_2
        0xa6 -> :sswitch_2
        0xa8 -> :sswitch_2
        0xaa -> :sswitch_2
        0xab -> :sswitch_1
        0xb1 -> :sswitch_0
        0xc4 -> :sswitch_2
        0xe4 -> :sswitch_2
        0xe6 -> :sswitch_2
        0xef -> :sswitch_2
    .end sparse-switch
.end method

.method private static final truncateWeight(II)I
    .locals 1

    rsub-int/lit8 p1, p1, 0x4

    shl-int/lit8 p1, p1, 0x3

    const/4 v0, -0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    return p0
.end method

.method private final unsafeCPAddCCNZ(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V
    .locals 11

    .line 3803
    sget-boolean v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->buildCMTabFlag:Z

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/16 v4, 0x100

    new-array v5, v4, [I

    if-eqz v0, :cond_1

    const/high16 v1, 0x10000

    new-array v1, v1, [C

    :cond_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    const v8, 0xffff

    if-ge v6, v8, :cond_4

    .line 3812
    iget-object v8, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v8, v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v8

    if-ge v8, v4, :cond_2

    .line 3813
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v9

    if-eqz v9, :cond_3

    if-eqz v8, :cond_3

    .line 3816
    :cond_2
    iget-object v9, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    invoke-static {v9, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    if-eqz v0, :cond_3

    if-eqz v8, :cond_3

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v9, v8, 0x8

    .line 3819
    aget v10, v5, v8

    add-int/2addr v9, v10

    .line 3820
    aput-char v6, v1, v9

    .line 3821
    aget v9, v5, v8

    add-int/2addr v9, v2

    aput v9, v5, v8

    add-int/lit8 v7, v7, 0x1

    :cond_3
    add-int/lit8 v6, v6, 0x1

    int-to-char v6, v6

    goto :goto_1

    .line 3827
    :cond_4
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    if-eqz v2, :cond_5

    .line 3828
    iget-object v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v2

    .line 3829
    :goto_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 3830
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 3838
    iget-object v4, v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-static {v4, v3}, Lcom/ibm/icu/text/Normalizer;->compose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    .line 3839
    iget-object v6, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v6, v4}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->unsafeCPSet([BC)V

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    .line 3844
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;-><init>()V

    iput-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    .line 3845
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    invoke-virtual {p1, v1, v7, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;->generate([CI[I)V

    :cond_6
    return-void
.end method

.method private static final unsafeCPSet([BC)V
    .locals 3

    const/16 v0, 0x2100

    if-lt p1, v0, :cond_1

    const v0, 0xd800

    if-lt p1, v0, :cond_0

    const v0, 0xf8ff

    if-gt p1, v0, :cond_0

    return-void

    :cond_0
    and-int/lit16 p1, p1, 0x1fff

    add-int/lit16 p1, p1, 0x100

    :cond_1
    shr-int/lit8 v0, p1, 0x3

    .line 2482
    aget-byte v1, p0, v0

    const/4 v2, 0x1

    and-int/lit8 p1, p1, 0x7

    shl-int p1, v2, p1

    or-int/2addr p1, v1

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void
.end method


# virtual methods
.method assembleTailoringTable(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 520
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-ge v1, v2, :cond_1

    .line 524
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v2, :cond_0

    .line 529
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    aget-object v2, v2, v1

    invoke-direct {p0, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->initBuffers(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 533
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v1, :cond_5

    .line 535
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CE_:[I

    aget v2, v2, v0

    ushr-int/lit8 v2, v2, 0x10

    iput v2, v1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_variableTopValue_:I

    .line 537
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-ne v1, v2, :cond_2

    .line 540
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v2, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 542
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-ne v1, v2, :cond_3

    .line 544
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v2, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 546
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v1, :cond_4

    .line 547
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v2, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 549
    :cond_4
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v1, :cond_5

    .line 550
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v2, v2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v2, v1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 554
    :cond_5
    new-instance v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;-><init>(Lcom/ibm/icu/text/CollationRuleParser;)V

    const/4 v2, 0x0

    .line 559
    :goto_1
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-ge v2, v3, :cond_6

    .line 563
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    aget-object v3, v3, v2

    invoke-direct {p0, v1, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->createElements(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 566
    :cond_6
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-virtual {v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->clear()V

    .line 567
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0xff

    .line 570
    invoke-direct {p0, v1, v0, v3}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->copyRangeFromUCA(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;II)V

    .line 573
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v3, v3, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v3, :cond_7

    const/4 v3, 0x0

    .line 575
    :goto_2
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v4}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 576
    iget-object v4, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v4, v3}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v4

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v5

    invoke-direct {p0, v1, v4, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->copyRangeFromUCA(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 582
    :cond_7
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONTRACTIONS_:[C

    const/4 v4, 0x0

    .line 584
    :goto_3
    aget-char v5, v3, v4

    if-eqz v5, :cond_15

    .line 586
    iget-object v5, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    aget-char v6, v3, v4

    invoke-virtual {v5, v6}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v5

    const/high16 v6, -0x10000000

    if-eq v5, v6, :cond_13

    .line 590
    invoke-static {v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isContractionTableElement(I)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_8

    .line 591
    iget-object v6, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    add-int/lit8 v8, v4, 0x1

    invoke-static {v6, v5, v3, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isTailored(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;I[CI)Z

    move-result v6

    if-ne v6, v7, :cond_8

    const/4 v6, 0x0

    goto :goto_4

    :cond_8
    const/4 v6, 0x1

    :goto_4
    const/4 v8, 0x0

    if-nez v6, :cond_a

    .line 596
    invoke-static {v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->isPrefix(I)Z

    move-result v5

    if-eqz v5, :cond_a

    add-int/lit8 v5, v4, 0x1

    aget-char v5, v3, v5

    if-nez v5, :cond_a

    .line 601
    new-instance v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;-><init>()V

    .line 602
    iget-object v9, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v9, v9, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v9, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 603
    iput v0, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 604
    aget-char v9, v3, v4

    invoke-static {v9}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    add-int/lit8 v9, v4, 0x2

    .line 605
    aget-char v10, v3, v9

    invoke-static {v10}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 606
    iput v0, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 607
    iget-object v10, v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    if-eqz v5, :cond_9

    .line 608
    iget-object v10, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v10

    aget-char v9, v3, v9

    if-eq v10, v9, :cond_b

    :cond_9
    const/4 v6, 0x1

    goto :goto_5

    :cond_a
    move-object v5, v8

    .line 613
    :cond_b
    :goto_5
    iget-object v9, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v9, v9, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v9, :cond_c

    iget-object v9, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v9, v9, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    aget-char v10, v3, v4

    invoke-virtual {v9, v10}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v9

    if-eqz v9, :cond_c

    const/4 v6, 0x0

    :cond_c
    if-ne v6, v7, :cond_14

    add-int/lit8 v6, v4, 0x1

    .line 620
    aget-char v7, v3, v6

    const/4 v9, -0x1

    if-eqz v7, :cond_e

    .line 621
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v0, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 622
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput-object v8, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 623
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v7, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v7, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 624
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    invoke-virtual {v2, v0, v5}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 625
    aget-char v5, v3, v4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 626
    aget-char v5, v3, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v4, 0x2

    .line 627
    aget-char v6, v3, v5

    if-eqz v6, :cond_d

    .line 628
    aget-char v5, v3, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 630
    :cond_d
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 631
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v0, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 632
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    goto :goto_9

    .line 635
    :cond_e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    invoke-virtual {v2, v0, v6}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 636
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    aget-char v7, v3, v4

    invoke-static {v7}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 638
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v0, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 639
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    aget-char v7, v3, v4

    invoke-static {v7}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 641
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    add-int/lit8 v7, v4, 0x2

    aget-char v8, v3, v7

    invoke-static {v8}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    if-nez v5, :cond_f

    .line 644
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iput v0, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    goto :goto_6

    .line 646
    :cond_f
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v6, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    iput v6, v5, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 649
    :goto_6
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    const/4 v5, 0x0

    .line 650
    :goto_7
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v6}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v6

    if-eq v6, v9, :cond_10

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 654
    :cond_10
    aget-char v6, v3, v7

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 655
    aget-char v6, v3, v4

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 656
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    :goto_8
    add-int/lit8 v6, v5, -0x1

    if-lez v5, :cond_11

    .line 660
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v5}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    if-eq v5, v9, :cond_11

    move v5, v6

    goto :goto_8

    .line 666
    :cond_11
    :goto_9
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v5}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    if-eq v5, v9, :cond_12

    .line 668
    iget-object v6, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iget-object v7, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    iget v8, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    add-int/lit8 v10, v8, 0x1

    iput v10, v7, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    aput v5, v6, v8

    goto :goto_9

    .line 673
    :cond_12
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_utilElement_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    invoke-direct {p0, v1, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->addAnElement(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)I

    goto :goto_a

    .line 675
    :cond_13
    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v5, :cond_14

    iget-object v5, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v5, v5, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    aget-char v6, v3, v4

    invoke-virtual {v5, v6}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 677
    aget-char v5, v3, v4

    aget-char v6, v3, v4

    invoke-direct {p0, v1, v5, v6}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->copyRangeFromUCA(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;II)V

    :cond_14
    :goto_a
    add-int/lit8 v4, v4, 0x3

    goto/16 :goto_3

    .line 684
    :cond_15
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->processUCACompleteIgnorables(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V

    .line 687
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->canonicalClosure(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V

    .line 690
    invoke-direct {p0, v1, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->assembleTable(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-void
.end method

.method setRules(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 448
    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCATables()V

    goto :goto_1

    .line 445
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->assembleTailoringTable(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 451
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->m_parser_:Lcom/ibm/icu/text/CollationRuleParser;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CollationRuleParser;->setDefaultOptionsInCollator(Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-void
.end method
