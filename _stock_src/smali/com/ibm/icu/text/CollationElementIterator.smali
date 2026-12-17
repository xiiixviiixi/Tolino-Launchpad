.class public final Lcom/ibm/icu/text/CollationElementIterator;
.super Ljava/lang/Object;
.source "CollationElementIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/CollationElementIterator$Backup;
    }
.end annotation


# static fields
.field private static final CE_BUFFER_INIT_SIZE_:I = 0x200

.field private static final CE_BYTE_COMMON_:I = 0x5

.field private static final CE_CHARSET_TAG_:I = 0x4

.field private static final CE_CJK_IMPLICIT_TAG_:I = 0x9

.field private static final CE_CONTRACTION_:I = -0xe000000

.field static final CE_CONTRACTION_TAG_:I = 0x2

.field static final CE_DIGIT_TAG_:I = 0xd

.field static final CE_EXPANSION_TAG_:I = 0x1

.field private static final CE_HANGUL_SYLLABLE_TAG_:I = 0x6

.field private static final CE_IMPLICIT_TAG_:I = 0xa

.field private static final CE_LEAD_SURROGATE_TAG_:I = 0x7

.field private static final CE_LONG_PRIMARY_TAG_:I = 0xc

.field static final CE_NOT_FOUND_:I = -0x10000000

.field private static final CE_NOT_FOUND_TAG_:I = 0x0

.field static final CE_SPEC_PROC_TAG_:I = 0xb

.field private static final CE_TRAIL_SURROGATE_TAG_:I = 0x8

.field private static final DEBUG:Z

.field private static final FULL_ZERO_COMBINING_CLASS_FAST_LIMIT_:I = 0xc0

.field private static final HANGUL_LBASE_:I = 0x1100

.field private static final HANGUL_SBASE_:I = 0xac00

.field private static final HANGUL_TBASE_:I = 0x11a7

.field private static final HANGUL_TCOUNT_:I = 0x1c

.field private static final HANGUL_VBASE_:I = 0x1161

.field private static final HANGUL_VCOUNT_:I = 0x15

.field public static final IGNORABLE:I = 0x0

.field private static final LAST_BYTE_MASK_:I = 0xff

.field private static final LEAD_ZERO_COMBINING_CLASS_FAST_LIMIT_:I = 0x300

.field public static final NULLORDER:I = -0x1

.field private static final SECOND_LAST_BYTE_SHIFT_:I = 0x8

.field private static final m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;


# instance fields
.field m_CEBufferOffset_:I

.field m_CEBufferSize_:I

.field private m_CEBuffer_:[I

.field private m_FCDLimit_:I

.field m_FCDStart_:I

.field private m_bufferOffset_:I

.field private m_buffer_:Ljava/lang/StringBuilder;

.field private m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

.field m_isCodePointHiragana_:Z

.field private m_isForwards_:Z

.field private m_n2Buffer_:Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

.field private m_source_:Lcom/ibm/icu/text/UCharacterIterator;

.field private m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

.field private m_unnormalized_:Ljava/lang/StringBuilder;

.field private m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

.field private m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

.field private m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

.field private m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

.field private m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

.field private m_utilStringBuffer_:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 868
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v0

    iget-object v0, v0, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    sput-object v0, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    const-string v0, "collator"

    .line 956
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUDebug;->enabled(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/ibm/icu/text/CollationElementIterator;->DEBUG:Z

    return-void
.end method

.method private constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 1

    .line 593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    .line 595
    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    const/16 v0, 0x200

    new-array v0, v0, [I

    .line 596
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    .line 598
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationElementIterator$Backup;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    .line 599
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result p1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    .line 600
    sget-object p1, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCDTrie()Lcom/ibm/icu/impl/Trie2_16;

    :cond_0
    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/text/UCharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 656
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 657
    new-instance p2, Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-direct {p2}, Lcom/ibm/icu/impl/StringUCharacterIterator;-><init>()V

    iput-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    .line 658
    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 659
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 660
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 617
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 618
    new-instance p2, Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-direct {p2, p1}, Lcom/ibm/icu/impl/StringUCharacterIterator;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iput-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 619
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method constructor <init>(Ljava/text/CharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 636
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 637
    new-instance p2, Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-direct {p2}, Lcom/ibm/icu/impl/StringUCharacterIterator;-><init>()V

    iput-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    .line 638
    new-instance p2, Lcom/ibm/icu/impl/CharacterIteratorWrapper;

    invoke-direct {p2, p1}, Lcom/ibm/icu/impl/CharacterIteratorWrapper;-><init>(Ljava/text/CharacterIterator;)V

    iput-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 639
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method private FCDCheck(II)Z
    .locals 5

    add-int/lit8 v0, p2, -0x1

    .line 1072
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    .line 1073
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 1075
    sget-object p2, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    int-to-char p1, p1

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 1076
    invoke-static {p1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1077
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p2}, Lcom/ibm/icu/text/UCharacterIterator;->next()I

    move-result p2

    if-gez p2, :cond_0

    :goto_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_0
    int-to-char p2, p2

    .line 1080
    invoke-static {p2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1081
    sget-object v1, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-static {p1, p2}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result p2

    goto :goto_1

    .line 1083
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/UCharacterIterator;->moveIndex(I)I

    goto :goto_0

    :cond_2
    :goto_1
    and-int/lit16 p1, p2, 0xff

    const/4 p2, 0x1

    if-nez p1, :cond_3

    .line 1091
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    const/4 v1, 0x1

    .line 1096
    :goto_2
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v2}, Lcom/ibm/icu/text/UCharacterIterator;->nextCodePoint()I

    move-result v2

    if-gez v2, :cond_4

    .line 1098
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    goto :goto_3

    .line 1102
    :cond_4
    sget-object v3, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v3, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v3

    shr-int/lit8 v4, v3, 0x8

    if-nez v4, :cond_5

    .line 1106
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    sub-int/2addr p1, v0

    .line 1117
    :goto_3
    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 1118
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    add-int/2addr v0, p2

    invoke-virtual {p1, v0}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    return v1

    :cond_5
    if-ge v4, p1, :cond_6

    const/4 v1, 0x0

    :cond_6
    and-int/lit16 p1, v3, 0xff

    goto :goto_2
.end method

.method private FCDCheckBackwards(II)Z
    .locals 4

    add-int/lit8 v0, p2, 0x1

    .line 1212
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 1213
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    int-to-char v0, p1

    .line 1214
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    .line 1215
    sget-object p1, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result p1

    goto :goto_1

    .line 1218
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1219
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->previous()I

    move-result p1

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    int-to-char p1, p1

    .line 1222
    invoke-static {p1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1223
    invoke-static {p1, v0}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result p1

    .line 1224
    sget-object v0, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result p1

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 1227
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1, v3}, Lcom/ibm/icu/text/UCharacterIterator;->moveIndex(I)I

    :cond_3
    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_8

    :goto_2
    shr-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_7

    .line 1238
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p2}, Lcom/ibm/icu/text/UCharacterIterator;->previousCodePoint()I

    move-result p2

    if-gez p2, :cond_4

    goto :goto_4

    .line 1242
    :cond_4
    sget-object v0, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v0

    and-int/lit16 v1, v0, 0xff

    if-ge p1, v1, :cond_5

    const/4 v3, 0x0

    goto :goto_3

    :cond_5
    if-nez v0, :cond_6

    .line 1247
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    invoke-static {p2}, Ljava/lang/Character;->charCount(I)I

    move-result p2

    add-int/2addr p2, p1

    goto :goto_5

    :cond_6
    :goto_3
    move p1, v0

    goto :goto_2

    .line 1239
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p2

    .line 1255
    :cond_8
    :goto_5
    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    .line 1256
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    iget p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    return v3
.end method

.method private backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V
    .locals 2

    .line 982
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    iput v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_offset_:I

    .line 983
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    iput v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_FCDLimit_:I

    .line 984
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    iput v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_FCDStart_:I

    .line 985
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    iput-boolean v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_isCodePointHiragana_:Z

    .line 986
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    iput v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_bufferOffset_:I

    .line 987
    iget-object v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_buffer_:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 988
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-ltz v0, :cond_0

    .line 989
    iget-object p1, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_buffer_:Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuffer;

    :cond_0
    return-void
.end method

.method private currentChar()I
    .locals 2

    .line 1515
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-gez v0, :cond_0

    .line 1516
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->previousCodePoint()I

    .line 1517
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->nextCodePoint()I

    move-result v0

    return v0

    .line 1523
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v0

    return v0
.end method

.method private getCombiningClass(I)I
    .locals 2

    const/16 v0, 0x300

    if-lt p1, v0, :cond_0

    .line 1017
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    int-to-char v1, p1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const v0, 0xffff

    if-le p1, v0, :cond_2

    .line 1020
    :cond_1
    sget-object v0, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p2, v0

    .line 1389
    iget p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int/2addr p2, p1

    return p2
.end method

.method private getExpansionCount(I)I
    .locals 0

    and-int/lit8 p1, p1, 0xf

    return p1
.end method

.method private getExpansionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 1

    const v0, 0xfffff0

    and-int/2addr p2, v0

    shr-int/lit8 p2, p2, 0x4

    .line 1377
    iget p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    sub-int/2addr p2, p1

    return p2
.end method

.method private goBackOne()V
    .locals 2

    .line 2783
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 2784
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    goto :goto_0

    .line 2787
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    :goto_0
    return-void
.end method

.method private goForwardOne()V
    .locals 2

    .line 2802
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-gez v0, :cond_0

    .line 2805
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 2809
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    :goto_0
    return-void
.end method

.method private final isBackwardsStart()Z
    .locals 1

    .line 1320
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-nez v0, :cond_2

    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    if-gtz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isContractionTag(I)Z
    .locals 1

    .line 1478
    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private final isEnd()Z
    .locals 4

    .line 1330
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    .line 1331
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-eq v0, v3, :cond_0

    return v2

    .line 1336
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v3}, Lcom/ibm/icu/text/UCharacterIterator;->getLength()I

    move-result v3

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 1339
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getLength()I

    move-result v0

    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v3}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v3

    if-ne v0, v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private isSpecialPrefixTag(I)Z
    .locals 1

    .line 1399
    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result p1

    const/16 v0, 0xb

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private nextChar()I
    .locals 6

    .line 1133
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-gez v0, :cond_4

    .line 1136
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->next()I

    move-result v0

    .line 1150
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v3}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v3

    const/16 v4, 0xc0

    if-lt v0, v4, :cond_3

    .line 1151
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    iget v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-gez v4, :cond_3

    iget v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    if-lt v4, v3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v4, 0x300

    if-ge v0, v4, :cond_2

    .line 1162
    iget-object v5, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v5}, Lcom/ibm/icu/text/UCharacterIterator;->current()I

    move-result v5

    if-eq v5, v2, :cond_1

    if-ge v5, v4, :cond_2

    :cond_1
    return v0

    .line 1171
    :cond_2
    invoke-direct {p0, v0, v3}, Lcom/ibm/icu/text/CollationElementIterator;->FCDCheck(II)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1172
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->normalize()V

    .line 1173
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/4 v1, 0x1

    .line 1174
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    :cond_3
    :goto_0
    return v0

    .line 1140
    :cond_4
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lt v0, v3, :cond_5

    .line 1143
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    invoke-virtual {v0, v3}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 1144
    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 1145
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1146
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v0

    return v0

    .line 1148
    :cond_5
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    return v0
.end method

