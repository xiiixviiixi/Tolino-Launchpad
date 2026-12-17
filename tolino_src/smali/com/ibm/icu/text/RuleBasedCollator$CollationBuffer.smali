.class final Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;
.super Ljava/lang/Object;
.source "RuleBasedCollator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/RuleBasedCollator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CollationBuffer"
.end annotation


# instance fields
.field protected m_srcUtilCEBufferSize_:I

.field protected m_srcUtilCEBuffer_:[I

.field protected m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

.field protected m_srcUtilContOffset_:I

.field protected m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

.field protected m_srcUtilOffset_:I

.field protected m_tgtUtilCEBufferSize_:I

.field protected m_tgtUtilCEBuffer_:[I

.field protected m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

.field protected m_tgtUtilContOffset_:I

.field protected m_tgtUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

.field protected m_tgtUtilOffset_:I

.field protected m_utilBytes0_:[B

.field protected m_utilBytes1_:[B

.field protected m_utilBytes2_:[B

.field protected m_utilBytes3_:[B

.field protected m_utilBytes4_:[B

.field protected m_utilBytesCount0_:I

.field protected m_utilBytesCount1_:I

.field protected m_utilBytesCount2_:I

.field protected m_utilBytesCount3_:I

.field protected m_utilBytesCount4_:I

.field protected m_utilCompare0_:Z

.field protected m_utilCompare2_:Z

.field protected m_utilCompare3_:Z

.field protected m_utilCompare4_:Z

.field protected m_utilCompare5_:Z

.field protected m_utilCount2_:I

.field protected m_utilCount3_:I

.field protected m_utilCount4_:I

.field protected m_utilFrenchEnd_:I

.field protected m_utilFrenchStart_:I

.field protected m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

.field final synthetic this$0:Lcom/ibm/icu/text/RuleBasedCollator;


# direct methods
.method private constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 2483
    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->this$0:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2484
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->initBuffers()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V
    .locals 0

    .line 2421
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-void
.end method


# virtual methods
.method protected final initBuffers()V
    .locals 3

    .line 2491
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->resetBuffers()V

    .line 2492
    new-instance v0, Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-direct {v0}, Lcom/ibm/icu/impl/StringUCharacterIterator;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    .line 2493
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->this$0:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/UCharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    .line 2494
    new-instance v0, Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-direct {v0}, Lcom/ibm/icu/impl/StringUCharacterIterator;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    .line 2495
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->this$0:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/UCharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 2496
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 2497
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    const/16 v0, 0x80

    new-array v1, v0, [B

    .line 2498
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    new-array v1, v0, [B

    .line 2499
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    new-array v0, v0, [B

    .line 2500
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    const/16 v0, 0x200

    new-array v1, v0, [I

    .line 2501
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    new-array v0, v0, [I

    .line 2502
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    return-void
.end method

.method protected final resetBuffers()V
    .locals 1

    const/4 v0, 0x0

    .line 2506
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    .line 2508
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    .line 2509
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    .line 2510
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    .line 2511
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    .line 2513
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    .line 2514
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 2515
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    .line 2516
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 2517
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 2520
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    .line 2521
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    .line 2522
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    .line 2524
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    .line 2525
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchEnd_:I

    .line 2527
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilContOffset_:I

    .line 2528
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilContOffset_:I

    .line 2530
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    .line 2531
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilOffset_:I

    return-void
.end method