.method private nextContraction(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 7

    .line 1656
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1657
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v1

    aget v0, v0, v1

    .line 1659
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p2

    .line 1662
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result v1

    const/high16 v2, -0x10000000

    if-eqz v1, :cond_1

    .line 1663
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p1, p1, p2

    if-ne p1, v2, :cond_0

    .line 1668
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    goto/16 :goto_5

    :cond_0
    move v0, p1

    goto/16 :goto_5

    .line 1674
    :cond_1
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v1, v1, p2

    and-int/lit16 v1, v1, 0xff

    .line 1676
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v3, v3, p2

    shr-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    .line 1677
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v4

    int-to-char v4, v4

    add-int/lit8 v5, p2, 0x1

    .line 1679
    :goto_1
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v6, v6, v5

    if-le v4, v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1684
    :cond_2
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v6, v6, v5

    if-ne v4, v6, :cond_3

    .line 1687
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v1, v1, v5

    goto :goto_4

    .line 1698
    :cond_3
    invoke-static {v4}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result v5

    if-nez v5, :cond_5

    .line 1699
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v5

    int-to-char v5, v5

    .line 1700
    invoke-static {v5}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1701
    invoke-static {v4, v5}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result v4

    goto :goto_2

    .line 1703
    :cond_4
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    :cond_5
    :goto_2
    const v5, 0xffff

    if-eqz v1, :cond_b

    .line 1707
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/CollationElementIterator;->getCombiningClass(I)I

    move-result v6

    if-eqz v6, :cond_b

    if-gt v6, v1, :cond_b

    if-eqz v3, :cond_6

    if-eq v6, v1, :cond_b

    :cond_6
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_3

    .line 1720
    :cond_7
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_8

    .line 1722
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    :cond_8
    int-to-char v1, v1

    .line 1725
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->getCombiningClass(I)I

    move-result v1

    if-nez v1, :cond_a

    .line 1726
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    if-le v4, v5, :cond_9

    .line 1728
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    .line 1731
    :cond_9
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v1, v1, p2

    goto :goto_4

    .line 1734
    :cond_a
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->nextDiscontiguous(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v1

    goto :goto_4

    .line 1711
    :cond_b
    :goto_3
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    if-le v4, v5, :cond_c

    .line 1713
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    .line 1715
    :cond_c
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v1, v1, p2

    :goto_4
    if-ne v1, v2, :cond_d

    .line 1741
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    goto :goto_5

    .line 1747
    :cond_d
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->isContractionTag(I)Z

    move-result v3

    if-nez v3, :cond_e

    move v0, v1

    :goto_5
    return v0

    .line 1752
    :cond_e
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v3, v3, p2

    if-eq v3, v2, :cond_10

    .line 1756
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p2, v0, p2

    .line 1757
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1758
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    iget v0, v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_bufferOffset_:I

    if-ltz v0, :cond_f

    .line 1759
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    iget v2, v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_bufferOffset_:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_bufferOffset_:I

    goto :goto_6

    .line 1762
    :cond_f
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    iget v2, v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_offset_:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_offset_:I

    :goto_6
    move v0, p2

    :cond_10
    move p2, v1

    goto/16 :goto_0
.end method

.method private nextDigit(Lcom/ibm/icu/text/RuleBasedCollator;II)I
    .locals 9

    .line 1848
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    if-eqz v0, :cond_11

    .line 1857
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1863
    invoke-static {p3}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result p1

    const/4 p2, 0x0

    const/4 p3, 0x1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1873
    :cond_0
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/4 v5, 0x2

    sub-int/2addr v4, v5

    shl-int/2addr v4, p3

    if-lt v0, v4, :cond_1

    .line 1874
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    shl-int/2addr v6, p3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_1
    const/4 v4, 0x6

    if-nez p1, :cond_2

    if-eqz v1, :cond_7

    :cond_2
    if-eqz p1, :cond_3

    if-nez v1, :cond_3

    const/4 v1, 0x1

    .line 1893
    :cond_3
    rem-int/lit8 v6, v0, 0x2

    if-ne v6, p3, :cond_6

    add-int/2addr v2, p1

    if-nez v2, :cond_4

    if-nez v3, :cond_4

    add-int/lit8 p1, v0, -0x1

    ushr-int/2addr p1, p3

    add-int/lit8 v3, p1, 0x2

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    const/4 v3, 0x0

    .line 1902
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v6, v0, -0x1

    ushr-int/2addr v6, p3

    add-int/2addr v6, v5

    shl-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {p1, v6, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    const/4 v2, 0x0

    goto :goto_1

    :cond_6
    mul-int/lit8 p1, p1, 0xa

    .line 1912
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    ushr-int/lit8 v6, v0, 0x1

    add-int/2addr v6, v5

    shl-int/lit8 v7, p1, 0x1

    add-int/2addr v7, v4

    int-to-char v7, v7

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    move v2, p1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 1919
    :cond_7
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result p1

    if-nez p1, :cond_a

    .line 1920
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1921
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result p1

    int-to-char v6, p1

    .line 1923
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 1924
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result v7

    if-nez v7, :cond_9

    .line 1925
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v7

    int-to-char v7, v7

    .line 1926
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 1927
    invoke-static {v6, v7}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p1

    goto :goto_2

    .line 1931
    :cond_8
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->goBackOne()V

    .line 1936
    :cond_9
    :goto_2
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result p1

    const/4 v6, -0x1

    if-ne p1, v6, :cond_0

    .line 1941
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    :cond_a
    if-nez v1, :cond_b

    .line 1952
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v4}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    const/4 v0, 0x2

    :cond_b
    if-eqz v3, :cond_c

    goto :goto_3

    :cond_c
    ushr-int/lit8 p1, v0, 0x1

    add-int/lit8 v3, p1, 0x2

    .line 1957
    :goto_3
    rem-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_e

    const/4 p1, 0x2

    :goto_4
    if-ge p1, v3, :cond_d

    .line 1967
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    sub-int/2addr v2, v4

    ushr-int/2addr v2, p3

    rem-int/lit8 v2, v2, 0xa

    mul-int/lit8 v2, v2, 0xa

    iget-object v6, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v7, p1, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    sub-int/2addr v6, v4

    ushr-int/2addr v6, p3

    div-int/lit8 v6, v6, 0xa

    add-int/2addr v2, v6

    shl-int/2addr v2, p3

    add-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    move p1, v7

    goto :goto_4

    :cond_d
    add-int/lit8 v0, v0, -0x1

    .line 1977
    :cond_e
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v1, v3, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    sub-int/2addr v2, p3

    int-to-char v2, v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1984
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    const/16 v1, 0x12

    invoke-virtual {p1, p2, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1985
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    ushr-int/2addr v0, p3

    and-int/lit8 v0, v0, 0x7f

    add-int/lit16 v0, v0, 0x80

    int-to-char v0, v0

    invoke-virtual {p1, p3, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1990
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    or-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x10

    or-int/lit16 p1, p1, 0x500

    or-int/lit8 p1, p1, 0x5

    .line 2000
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aput p1, v0, p2

    .line 2001
    iput p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2002
    iput p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    :goto_5
    if-ge v5, v3, :cond_10

    .line 2005
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 p3, v5, 0x1

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p2

    shl-int/lit8 p2, p2, 0x8

    if-ge p3, v3, :cond_f

    .line 2007
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v1, p3, 0x1

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p3

    or-int/2addr p2, p3

    move v5, v1

    goto :goto_6

    :cond_f
    move v5, p3

    .line 2009
    :goto_6
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    shl-int/lit8 p2, p2, 0x10

    or-int/lit16 p2, p2, 0xc0

    aput p2, p3, v0

    goto :goto_5

    :cond_10
    return p1

    .line 2019
    :cond_11
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p1

    aget p1, p3, p1

    return p1
.end method

.method private nextDiscontiguous(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 11

    .line 1540
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1541
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1544
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1546
    :goto_0
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->currentChar()I

    move-result v0

    .line 1547
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 1549
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->getCombiningClass(I)I

    move-result v0

    .line 1551
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    if-nez v2, :cond_1

    .line 1552
    new-instance v2, Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {v2}, Lcom/ibm/icu/text/CollationElementIterator$Backup;-><init>()V

    iput-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    .line 1554
    :cond_1
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v2}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    move v3, p2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1560
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v6

    int-to-char v7, v6

    .line 1562
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_7

    if-eqz v2, :cond_3

    goto :goto_3

    .line 1570
    :cond_3
    invoke-static {v7}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1571
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v2

    int-to-char v5, v2

    .line 1572
    invoke-static {v5}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1573
    invoke-static {v7, v5}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/ibm/icu/text/CollationElementIterator;->getCombiningClass(I)I

    move-result v5

    const/4 v8, 0x1

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    const/4 v8, 0x0

    :goto_2
    if-ltz v2, :cond_5

    .line 1577
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    :cond_5
    move v2, v8

    move v10, v5

    move v5, v0

    move v0, v10

    goto :goto_4

    :cond_6
    move v5, v0

    const/4 v0, 0x0

    goto :goto_3

    .line 1583
    :cond_7
    invoke-direct {p0, v6}, Lcom/ibm/icu/text/CollationElementIterator;->getCombiningClass(I)I

    move-result v2

    move v5, v0

    move v0, v2

    :goto_3
    const/4 v2, 0x0

    :goto_4
    if-ltz v6, :cond_11

    if-nez v0, :cond_8

    goto :goto_7

    :cond_8
    :goto_5
    add-int/lit8 v3, v3, 0x1

    .line 1601
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    array-length v6, v6

    if-ge v3, v6, :cond_9

    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v6, v6, v3

    if-le v7, v6, :cond_9

    goto :goto_5

    .line 1607
    :cond_9
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    array-length v6, v6

    if-lt v3, v6, :cond_a

    goto :goto_8

    .line 1610
    :cond_a
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v6, v6, v3

    if-ne v7, v6, :cond_e

    if-ne v0, v5, :cond_b

    goto :goto_6

    .line 1621
    :cond_b
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v3, v6, v3

    const/high16 v6, -0x10000000

    if-ne v3, v6, :cond_c

    goto :goto_8

    .line 1627
    :cond_c
    invoke-direct {p0, v3}, Lcom/ibm/icu/text/CollationElementIterator;->isContractionTag(I)Z

    move-result v7

    if-eqz v7, :cond_d

    .line 1629
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v3

    .line 1630
    iget-object v7, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v7, v7, v3

    if-eq v7, v6, :cond_2

    .line 1632
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v4}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    const/4 v4, 0x1

    goto/16 :goto_1

    .line 1636
    :cond_d
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->setDiscontiguous(Ljava/lang/StringBuilder;)V

    return v3

    .line 1612
    :cond_e
    :goto_6
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ne v3, v9, :cond_f

    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-eq v3, v7, :cond_10

    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-gez v3, :cond_10

    .line 1615
    :cond_f
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_10
    move v3, p2

    goto/16 :goto_1

    :cond_11
    :goto_7
    if-eqz v4, :cond_13

    if-ltz v6, :cond_12

    .line 1592
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    .line 1594
    :cond_12
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSkippedBuffer_:Ljava/lang/StringBuilder;

    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->setDiscontiguous(Ljava/lang/StringBuilder;)V

    .line 1595
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p1, p1, v3

    return p1

    .line 1641
    :cond_13
    :goto_8
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialDiscontiguousBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1644
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    .line 1645
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p1, p1, p2

    return p1
.end method

.method private nextExpansion(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 6

    .line 1808
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v0

    .line 1809
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionCount(I)I

    move-result p2

    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const/4 p2, 0x1

    .line 1810
    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 1811
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    aget v2, v2, v0

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 1812
    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 1814
    :goto_0
    iget v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    if-ge v1, v2, :cond_1

    .line 1815
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    add-int v5, v0, v1

    aget v4, v4, v5

    aput v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1820
    :cond_0
    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 1821
    :goto_1
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    aget v1, v1, v0

    if-eqz v1, :cond_1

    .line 1822
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    add-int/lit8 v0, v0, 0x1

    aget v4, v4, v0

    aput v4, v1, v2

    goto :goto_1

    .line 1828
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    if-ne p1, p2, :cond_2

    .line 1829
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 1830
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 1832
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p1, v3

    return p1
.end method

.method private nextHangul(Lcom/ibm/icu/text/RuleBasedCollator;C)I
    .locals 8

    const v0, 0xac00

    sub-int/2addr p2, v0

    int-to-char p2, p2

    .line 2072
    rem-int/lit8 v0, p2, 0x1c

    int-to-char v0, v0

    .line 2073
    div-int/lit8 p2, p2, 0x1c

    int-to-char p2, p2

    .line 2074
    rem-int/lit8 v1, p2, 0x15

    int-to-char v1, v1

    .line 2075
    div-int/lit8 p2, p2, 0x15

    int-to-char p2, p2

    add-int/lit16 p2, p2, 0x1100

    int-to-char p2, p2

    add-int/lit16 v1, v1, 0x1161

    int-to-char v1, v1

    const/16 v2, 0x11a7

    add-int/2addr v0, v2

    int-to-char v0, v0

    const/4 v3, 0x0

    .line 2084
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2085
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v4, v4, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 2086
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v6, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v7, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v7, p2}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result p2

    aput p2, v4, v6

    .line 2088
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v1

    aput v1, p2, v4

    if-eq v0, v2, :cond_0

    .line 2092
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result p1

    aput p1, p2, v1

    .line 2095
    :cond_0
    iput v5, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2096
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p1, v3

    return p1

    .line 2104
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2105
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq v0, v2, :cond_2

    .line 2107
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2109
    :cond_2
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 2110
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    sub-int/2addr p1, v5

    .line 2111
    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    return v3
.end method

.method private nextImplicit(I)I
    .locals 3

    .line 2029
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getImplicitFromCodePoint(I)I

    move-result p1

    .line 2030
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    const/high16 v1, -0x10000

    and-int/2addr v1, p1

    or-int/lit16 v1, v1, 0x505

    const/4 v2, 0x0

    aput v1, v0, v2

    const v1, 0xffff

    and-int/2addr p1, v1

    shl-int/lit8 p1, p1, 0x10

    or-int/lit16 p1, p1, 0xc0

    const/4 v1, 0x1

    .line 2032
    aput p1, v0, v1

    .line 2033
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    const/4 p1, 0x2

    .line 2034
    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2035
    aget p1, v0, v2

    return p1
.end method

.method private nextLongPrimary(I)I
    .locals 3

    .line 1777
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    and-int/lit16 v1, p1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/lit16 v1, v1, 0xc0

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 1779
    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    const/4 v1, 0x2

    .line 1780
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const v1, 0xffff00

    and-int/2addr p1, v1

    shl-int/lit8 p1, p1, 0x8

    or-int/lit16 p1, p1, 0x500

    or-int/lit8 p1, p1, 0x5

    const/4 v1, 0x0

    .line 1781
    aput p1, v0, v1

    .line 1783
    aget p1, v0, v1

    return p1
.end method

.method private nextSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I
    .locals 4

    .line 2128
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2131
    iput-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    goto :goto_0

    .line 2134
    :cond_0
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationElementIterator$Backup;-><init>()V

    .line 2136
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    move v1, p3

    .line 2141
    :cond_1
    :try_start_0
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    const/high16 v3, -0x10000000

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    const/4 p2, 0x0

    goto :goto_1

    .line 2168
    :pswitch_1
    invoke-direct {p0, p1, p2, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextDigit(Lcom/ibm/icu/text/RuleBasedCollator;II)I

    move-result p2

    goto :goto_1

    .line 2164
    :pswitch_2
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->nextLongPrimary(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    .line 2158
    :pswitch_3
    :try_start_1
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/CollationElementIterator;->nextSpecialPrefix(Lcom/ibm/icu/text/RuleBasedCollator;ILcom/ibm/icu/text/CollationElementIterator$Backup;)I

    move-result p2

    goto :goto_1

    .line 2175
    :pswitch_4
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextImplicit(I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    .line 2173
    :pswitch_5
    :try_start_2
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextImplicit(I)I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    :pswitch_6
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return v3

    .line 2179
    :pswitch_7
    :try_start_3
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->nextSurrogate(C)I

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    .line 2181
    :pswitch_8
    :try_start_4
    invoke-direct {p0, p1, p3}, Lcom/ibm/icu/text/CollationElementIterator;->nextHangul(Lcom/ibm/icu/text/RuleBasedCollator;C)I

    move-result p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    .line 2146
    :pswitch_9
    :try_start_5
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isEnd()Z

    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v1, :cond_2

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return v3

    .line 2149
    :cond_2
    :try_start_6
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 2150
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v1

    int-to-char v1, v1

    .line 2151
    invoke-direct {p0, p1, p2, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextSurrogate(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result p2

    .line 2154
    invoke-static {p3, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    .line 2195
    :pswitch_a
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return v3

    .line 2161
    :pswitch_b
    :try_start_7
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->nextContraction(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p2

    goto :goto_1

    .line 2166
    :pswitch_c
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->nextExpansion(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p1

    :pswitch_d
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p2

    .line 2189
    :goto_1
    :try_start_8
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-nez v2, :cond_1

    .line 2195
    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    return p2

    :catchall_0
    move-exception p1

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialEntryBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private nextSpecialPrefix(Lcom/ibm/icu/text/RuleBasedCollator;ILcom/ibm/icu/text/CollationElementIterator$Backup;)I
    .locals 3

    .line 1419
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1420
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 1421
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    .line 1429
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p2

    .line 1431
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1432
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p1, p1, p2

    goto :goto_2

    .line 1435
    :cond_1
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v0

    int-to-char v0, v0

    move v1, p2

    .line 1436
    :goto_0
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v2, v2, v1

    if-le v0, v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1441
    :cond_2
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v2, v2, v1

    if-ne v0, v2, :cond_3

    .line 1444
    iget-object p2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p2, p2, v1

    goto :goto_1

    .line 1448
    :cond_3
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p2, v0, p2

    .line 1451
    :goto_1
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->isSpecialPrefixTag(I)Z

    move-result v0

    if-nez v0, :cond_0

    move p1, p2

    :goto_2
    const/high16 p2, -0x10000000

    if-eq p1, p2, :cond_4

    .line 1462
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    goto :goto_3

    .line 1466
    :cond_4
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    :goto_3
    return p1
.end method

.method private nextSurrogate(C)I
    .locals 3

    .line 2045
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v0

    int-to-char v1, v0

    const v2, 0xffff

    if-eq v0, v2, :cond_0

    .line 2047
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2049
    invoke-static {p1, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p1

    .line 2050
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->nextImplicit(I)I

    move-result p1

    return p1

    :cond_0
    if-eq v1, v2, :cond_1

    .line 2053
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    :cond_1
    const/high16 p1, -0x10000000

    return p1
.end method

.method private final nextSurrogate(Lcom/ibm/icu/text/RuleBasedCollator;IC)I
    .locals 2

    .line 1356
    invoke-static {p3}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    const/high16 v1, -0x10000000

    if-nez v0, :cond_0

    .line 1357
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    return v1

    .line 1362
    :cond_0
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {p1, p2, p3}, Lcom/ibm/icu/impl/IntTrie;->getTrailValue(IC)I

    move-result p1

    if-ne p1, v1, :cond_1

    .line 1364
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    :cond_1
    return p1
.end method

.method private normalize()V
    .locals 5

    .line 1034
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_unnormalized_:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_unnormalized_:Ljava/lang/StringBuilder;

    .line 1036
    new-instance v0, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    sget-object v2, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-direct {v0, v2, v3, v4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;-><init>(Lcom/ibm/icu/impl/Normalizer2Impl;Ljava/lang/Appendable;I)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_n2Buffer_:Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_0

    .line 1038
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1039
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_n2Buffer_:Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->remove()V

    .line 1041
    :goto_0
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    iget v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    sub-int/2addr v0, v2

    .line 1042
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v3, v2}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    .line 1044
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_unnormalized_:Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v4}, Lcom/ibm/icu/text/UCharacterIterator;->next()I

    move-result v4

    int-to-char v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1046
    :cond_1
    sget-object v2, Lcom/ibm/icu/text/CollationElementIterator;->m_nfcImpl_:Lcom/ibm/icu/impl/Normalizer2Impl;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_unnormalized_:Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_n2Buffer_:Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    invoke-virtual {v2, v3, v1, v0, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    return-void
.end method

.method private normalizeBackwards()V
    .locals 1

    .line 1187
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->normalize()V

    .line 1188
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    return-void
.end method

.method private previousChar()I
    .locals 4

    .line 1268
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, -0x1

    .line 1269
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-ltz v0, :cond_0

    .line 1271
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    return v0

    .line 1275
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1276
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    if-nez v0, :cond_1

    const/4 v0, -0x1

    .line 1277
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    .line 1278
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    return v0

    .line 1282
    :cond_1
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 1283
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 1284
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v0

    return v0

    .line 1288
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->previous()I

    move-result v0

    .line 1289
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v1

    const/16 v2, 0x300

    if-lt v0, v2, :cond_6

    .line 1290
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v2

    const/16 v3, 0x10

    if-eq v2, v3, :cond_6

    iget v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    if-le v2, v1, :cond_6

    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v2}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 1295
    :cond_3
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v2}, Lcom/ibm/icu/text/UCharacterIterator;->previous()I

    move-result v2

    const/16 v3, 0xc0

    if-ge v2, v3, :cond_4

    .line 1298
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/UCharacterIterator;->next()I

    return v0

    .line 1302
    :cond_4
    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->FCDCheckBackwards(II)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1303
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->normalizeBackwards()V

    .line 1304
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 1305
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    goto :goto_0

    .line 1309
    :cond_5
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    :cond_6
    :goto_0
    return v0
.end method

.method private previousContraction(Lcom/ibm/icu/text/RuleBasedCollator;IC)I
    .locals 7

    .line 2307
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2310
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result p2

    int-to-char p2, p2

    .line 2314
    :goto_0
    invoke-virtual {p1, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 2315
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0, p3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 2317
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result p3

    if-eqz p3, :cond_0

    move p3, p2

    const/4 p2, 0x1

    goto :goto_1

    .line 2321
    :cond_0
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result p3

    int-to-char p3, p3

    move v6, p3

    move p3, p2

    move p2, v6

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p2, :cond_2

    .line 2325
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    .line 2328
    :cond_2
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0, p3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 2334
    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result p2

    const/16 p3, 0x10

    .line 2336
    invoke-virtual {p1, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 2337
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    if-nez p3, :cond_3

    .line 2338
    new-instance p3, Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p3, v1, p1}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator;)V

    iput-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    goto :goto_2

    .line 2343
    :cond_3
    iput-object p1, p3, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    .line 2344
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 2346
    :goto_2
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p3

    .line 2347
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    :goto_3
    const/4 v1, -0x1

    if-eq p3, v1, :cond_6

    .line 2349
    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    array-length v5, v4

    if-ne v3, v5, :cond_5

    .line 2352
    :try_start_0
    array-length v3, v4

    add-int/lit8 v3, v3, 0x32

    new-array v3, v3, [I

    .line 2353
    array-length v5, v4

    invoke-static {v4, v0, v3, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2355
    iput-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 2362
    sget-boolean p2, Lcom/ibm/icu/text/CollationElementIterator;->DEBUG:Z

    if-eqz p2, :cond_4

    .line 2363
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    return v1

    :catch_1
    move-exception p1

    .line 2359
    throw p1

    .line 2368
    :cond_5
    :goto_4
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    aput p3, v1, v3

    .line 2369
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p3}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p3

    goto :goto_3

    .line 2371
    :cond_6
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 2372
    iget p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2373
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p2, p1

    return p1
.end method

.method private previousDigit(Lcom/ibm/icu/text/RuleBasedCollator;IC)I
    .locals 9

    .line 2433
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    if-eqz v0, :cond_13

    .line 2439
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2445
    invoke-static {p3}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2446
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2447
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result p1

    int-to-char p1, p1

    .line 2448
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2449
    invoke-static {p1, p3}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p1

    goto :goto_0

    .line 2453
    :cond_0
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->goForwardOne()V

    :cond_1
    move p1, p3

    .line 2457
    :goto_0
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2461
    :cond_2
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/4 v5, 0x2

    sub-int/2addr v4, v5

    const/4 v6, 0x1

    shl-int/2addr v4, v6

    if-lt v0, v4, :cond_3

    .line 2462
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    shl-int/2addr v7, v6

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_3
    const/4 v4, 0x6

    if-nez p1, :cond_4

    if-eqz v1, :cond_9

    :cond_4
    if-eqz p1, :cond_5

    if-nez v1, :cond_5

    const/4 v1, 0x1

    .line 2485
    :cond_5
    rem-int/lit8 v7, v0, 0x2

    if-ne v7, v6, :cond_8

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr v2, p1

    if-nez v2, :cond_6

    if-nez v3, :cond_6

    add-int/lit8 p1, v0, -0x1

    ushr-int/2addr p1, v6

    add-int/lit8 v3, p1, 0x2

    goto :goto_1

    :cond_6
    if-eqz v3, :cond_7

    const/4 v3, 0x0

    .line 2496
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v7, v0, -0x1

    ushr-int/2addr v7, v6

    add-int/2addr v7, v5

    shl-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {p1, v7, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    const/4 v2, 0x0

    goto :goto_2

    :cond_8
    move v2, p1

    :cond_9
    :goto_2
    add-int/lit8 v0, v0, 0x1

    .line 2506
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result p1

    if-nez p1, :cond_c

    .line 2507
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 2508
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result p1

    .line 2509
    invoke-static {p3}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 2510
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v7

    if-nez v7, :cond_b

    .line 2511
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v7

    int-to-char v7, v7

    .line 2512
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 2513
    invoke-static {v7, p3}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p1

    goto :goto_3

    .line 2518
    :cond_a
    iget-object v7, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v7}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 2523
    :cond_b
    :goto_3
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result p1

    const/4 v7, -0x1

    if-ne p1, v7, :cond_2

    .line 2525
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    :cond_c
    if-nez v1, :cond_d

    .line 2536
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v4}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    const/4 v0, 0x2

    .line 2539
    :cond_d
    rem-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_f

    if-nez v2, :cond_e

    if-nez v3, :cond_e

    add-int/lit8 p1, v0, -0x1

    ushr-int/2addr p1, v6

    add-int/lit8 v3, p1, 0x2

    goto :goto_4

    .line 2547
    :cond_e
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    ushr-int/lit8 p3, v0, 0x1

    add-int/2addr p3, v5

    shl-int/lit8 v1, v2, 0x1

    add-int/2addr v1, v4

    int-to-char v1, v1

    invoke-virtual {p1, p3, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 v0, v0, 0x1

    :cond_f
    :goto_4
    if-eqz v3, :cond_10

    goto :goto_5

    :cond_10
    ushr-int/lit8 p1, v0, 0x1

    add-int/lit8 v3, p1, 0x2

    :goto_5
    add-int/lit8 p1, v3, -0x2

    shl-int/2addr p1, v6

    add-int/2addr p1, v6

    .line 2558
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    sub-int/2addr v0, v6

    int-to-char v0, v0

    invoke-virtual {p3, v5, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2564
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    const/16 v0, 0x12

    invoke-virtual {p3, p2, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2565
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    ushr-int/2addr p1, v6

    and-int/lit8 p1, p1, 0x7f

    add-int/lit16 p1, p1, 0x80

    int-to-char p1, p1

    invoke-virtual {p3, v6, p1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2571
    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2572
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    const/4 p3, 0x0

    add-int/2addr p3, v6

    iput p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p3

    shl-int/lit8 p3, p3, 0x8

    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    or-int/2addr p3, v0

    shl-int/lit8 p3, p3, 0x10

    or-int/lit16 p3, p3, 0x500

    or-int/lit8 p3, p3, 0x5

    aput p3, p1, p2

    sub-int/2addr v3, v6

    :goto_6
    if-lt v3, v5, :cond_12

    .line 2584
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 p2, v3, -0x1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    if-lt p2, v5, :cond_11

    .line 2586
    iget-object p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilStringBuffer_:Ljava/lang/StringBuilder;

    add-int/lit8 v0, p2, -0x1

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p2

    or-int/2addr p1, p2

    move v3, v0

    goto :goto_7

    :cond_11
    move v3, p2

    .line 2588
    :goto_7
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget p3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v0, p3, 0x1

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    shl-int/lit8 p1, p1, 0x10

    or-int/lit16 p1, p1, 0xc0

    aput p1, p2, p3

    goto :goto_6

    .line 2592
    :cond_12
    iget p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    sub-int/2addr p1, v6

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2593
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p2, p1

    return p1

    .line 2596
    :cond_13
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p1

    aget p1, p3, p1

    return p1
.end method

.method private previousExpansion(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 5

    .line 2401
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v0

    .line 2402
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getExpansionCount(I)I

    move-result p2

    iput p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 2405
    :goto_0
    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    if-ge p2, v1, :cond_1

    .line 2406
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    add-int v3, v0, p2

    aget v2, v2, v3

    aput v2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 2412
    :cond_0
    :goto_1
    iget-object p2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int v2, v0, v1

    aget p2, p2, v2

    if-eqz p2, :cond_1

    .line 2413
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int v4, v0, v3

    aget v2, v2, v4

    aput v2, p2, v1

    add-int/lit8 v3, v3, 0x1

    .line 2415
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    goto :goto_1

    .line 2418
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2419
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p2, p1

    return p1
.end method

.method private previousHangul(Lcom/ibm/icu/text/RuleBasedCollator;C)I
    .locals 6

    const v0, 0xac00

    sub-int/2addr p2, v0

    int-to-char p2, p2

    .line 2611
    rem-int/lit8 v0, p2, 0x1c

    int-to-char v0, v0

    .line 2612
    div-int/lit8 p2, p2, 0x1c

    int-to-char p2, p2

    .line 2613
    rem-int/lit8 v1, p2, 0x15

    int-to-char v1, v1

    .line 2614
    div-int/lit8 p2, p2, 0x15

    int-to-char p2, p2

    add-int/lit16 p2, p2, 0x1100

    int-to-char p2, p2

    add-int/lit16 v1, v1, 0x1161

    int-to-char v1, v1

    const/16 v2, 0x11a7

    add-int/2addr v0, v2

    int-to-char v0, v0

    const/4 v3, 0x0

    .line 2621
    iput v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2622
    iget-object v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v4, v4, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    if-nez v4, :cond_1

    .line 2623
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v5, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v5, p2}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result p2

    aput p2, v3, v4

    .line 2625
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v4, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v1

    aput v1, p2, v3

    if-eq v0, v2, :cond_0

    .line 2628
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result p1

    aput p1, p2, v1

    .line 2631
    :cond_0
    iget p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2632
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    aget p1, p2, p1

    return p1

    .line 2638
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2639
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq v0, v2, :cond_2

    .line 2641
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2643
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 2644
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    add-int/lit8 p1, p1, 0x1

    .line 2645
    iput p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    return v3
.end method

.method private previousImplicit(I)I
    .locals 4

    .line 2657
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getImplicitFromCodePoint(I)I

    move-result p1

    const/4 v0, 0x2

    .line 2658
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const/4 v0, 0x1

    .line 2659
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2660
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    const/high16 v2, -0x10000

    and-int/2addr v2, p1

    or-int/lit16 v2, v2, 0x505

    const/4 v3, 0x0

    aput v2, v1, v3

    const v2, 0xffff

    and-int/2addr p1, v2

    shl-int/lit8 p1, p1, 0x10

    or-int/lit16 p1, p1, 0xc0

    .line 2662
    aput p1, v1, v0

    .line 2663
    aget p1, v1, v0

    return p1
.end method

.method private previousLongPrimary(I)I
    .locals 4

    const/4 v0, 0x0

    .line 2383
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 2384
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    const/4 v2, 0x0

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const v3, 0xffff00

    and-int/2addr v3, p1

    shl-int/lit8 v3, v3, 0x8

    or-int/lit16 v3, v3, 0x500

    or-int/lit8 v3, v3, 0x5

    aput v3, v1, v0

    add-int/lit8 v0, v2, 0x1

    .line 2386
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/lit16 p1, p1, 0xc0

    aput p1, v1, v2

    add-int/lit8 v0, v0, -0x1

    .line 2388
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 2389
    aget p1, v1, v0

    return p1
.end method

.method private previousSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I
    .locals 2

    .line 2701
    :cond_0
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v0

    const/high16 v1, -0x10000000

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    const/4 p2, 0x0

    goto :goto_0

    .line 2723
    :pswitch_1
    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousDigit(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result p2

    goto :goto_0

    .line 2719
    :pswitch_2
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->previousLongPrimary(I)I

    move-result p1

    return p1

    .line 2707
    :pswitch_3
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->previousSpecialPrefix(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p2

    goto :goto_0

    .line 2736
    :pswitch_4
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousImplicit(I)I

    move-result p1

    return p1

    .line 2733
    :pswitch_5
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousImplicit(I)I

    move-result p1

    return p1

    .line 2730
    :pswitch_6
    invoke-direct {p0, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousSurrogate(C)I

    move-result p1

    return p1

    :pswitch_7
    return v1

    .line 2726
    :pswitch_8
    invoke-direct {p0, p1, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousHangul(Lcom/ibm/icu/text/RuleBasedCollator;C)I

    move-result p1

    return p1

    :pswitch_9
    return v1

    .line 2711
    :pswitch_a
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2713
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p2

    aget p2, v0, p2

    goto :goto_0

    .line 2717
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/CollationElementIterator;->previousContraction(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result p1

    return p1

    .line 2721
    :pswitch_b
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->previousExpansion(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result p1

    return p1

    :pswitch_c
    return p2

    .line 2742
    :goto_0
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v0

    if-nez v0, :cond_0

    return p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private previousSpecialPrefix(Lcom/ibm/icu/text/RuleBasedCollator;I)I
    .locals 5

    .line 2213
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/CollationElementIterator;->backupInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    .line 2216
    :cond_0
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/CollationElementIterator;->getContractionOffset(Lcom/ibm/icu/text/RuleBasedCollator;I)I

    move-result v0

    .line 2218
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2219
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p1, p1, v0

    goto :goto_3

    .line 2222
    :cond_1
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v1

    int-to-char v1, v1

    move v2, v0

    .line 2223
    :goto_1
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v3, v3, v2

    if-le v1, v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2228
    :cond_2
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v3, v3, v2

    if-ne v1, v3, :cond_3

    .line 2229
    iget-object p2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p2, p2, v2

    goto :goto_2

    .line 2238
    :cond_3
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    .line 2243
    :cond_4
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 2251
    :cond_5
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2252
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v2

    int-to-char v2, v2

    .line 2253
    invoke-static {v2}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 2254
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v2}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v2

    .line 2255
    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v3

    const/4 v4, 0x5

    if-ne v3, v4, :cond_6

    .line 2257
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v2, v1}, Lcom/ibm/icu/impl/IntTrie;->getTrailValue(IC)I

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    .line 2272
    :cond_6
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    .line 2281
    :cond_7
    iget-object p2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p2, p2, v0

    .line 2284
    :goto_2
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->isSpecialPrefixTag(I)Z

    move-result v0

    if-nez v0, :cond_0

    move p1, p2

    .line 2291
    :goto_3
    iget-object p2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_utilSpecialBackUp_:Lcom/ibm/icu/text/CollationElementIterator$Backup;

    invoke-direct {p0, p2}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V

    return p1

    .line 2268
    :cond_8
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    goto :goto_0
.end method

.method private previousSurrogate(C)I
    .locals 3

    .line 2673
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v0

    const/high16 v1, -0x10000000

    if-eqz v0, :cond_0

    return v1

    .line 2677
    :cond_0
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v0

    int-to-char v0, v0

    .line 2679
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2680
    invoke-static {v0, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->previousImplicit(I)I

    move-result p1

    return p1

    :cond_1
    const p1, 0xffff

    if-eq v0, p1, :cond_2

    .line 2684
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    :cond_2
    return v1
.end method

.method public static final primaryOrder(I)I
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    ushr-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public static final secondaryOrder(I)I
    .locals 1

    const v0, 0xff00

    and-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x8

    return p0
.end method

.method private setDiscontiguous(Ljava/lang/StringBuilder;)V
    .locals 3

    .line 1497
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    .line 1498
    iget-object v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, v0, p1}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1501
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 1502
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1503
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1506
    :goto_0
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    return-void
.end method

.method public static final tertiaryOrder(I)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private updateInternalState()V
    .locals 2

    const/4 v0, 0x0

    .line 965
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    .line 966
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v1, -0x1

    .line 967
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 968
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 969
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 970
    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 971
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getLength()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    const/4 v0, 0x1

    .line 973
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    return-void
.end method

.method private updateInternalState(Lcom/ibm/icu/text/CollationElementIterator$Backup;)V
    .locals 2

    .line 999
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    iget v1, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_offset_:I

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 1000
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_isCodePointHiragana_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    .line 1001
    iget v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_bufferOffset_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    .line 1002
    iget v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_FCDLimit_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    .line 1003
    iget v0, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_FCDStart_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    .line 1004
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1005
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-ltz v0, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_buffer_:Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/ibm/icu/text/CollationElementIterator$Backup;->m_buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 577
    :cond_0
    instance-of v1, p1, Lcom/ibm/icu/text/CollationElementIterator;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 578
    check-cast p1, Lcom/ibm/icu/text/CollationElementIterator;

    .line 580
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, p1, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v1, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 584
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v1

    iget-object v3, p1, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v3}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v3

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/UCharacterIterator;->getText()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    return v2
.end method

.method public getMaxExpansion(I)I
    .locals 10

    .line 188
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    array-length v0, v0

    int-to-long v1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const/4 v5, 0x0

    :goto_0
    add-int/lit8 v6, v0, -0x1

    const/4 v7, 0x1

    if-ge v5, v6, :cond_1

    sub-int v6, v0, v5

    shr-int/2addr v6, v7

    add-int/2addr v6, v5

    .line 192
    iget-object v7, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v7, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    aget v7, v7, v6

    int-to-long v7, v7

    and-long/2addr v7, v3

    cmp-long v9, v1, v7

    if-gtz v9, :cond_0

    move v0, v6

    goto :goto_0

    :cond_0
    move v5, v6

    goto :goto_0

    .line 201
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    aget v1, v1, v5

    if-ne v1, p1, :cond_2

    .line 202
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    aget-byte v7, p1, v5

    goto :goto_1

    .line 204
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    array-length v1, v1

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_3

    .line 206
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    aget-byte v7, p1, v0

    goto :goto_1

    :cond_3
    const v0, 0xffff

    and-int/2addr p1, v0

    const/16 v0, 0xc0

    if-ne p1, v0, :cond_4

    const/4 v7, 0x2

    :cond_4
    :goto_1
    return v7
.end method

.method public getOffset()I
    .locals 2

    .line 165
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 166
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    if-eqz v0, :cond_0

    .line 167
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDLimit_:I

    return v0

    .line 169
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_FCDStart_:I

    return v0

    .line 171
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    return v0
.end method

.method isInBuffer()Z
    .locals 1

    .line 735
    iget v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_bufferOffset_:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()I
    .locals 6

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    .line 258
    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 259
    iget v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    if-ge v3, v1, :cond_0

    .line 261
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    add-int/lit8 v1, v3, 0x1

    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    aget v0, v0, v3

    return v0

    .line 263
    :cond_0
    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 264
    iput v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 270
    :cond_1
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->nextChar()I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_2

    return v3

    :cond_2
    int-to-char v1, v1

    .line 275
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    if-eqz v3, :cond_6

    .line 279
    iget-boolean v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    if-eqz v3, :cond_3

    const/16 v3, 0x3099

    if-lt v1, v3, :cond_3

    const/16 v3, 0x309c

    if-le v1, v3, :cond_4

    :cond_3
    const/16 v3, 0x3040

    if-lt v1, v3, :cond_5

    const/16 v3, 0x309e

    if-gt v1, v3, :cond_5

    const/16 v3, 0x3094

    if-le v1, v3, :cond_4

    const/16 v3, 0x309d

    if-lt v1, v3, :cond_5

    :cond_4
    const/4 v3, 0x1

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    :cond_6
    const/16 v3, 0xff

    if-gt v1, v3, :cond_7

    .line 293
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLatin1LinearValue(C)I

    move-result v3

    goto :goto_1

    .line 295
    :cond_7
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v3

    .line 297
    :goto_1
    invoke-static {v3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v4

    if-nez v4, :cond_8

    return v3

    :cond_8
    const/high16 v4, -0x10000000

    if-eq v3, v4, :cond_9

    .line 301
    iget-object v5, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v5, v3, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result v3

    :cond_9
    if-ne v3, v4, :cond_b

    .line 305
    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    if-eqz v5, :cond_a

    .line 306
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v3

    .line 307
    invoke-static {v3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 309
    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v5, v3, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result v3

    :cond_a
    if-ne v3, v4, :cond_b

    .line 314
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->nextImplicit(I)I

    move-result v3

    :cond_b
    if-nez v3, :cond_c

    const v4, 0xac00

    if-lt v1, v4, :cond_c

    const v4, 0xd7af

    if-le v1, v4, :cond_1

    :cond_c
    return v3
.end method

.method public previous()I
    .locals 7

    .line 346
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    if-gtz v0, :cond_0

    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    if-eqz v0, :cond_0

    .line 349
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->setToLimit()V

    .line 350
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    :cond_0
    const/4 v0, 0x0

    .line 352
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    .line 353
    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    const/4 v2, 0x1

    if-lez v1, :cond_2

    .line 354
    iget v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    if-lez v1, :cond_1

    .line 355
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBuffer_:[I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    aget v0, v0, v1

    return v0

    .line 357
    :cond_1
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferSize_:I

    .line 358
    iput v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_CEBufferOffset_:I

    .line 364
    :cond_2
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->previousChar()I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_3

    return v3

    :cond_3
    int-to-char v1, v1

    .line 369
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-boolean v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    if-eqz v3, :cond_5

    const/16 v3, 0x3040

    if-lt v1, v3, :cond_4

    const/16 v3, 0x309f

    if-gt v1, v3, :cond_4

    const/4 v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    .line 370
    :goto_0
    iput-boolean v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    .line 372
    :cond_5
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContractionEnd(C)Z

    move-result v3

    const/high16 v4, -0x10000000

    const/high16 v5, -0xe000000

    if-eqz v3, :cond_6

    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v3

    if-nez v3, :cond_6

    .line 373
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v3, v5, v1}, Lcom/ibm/icu/text/CollationElementIterator;->previousSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result v3

    goto :goto_3

    :cond_6
    const/16 v3, 0xff

    if-gt v1, v3, :cond_7

    .line 377
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLatin1LinearValue(C)I

    move-result v3

    goto :goto_1

    .line 380
    :cond_7
    iget-object v3, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v3

    .line 382
    :goto_1
    invoke-static {v3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 383
    iget-object v6, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v6, v3, v1}, Lcom/ibm/icu/text/CollationElementIterator;->previousSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result v3

    :cond_8
    if-ne v3, v4, :cond_c

    .line 386
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->isBackwardsStart()Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContractionEnd(C)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_2

    .line 391
    :cond_9
    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    if-eqz v5, :cond_a

    .line 392
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v5

    goto :goto_2

    :cond_a
    move v5, v3

    .line 396
    :goto_2
    invoke-static {v5}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 397
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    if-eqz v3, :cond_b

    .line 398
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0, v3, v5, v1}, Lcom/ibm/icu/text/CollationElementIterator;->previousSpecial(Lcom/ibm/icu/text/RuleBasedCollator;IC)I

    move-result v3

    goto :goto_3

    :cond_b
    move v3, v5

    :cond_c
    :goto_3
    if-nez v3, :cond_d

    const v5, 0xac00

    if-lt v1, v5, :cond_d

    const v5, 0xd7af

    if-le v1, v5, :cond_2

    :cond_d
    if-ne v3, v4, :cond_e

    .line 405
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->previousImplicit(I)I

    move-result v3

    :cond_e
    return v3
.end method

.method public reset()V
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->setToStart()V

    .line 230
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method setCollator(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 707
    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    .line 708
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method setExactOffset(I)V
    .locals 1

    .line 725
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 726
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method public setOffset(I)V
    .locals 4

    .line 471
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 472
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->current()I

    move-result v0

    int-to-char v1, v0

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_4

    .line 474
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 477
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 479
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->previous()I

    move-result v0

    int-to-char v0, v0

    .line 480
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_4

    .line 481
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    goto :goto_3

    .line 487
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    if-lez v0, :cond_2

    .line 488
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 491
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->previous()I

    move-result v0

    int-to-char v1, v0

    goto :goto_0

    .line 493
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    const/4 v0, 0x0

    .line 495
    :goto_2
    iget-object v1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v1

    if-gt v1, p1, :cond_3

    .line 496
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result v0

    .line 497
    invoke-virtual {p0}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    goto :goto_2

    .line 499
    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 502
    :cond_4
    :goto_3
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    .line 505
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getIndex()I

    move-result p1

    if-nez p1, :cond_5

    .line 509
    iput-boolean v2, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    goto :goto_4

    .line 511
    :cond_5
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->getLength()I

    move-result v0

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    .line 514
    iput-boolean p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_isForwards_:Z

    :cond_6
    :goto_4
    return-void
.end method

.method public setText(Lcom/ibm/icu/text/UCharacterIterator;)V
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 544
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 545
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method setText(Lcom/ibm/icu/text/UCharacterIterator;I)V
    .locals 1

    .line 755
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/UCharacterIterator;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 756
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 757
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/UCharacterIterator;->setIndex(I)V

    .line 758
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 528
    iget-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    iput-object p1, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 529
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method

.method public setText(Ljava/text/CharacterIterator;)V
    .locals 1

    .line 557
    new-instance v0, Lcom/ibm/icu/impl/CharacterIteratorWrapper;

    invoke-direct {v0, p1}, Lcom/ibm/icu/impl/CharacterIteratorWrapper;-><init>(Ljava/text/CharacterIterator;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationElementIterator;->m_source_:Lcom/ibm/icu/text/UCharacterIterator;

    .line 558
    invoke-virtual {v0}, Lcom/ibm/icu/text/UCharacterIterator;->setToStart()V

    .line 559
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationElementIterator;->updateInternalState()V

    return-void
.end method
