.class public final Lcom/ibm/icu/impl/Normalizer2Impl;
.super Ljava/lang/Object;
.source "Normalizer2Impl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;,
        Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;,
        Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;,
        Lcom/ibm/icu/impl/Normalizer2Impl$Hangul;
    }
.end annotation


# static fields
.field private static final CANON_HAS_COMPOSITIONS:I = 0x40000000

.field private static final CANON_HAS_SET:I = 0x200000

.field private static final CANON_NOT_SEGMENT_STARTER:I = -0x80000000

.field private static final CANON_VALUE_MASK:I = 0x1fffff

.field public static final COMP_1_LAST_TUPLE:I = 0x8000

.field public static final COMP_1_TRAIL_LIMIT:I = 0x3400

.field public static final COMP_1_TRAIL_MASK:I = 0x7ffe

.field public static final COMP_1_TRAIL_SHIFT:I = 0x9

.field public static final COMP_1_TRIPLE:I = 0x1

.field public static final COMP_2_TRAIL_MASK:I = 0xffc0

.field public static final COMP_2_TRAIL_SHIFT:I = 0x6

.field private static final DATA_FORMAT:[B

.field private static final IS_ACCEPTABLE:Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;

.field public static final IX_COUNT:I = 0x10

.field public static final IX_EXTRA_DATA_OFFSET:I = 0x1

.field public static final IX_LIMIT_NO_NO:I = 0xc

.field public static final IX_MIN_COMP_NO_MAYBE_CP:I = 0x9

.field public static final IX_MIN_DECOMP_NO_CP:I = 0x8

.field public static final IX_MIN_MAYBE_YES:I = 0xd

.field public static final IX_MIN_NO_NO:I = 0xb

.field public static final IX_MIN_YES_NO:I = 0xa

.field public static final IX_NORM_TRIE_OFFSET:I = 0x0

.field public static final IX_RESERVED2_OFFSET:I = 0x2

.field public static final IX_TOTAL_SIZE:I = 0x7

.field public static final JAMO_L:I = 0x1

.field public static final JAMO_VT:I = 0xff00

.field public static final MAPPING_HAS_CCC_LCCC_WORD:I = 0x80

.field public static final MAPPING_LENGTH_MASK:I = 0x1f

.field public static final MAPPING_NO_COMP_BOUNDARY_AFTER:I = 0x20

.field public static final MAPPING_PLUS_COMPOSITION_LIST:I = 0x40

.field public static final MAX_DELTA:I = 0x40

.field public static final MIN_CCC_LCCC_CP:I = 0x300

.field public static final MIN_NORMAL_MAYBE_YES:I = 0xfe00

.field public static final MIN_YES_YES_WITH_CC:I = 0xff01

.field private static final segmentStarterMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;


# instance fields
.field private canonIterData:Lcom/ibm/icu/impl/Trie2_32;

.field private canonStartSets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ibm/icu/text/UnicodeSet;",
            ">;"
        }
    .end annotation
.end field

.field private dataVersion:Lcom/ibm/icu/util/VersionInfo;

.field private extraData:Ljava/lang/String;

.field private fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

.field private limitNoNo:I

.field private maybeYesCompositions:Ljava/lang/String;

.field private minCompNoMaybeCP:I

.field private minDecompNoCP:I

.field private minMaybeYes:I

.field private minNoNo:I

.field private minYesNo:I

.field private normTrie:Lcom/ibm/icu/impl/Trie2_16;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 394
    new-instance v0, Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;-><init>(Lcom/ibm/icu/impl/Normalizer2Impl$1;)V

    sput-object v0, Lcom/ibm/icu/impl/Normalizer2Impl;->IS_ACCEPTABLE:Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 395
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/impl/Normalizer2Impl;->DATA_FORMAT:[B

    .line 481
    new-instance v0, Lcom/ibm/icu/impl/Normalizer2Impl$1;

    invoke-direct {v0}, Lcom/ibm/icu/impl/Normalizer2Impl$1;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/Normalizer2Impl;->segmentStarterMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;

    return-void

    :array_0
    .array-data 1
        0x4et
        0x72t
        0x6dt
        0x32t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private addComposites(ILcom/ibm/icu/text/UnicodeSet;)V
    .locals 4

    .line 1756
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_1

    .line 1758
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    .line 1761
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const v2, -0xffc1

    and-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x10

    iget-object v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v3, p1, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x3

    :goto_0
    shr-int/lit8 v2, v1, 0x1

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_2

    .line 1767
    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result v1

    invoke-direct {p0, v1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->addComposites(ILcom/ibm/icu/text/UnicodeSet;)V

    .line 1769
    :cond_2
    invoke-virtual {p2, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void
.end method

.method private addToStartSet(Lcom/ibm/icu/impl/Trie2Writable;II)V
    .locals 4

    .line 2004
    invoke-virtual {p1, p3}, Lcom/ibm/icu/impl/Trie2Writable;->get(I)I

    move-result v0

    const v1, 0x3fffff

    and-int/2addr v1, v0

    if-nez v1, :cond_0

    if-eqz p2, :cond_0

    or-int/2addr p2, v0

    .line 2008
    invoke-virtual {p1, p3, p2}, Lcom/ibm/icu/impl/Trie2Writable;->set(II)Lcom/ibm/icu/impl/Trie2Writable;

    goto :goto_1

    :cond_0
    const/high16 v1, 0x200000

    and-int v2, v0, v1

    const v3, 0x1fffff

    if-nez v2, :cond_1

    and-int v2, v0, v3

    const/high16 v3, -0x200000

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    .line 2014
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    or-int/2addr v0, v1

    .line 2015
    invoke-virtual {p1, p3, v0}, Lcom/ibm/icu/impl/Trie2Writable;->set(II)Lcom/ibm/icu/impl/Trie2Writable;

    .line 2016
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    new-instance p3, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {p3}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v2, :cond_2

    .line 2018
    invoke-virtual {p3, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 2021
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    and-int p3, v0, v3

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p3, p1

    check-cast p3, Lcom/ibm/icu/text/UnicodeSet;

    .line 2023
    :cond_2
    :goto_0
    invoke-virtual {p3, p2}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    :goto_1
    return-void
.end method

.method private static combine(Ljava/lang/String;II)I
    .locals 3

    const/16 v0, 0x3400

    if-ge p2, v0, :cond_2

    shl-int/lit8 p2, p2, 0x1

    .line 1711
    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-le p2, v0, :cond_0

    and-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    and-int/lit16 v1, v0, 0x7ffe

    if-ne p2, v1, :cond_6

    and-int/lit8 p2, v0, 0x1

    if-eqz p2, :cond_1

    add-int/lit8 p2, p1, 0x1

    .line 1716
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    shl-int/lit8 p2, p2, 0x10

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    or-int/2addr p0, p2

    return p0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 1718
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0

    :cond_2
    shr-int/lit8 v1, p2, 0x9

    and-int/lit8 v1, v1, -0x2

    add-int/2addr v1, v0

    shl-int/lit8 p2, p2, 0x6

    const v0, 0xffff

    and-int/2addr p2, v0

    .line 1728
    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-le v1, v0, :cond_3

    and-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    goto :goto_1

    :cond_3
    and-int/lit16 v2, v0, 0x7ffe

    if-ne v1, v2, :cond_6

    add-int/lit8 v2, p1, 0x1

    .line 1731
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-le p2, v2, :cond_5

    const v2, 0x8000

    and-int/2addr v0, v2

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, 0x3

    goto :goto_1

    :cond_5
    const v0, 0xffc0

    and-int/2addr v0, v2

    if-ne p2, v0, :cond_6

    const p2, -0xffc1

    and-int/2addr p2, v2

    shl-int/lit8 p2, p2, 0x10

    add-int/lit8 p1, p1, 0x2

    .line 1738
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    or-int/2addr p0, p2

    return p0

    :cond_6
    :goto_2
    const/4 p0, -0x1

    return p0
.end method

.method private decompose(IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .locals 7

    .line 1656
    :goto_0
    invoke-virtual {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1658
    invoke-static {p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result p2

    invoke-virtual {p3, p1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(II)V

    goto :goto_2

    .line 1659
    :cond_0
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isHangul(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1661
    invoke-static {p1, p3}, Lcom/ibm/icu/impl/Normalizer2Impl$Hangul;->decompose(ILjava/lang/Appendable;)I

    goto :goto_2

    .line 1662
    :cond_1
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1663
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    .line 1664
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p2

    goto :goto_0

    .line 1668
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit8 p2, p1, 0x1f

    shr-int/lit8 v6, p1, 0x8

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_3

    .line 1673
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    shr-int/lit8 p1, p1, 0x8

    move v5, p1

    move v3, v1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    move v3, v0

    const/4 v5, 0x0

    .line 1677
    :goto_1
    iget-object v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v4, v3, p2

    move-object v1, p3

    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;IIII)V

    :goto_2
    return-void
.end method

.method private findNextCompBoundary(Ljava/lang/CharSequence;II)I
    .locals 2

    :goto_0
    if-ge p2, p3, :cond_1

    .line 1971
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1972
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v1

    .line 1973
    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(II)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1976
    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_1
    :goto_1
    return p2
.end method

.method private findNextFCDBoundary(Ljava/lang/CharSequence;II)I
    .locals 3

    :goto_0
    if-ge p2, p3, :cond_1

    .line 1993
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1994
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v1

    const/16 v2, 0xff

    if-gt v1, v2, :cond_0

    goto :goto_1

    .line 1998
    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_1
    :goto_1
    return p2
.end method

.method private findPreviousCompBoundary(Ljava/lang/CharSequence;I)I
    .locals 2

    :cond_0
    if-lez p2, :cond_1

    .line 1959
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1960
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    sub-int/2addr p2, v1

    .line 1961
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(I)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_1
    return p2
.end method

.method private findPreviousFCDBoundary(Ljava/lang/CharSequence;I)I
    .locals 2

    :cond_0
    if-lez p2, :cond_1

    .line 1983
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1984
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    sub-int/2addr p2, v1

    .line 1985
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    const/16 v1, 0xff

    if-gt v0, v1, :cond_0

    :cond_1
    return p2
.end method

.method private getCCFromNoNo(I)I
    .locals 1

    .line 1571
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    .line 1572
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static getCCFromYesOrMaybe(I)I
    .locals 1

    const v0, 0xfe00

    if-lt p0, v0, :cond_0

    and-int/lit16 p0, p0, 0xff

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private getCompositionsList(I)I
    .locals 1

    .line 1633
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsListForDecompYes(I)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method private getCompositionsListForComposite(I)I
    .locals 3

    .line 1622
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1623
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    const v2, 0xfe00

    sub-int/2addr v2, v1

    add-int/2addr v2, p1

    add-int/lit8 v2, v2, 0x1

    and-int/lit8 p1, v0, 0x1f

    add-int/2addr v2, p1

    shr-int/lit8 p1, v0, 0x7

    and-int/lit8 p1, p1, 0x1

    add-int/2addr v2, p1

    return v2
.end method

.method private getCompositionsListForDecompYes(I)I
    .locals 2

    if-eqz p1, :cond_2

    const v0, 0xfe00

    if-gt v0, p1, :cond_0

    goto :goto_0

    .line 1608
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int/2addr p1, v1

    if-gez p1, :cond_1

    add-int/2addr p1, v0

    :cond_1
    return p1

    :cond_2
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method private hasCompBoundaryBefore(II)Z
    .locals 2

    .line 1937
    :goto_0
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1939
    :cond_0
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return v1

    .line 1941
    :cond_1
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1942
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    .line 1943
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p2

    goto :goto_0

    .line 1946
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit8 p2, p1, 0x1f

    if-nez p2, :cond_3

    return v1

    :cond_3
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_5

    .line 1950
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 p2, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const v0, 0xff00

    and-int/2addr p1, v0

    if-eqz p1, :cond_4

    return v1

    :cond_4
    move v0, p2

    .line 1953
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result p1

    return p1
.end method

.method private isCompYesAndZeroCC(I)Z
    .locals 1

    .line 1540
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isDecompNoAlgorithmic(I)Z
    .locals 1

    .line 1563
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isDecompYesAndZeroCC(I)Z
    .locals 1

    .line 1551
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_1

    const v0, 0xff00

    if-eq p1, v0, :cond_1

    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_0

    const v0, 0xfe00

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private isHangul(I)Z
    .locals 1

    .line 1539
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static isInert(I)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isJamoVT(I)Z
    .locals 1

    const v0, 0xff00

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isMaybe(I)Z
    .locals 1

    .line 1534
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_0

    const v0, 0xff00

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isMaybeOrNonZeroCC(I)Z
    .locals 1

    .line 1535
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isMostDecompYesAndZeroCC(I)Z
    .locals 1

    .line 1561
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_1

    const v0, 0xfe00

    if-eq p1, v0, :cond_1

    const v0, 0xff00

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private mapAlgorithmic(II)I
    .locals 0

    add-int/2addr p1, p2

    .line 1595
    iget p2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    add-int/lit8 p2, p2, -0x40

    add-int/lit8 p2, p2, -0x1

    sub-int/2addr p1, p2

    return p1
.end method

.method private recompose(Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;IZ)V
    .locals 15

    move-object v0, p0

    .line 1784
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1786
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    move/from16 v3, p2

    if-ne v3, v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    .line 1805
    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->codePointAt(I)I

    move-result v10

    .line 1806
    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    move-result v11

    add-int/2addr v3, v11

    .line 1807
    invoke-virtual {p0, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v11

    .line 1808
    invoke-static {v11}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v12

    .line 1809
    invoke-direct {p0, v11}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMaybe(I)Z

    move-result v13

    const v14, 0xffff

    if-eqz v13, :cond_9

    if-ltz v6, :cond_9

    if-lt v7, v12, :cond_1

    if-nez v7, :cond_9

    .line 1816
    :cond_1
    invoke-static {v11}, Lcom/ibm/icu/impl/Normalizer2Impl;->isJamoVT(I)Z

    move-result v13

    if-eqz v13, :cond_4

    const/16 v6, 0x11a7

    if-ge v10, v6, :cond_3

    .line 1820
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v11

    add-int/lit16 v11, v11, -0x1100

    int-to-char v11, v11

    const/16 v12, 0x13

    if-ge v11, v12, :cond_3

    add-int/lit8 v12, v3, -0x1

    const v13, 0xac00

    mul-int/lit8 v11, v11, 0x15

    add-int/lit16 v10, v10, -0x1161

    add-int/2addr v11, v10

    const/16 v10, 0x1c

    mul-int/lit8 v11, v11, 0x1c

    add-int/2addr v11, v13

    int-to-char v11, v11

    .line 1828
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-eq v3, v13, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v13

    sub-int/2addr v13, v6

    int-to-char v6, v13

    if-ge v6, v10, :cond_2

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v11, v6

    int-to-char v11, v11

    .line 1832
    :cond_2
    invoke-virtual {v1, v9, v11}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1834
    invoke-virtual {v1, v12, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move v3, v12

    .line 1844
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-ne v3, v6, :cond_d

    goto/16 :goto_3

    .line 1849
    :cond_4
    iget-object v13, v0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-static {v13, v6, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->combine(Ljava/lang/String;II)I

    move-result v13

    if-ltz v13, :cond_9

    shr-int/lit8 v6, v13, 0x1

    .line 1854
    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    move-result v11

    sub-int v11, v3, v11

    .line 1855
    invoke-virtual {v1, v11, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_6

    if-le v6, v14, :cond_5

    .line 1861
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v3

    invoke-virtual {v1, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 v3, v9, 0x1

    .line 1862
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v10

    invoke-virtual {v1, v3, v10}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_5
    int-to-char v3, v10

    .line 1864
    invoke-virtual {v1, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 v3, v9, 0x1

    .line 1865
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, -0x1

    move v3, v11

    const/4 v8, 0x0

    goto :goto_2

    :cond_6
    if-le v6, v14, :cond_7

    .line 1875
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v3

    invoke-virtual {v1, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 v3, v9, 0x1

    .line 1876
    invoke-static {v6}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v8

    invoke-virtual {v1, v3, v8}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    move v3, v11

    const/4 v8, 0x1

    goto :goto_2

    :cond_7
    int-to-char v3, v6

    .line 1880
    invoke-virtual {v1, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    :goto_1
    move v3, v11

    .line 1885
    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-ne v3, v10, :cond_8

    goto :goto_3

    :cond_8
    and-int/lit8 v10, v13, 0x1

    if-eqz v10, :cond_d

    .line 1890
    invoke-virtual {p0, v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v6

    invoke-direct {p0, v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result v6

    goto/16 :goto_0

    .line 1903
    :cond_9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-ne v3, v7, :cond_a

    .line 1925
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flush()V

    return-void

    :cond_a
    if-nez v12, :cond_c

    .line 1910
    invoke-direct {p0, v11}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsListForDecompYes(I)I

    move-result v6

    if-ltz v6, :cond_e

    if-gt v10, v14, :cond_b

    add-int/lit8 v9, v3, -0x1

    move v7, v12

    const/4 v8, 0x0

    goto/16 :goto_0

    :cond_b
    add-int/lit8 v9, v3, -0x2

    move v7, v12

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_c
    if-eqz p3, :cond_e

    move v7, v12

    :cond_d
    const/4 v6, -0x1

    goto/16 :goto_0

    :cond_e
    move v7, v12

    goto/16 :goto_0
.end method

.method private setFCD16FromNorm16(IIILcom/ibm/icu/impl/Trie2Writable;)V
    .locals 3

    const/4 v0, 0x1

    const v1, 0xfe00

    if-lt p3, v1, :cond_0

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 v1, p3, 0x8

    :goto_0
    or-int/2addr p3, v1

    goto :goto_2

    .line 670
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-le p3, v1, :cond_6

    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v1, p3, :cond_1

    goto :goto_3

    .line 673
    :cond_1
    iget v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-gt v2, p3, :cond_3

    add-int/lit8 v1, v1, -0x40

    sub-int/2addr v1, v0

    sub-int v1, p3, v1

    if-ne p1, p2, :cond_2

    add-int/2addr p1, v1

    .line 677
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p3

    goto :goto_2

    :cond_2
    add-int p3, p1, v1

    .line 682
    invoke-virtual {p0, p3}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v2

    invoke-direct {p0, p3, p3, v2, p4}, Lcom/ibm/icu/impl/Normalizer2Impl;->setFCD16FromNorm16(IIILcom/ibm/icu/impl/Trie2Writable;)V

    add-int/2addr p1, v0

    if-le p1, p2, :cond_2

    goto :goto_3

    .line 688
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    and-int/lit8 v2, v1, 0x1f

    if-nez v2, :cond_4

    const/16 p3, 0x1ff

    goto :goto_2

    :cond_4
    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_5

    .line 696
    iget-object v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/2addr p3, v0

    invoke-virtual {v2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p3

    const v2, 0xff00

    and-int/2addr p3, v2

    goto :goto_1

    :cond_5
    const/4 p3, 0x0

    :goto_1
    shr-int/lit8 v1, v1, 0x8

    goto :goto_0

    .line 703
    :goto_2
    invoke-virtual {p4, p1, p2, p3, v0}, Lcom/ibm/icu/impl/Trie2Writable;->setRange(IIIZ)Lcom/ibm/icu/impl/Trie2Writable;

    :cond_6
    :goto_3
    return-void
.end method


# virtual methods
.method public addCanonIterPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 3

    .line 472
    invoke-virtual {p0}, Lcom/ibm/icu/impl/Normalizer2Impl;->ensureCanonIterData()Lcom/ibm/icu/impl/Normalizer2Impl;

    .line 474
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonIterData:Lcom/ibm/icu/impl/Trie2_32;

    sget-object v1, Lcom/ibm/icu/impl/Normalizer2Impl;->segmentStarterMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/Trie2_32;->iterator(Lcom/ibm/icu/impl/Trie2$ValueMapper;)Ljava/util/Iterator;

    move-result-object v0

    .line 476
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v2, v1, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v2, :cond_0

    .line 478
    iget v1, v1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 3

    .line 455
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/Trie2_16;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 457
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v2, v1, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v2, :cond_0

    .line 459
    iget v1, v1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    const v0, 0xac00

    :goto_1
    const v1, 0xd7a4

    if-ge v0, v1, :cond_1

    .line 464
    invoke-virtual {p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    add-int/lit8 v1, v0, 0x1

    .line 465
    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    add-int/lit8 v0, v0, 0x1c

    goto :goto_1

    .line 467
    :cond_1
    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public compose(Ljava/lang/CharSequence;IIZZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    .line 938
    iget v5, v0, Lcom/ibm/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    const/4 v6, 0x0

    move/from16 v7, p2

    move v8, v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    const/4 v11, 0x0

    :goto_1
    move v12, v7

    :goto_2
    if-eq v12, v2, :cond_5

    .line 963
    invoke-interface {v1, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    if-lt v9, v5, :cond_4

    iget-object v10, v0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    int-to-char v13, v9

    invoke-virtual {v10, v13}, Lcom/ibm/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v14

    if-eqz v14, :cond_0

    goto :goto_4

    .line 967
    :cond_0
    invoke-static {v13}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v14

    if-nez v14, :cond_1

    goto :goto_5

    .line 971
    :cond_1
    invoke-static {v9}, Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result v10

    if-eqz v10, :cond_2

    add-int/lit8 v10, v12, 0x1

    if-eq v10, v2, :cond_3

    .line 972
    invoke-interface {v1, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 973
    invoke-static {v13, v10}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v9

    goto :goto_3

    :cond_2
    if-ge v7, v12, :cond_3

    add-int/lit8 v10, v12, -0x1

    .line 976
    invoke-interface {v1, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_3

    add-int/lit8 v12, v12, -0x1

    .line 978
    invoke-static {v10, v13}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v9

    .line 981
    :cond_3
    :goto_3
    invoke-virtual {v0, v9}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 982
    invoke-static {v9}, Ljava/lang/Character;->charCount(I)I

    move-result v13

    add-int/2addr v12, v13

    goto :goto_2

    :cond_4
    :goto_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_5
    :goto_5
    const/4 v13, 0x1

    if-eq v12, v7, :cond_9

    if-ne v12, v2, :cond_6

    if-eqz p5, :cond_a

    .line 992
    invoke-virtual {v4, v1, v7, v12}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_7

    :cond_6
    add-int/lit8 v8, v12, -0x1

    .line 998
    invoke-interface {v1, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_7

    if-ge v7, v8, :cond_7

    add-int/lit8 v14, v8, -0x1

    invoke-interface {v1, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_7

    add-int/lit8 v8, v8, -0x1

    :cond_7
    if-eqz p5, :cond_8

    .line 1006
    invoke-virtual {v4, v1, v7, v8}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1007
    invoke-virtual {v4, v1, v8, v12}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_6

    :cond_8
    const/4 v11, 0x0

    :goto_6
    move v7, v12

    goto :goto_8

    :cond_9
    if-ne v12, v2, :cond_b

    :cond_a
    :goto_7
    return v13

    .line 1017
    :cond_b
    :goto_8
    invoke-static {v9}, Ljava/lang/Character;->charCount(I)I

    move-result v14

    add-int/2addr v12, v14

    .line 1025
    invoke-static {v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->isJamoVT(I)Z

    move-result v14

    if-eqz v14, :cond_12

    if-eq v8, v7, :cond_12

    add-int/lit8 v14, v7, -0x1

    .line 1026
    invoke-interface {v1, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    const/16 v15, 0x11a7

    if-ge v9, v15, :cond_e

    add-int/lit16 v14, v14, -0x1100

    int-to-char v14, v14

    const/16 v13, 0x13

    if-ge v14, v13, :cond_10

    if-nez p5, :cond_c

    return v6

    :cond_c
    const v13, 0xac00

    mul-int/lit8 v14, v14, 0x15

    add-int/lit16 v6, v9, -0x1161

    add-int/2addr v14, v6

    const/16 v6, 0x1c

    mul-int/lit8 v14, v14, 0x1c

    add-int/2addr v14, v13

    int-to-char v13, v14

    if-eq v12, v2, :cond_d

    .line 1040
    invoke-interface {v1, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    sub-int/2addr v14, v15

    int-to-char v14, v14

    if-ge v14, v6, :cond_d

    add-int/lit8 v8, v12, 0x1

    add-int/2addr v13, v14

    int-to-char v6, v13

    .line 1044
    invoke-virtual {v4, v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->setLastChar(C)V

    move v7, v8

    goto :goto_c

    :cond_d
    const/4 v13, 0x1

    goto :goto_9

    .line 1058
    :cond_e
    invoke-static {v14}, Lcom/ibm/icu/impl/Normalizer2Impl$Hangul;->isHangulWithoutJamoT(C)Z

    move-result v6

    if-eqz v6, :cond_10

    if-nez p5, :cond_f

    const/4 v6, 0x0

    return v6

    :cond_f
    add-int/2addr v14, v9

    sub-int/2addr v14, v15

    int-to-char v6, v14

    .line 1064
    invoke-virtual {v4, v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->setLastChar(C)V

    move v7, v12

    move v8, v7

    goto :goto_c

    :cond_10
    const/4 v13, 0x0

    :goto_9
    if-nez v13, :cond_12

    if-eqz p5, :cond_11

    int-to-char v6, v9

    .line 1071
    invoke-virtual {v4, v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(C)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_b

    :cond_11
    move v7, v12

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_12
    const v6, 0xff01

    if-lt v10, v6, :cond_17

    and-int/lit16 v6, v10, 0xff

    if-eqz v3, :cond_14

    if-eqz p5, :cond_13

    .line 1102
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getLastCC()I

    move-result v13

    goto :goto_a

    :cond_13
    move v13, v11

    :goto_a
    if-nez v13, :cond_14

    if-ge v8, v7, :cond_14

    invoke-virtual {v0, v1, v8, v7}, Lcom/ibm/icu/impl/Normalizer2Impl;->getTrailCCFromCompYesAndZeroCC(Ljava/lang/CharSequence;II)I

    move-result v13

    if-le v13, v6, :cond_14

    if-nez p5, :cond_18

    const/4 v6, 0x0

    return v6

    :cond_14
    if-eqz p5, :cond_15

    .line 1119
    invoke-virtual {v4, v9, v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(II)V

    :goto_b
    move v7, v12

    :goto_c
    const/4 v6, 0x0

    goto/16 :goto_1

    :cond_15
    if-gt v11, v6, :cond_16

    move v11, v6

    goto :goto_b

    :cond_16
    const/4 v6, 0x0

    return v6

    :cond_17
    const/4 v6, 0x0

    if-nez p5, :cond_18

    .line 1127
    invoke-direct {v0, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v13

    if-nez v13, :cond_18

    return v6

    .line 1146
    :cond_18
    invoke-direct {v0, v9, v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(II)Z

    move-result v6

    if-eqz v6, :cond_19

    goto :goto_d

    :cond_19
    if-eqz p5, :cond_1a

    sub-int/2addr v7, v8

    .line 1149
    invoke-virtual {v4, v7}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    :cond_1a
    move v7, v8

    .line 1154
    :goto_d
    invoke-direct {v0, v1, v12, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->findNextCompBoundary(Ljava/lang/CharSequence;II)I

    move-result v8

    .line 1157
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    .line 1158
    invoke-virtual {v0, v1, v7, v8, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    .line 1159
    invoke-direct {v0, v4, v6, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->recompose(Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;IZ)V

    if-nez p5, :cond_1c

    .line 1161
    invoke-virtual {v4, v1, v7, v8}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->equals(Ljava/lang/CharSequence;II)Z

    move-result v6

    if-nez v6, :cond_1b

    const/4 v6, 0x0

    return v6

    :cond_1b
    const/4 v6, 0x0

    .line 1164
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->remove()V

    const/4 v11, 0x0

    goto :goto_e

    :cond_1c
    const/4 v6, 0x0

    :goto_e
    move v7, v8

    goto/16 :goto_1
.end method

.method public composeAndAppend(Ljava/lang/CharSequence;ZZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .locals 11

    .line 1281
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    .line 1282
    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1283
    invoke-direct {p0, p1, v1, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->findNextCompBoundary(Ljava/lang/CharSequence;II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 1285
    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v4

    invoke-direct {p0, v2, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->findPreviousCompBoundary(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 1287
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v2

    add-int/2addr v4, v0

    add-int/lit8 v4, v4, 0x10

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1289
    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    invoke-virtual {v5, v4, v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1290
    invoke-virtual {p4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {p4, v4}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1291
    invoke-virtual {v5, p1, v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    .line 1292
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/4 v9, 0x1

    move-object v4, p0

    move v8, p3

    move-object v10, p4

    invoke-virtual/range {v4 .. v10}, Lcom/ibm/icu/impl/Normalizer2Impl;->compose(Ljava/lang/CharSequence;IIZZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z

    move v2, v0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v4, p3

    move-object v6, p4

    .line 1297
    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->compose(Ljava/lang/CharSequence;IIZZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z

    goto :goto_1

    .line 1299
    :cond_1
    invoke-virtual {p4, p1, v2, v3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    :goto_1
    return-void
.end method

.method public composeQuickCheck(Ljava/lang/CharSequence;IIZZ)I
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    .line 1184
    iget v3, v0, Lcom/ibm/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    move/from16 v6, p2

    move v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    move v10, v6

    :goto_1
    if-ne v10, v2, :cond_0

    shl-int/lit8 v1, v10, 0x1

    or-int/2addr v1, v8

    return v1

    .line 1202
    :cond_0
    invoke-interface {v1, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    if-lt v11, v3, :cond_d

    iget-object v12, v0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    int-to-char v13, v11

    invoke-virtual {v12, v13}, Lcom/ibm/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v12

    invoke-direct {p0, v12}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v14

    if-eqz v14, :cond_1

    goto/16 :goto_5

    .line 1206
    :cond_1
    invoke-static {v13}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v14

    if-nez v14, :cond_2

    goto :goto_3

    .line 1210
    :cond_2
    invoke-static {v11}, Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result v12

    if-eqz v12, :cond_3

    add-int/lit8 v12, v10, 0x1

    if-eq v12, v2, :cond_4

    .line 1211
    invoke-interface {v1, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 1212
    invoke-static {v13, v12}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v11

    goto :goto_2

    :cond_3
    if-ge v6, v10, :cond_4

    add-int/lit8 v12, v10, -0x1

    .line 1215
    invoke-interface {v1, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_4

    add-int/lit8 v10, v10, -0x1

    .line 1217
    invoke-static {v12, v13}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v11

    .line 1220
    :cond_4
    :goto_2
    invoke-virtual {p0, v11}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v12

    invoke-direct {p0, v12}, Lcom/ibm/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 1221
    invoke-static {v11}, Ljava/lang/Character;->charCount(I)I

    move-result v11

    add-int/2addr v10, v11

    goto :goto_1

    :cond_5
    :goto_3
    if-eq v10, v6, :cond_7

    add-int/lit8 v7, v10, -0x1

    .line 1230
    invoke-interface {v1, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v9

    if-eqz v9, :cond_6

    if-ge v6, v7, :cond_6

    add-int/lit8 v6, v7, -0x1

    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_6

    add-int/lit8 v7, v7, -0x1

    :cond_6
    move v6, v10

    const/4 v9, 0x0

    .line 1240
    :cond_7
    invoke-static {v11}, Ljava/lang/Character;->charCount(I)I

    move-result v11

    add-int/2addr v10, v11

    .line 1246
    invoke-direct {p0, v12}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v11

    if-eqz v11, :cond_c

    .line 1247
    invoke-static {v12}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v11

    if-eqz p4, :cond_8

    if-eqz v11, :cond_8

    if-nez v9, :cond_8

    if-ge v7, v6, :cond_8

    .line 1248
    invoke-virtual {p0, v1, v7, v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->getTrailCCFromCompYesAndZeroCC(Ljava/lang/CharSequence;II)I

    move-result v6

    if-le v6, v11, :cond_8

    goto :goto_4

    :cond_8
    if-le v9, v11, :cond_9

    if-nez v11, :cond_c

    :cond_9
    const v6, 0xff01

    if-ge v12, v6, :cond_b

    if-nez p5, :cond_a

    move v6, v10

    move v9, v11

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_a
    shl-int/lit8 v1, v7, 0x1

    return v1

    :cond_b
    move v6, v10

    move v9, v11

    goto/16 :goto_0

    :cond_c
    :goto_4
    shl-int/lit8 v1, v7, 0x1

    return v1

    :cond_d
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1
.end method

.method public decompose(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)I
    .locals 9

    .line 834
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/4 v1, 0x0

    move v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    move v6, p2

    :goto_1
    if-eq v6, p3, :cond_5

    .line 847
    invoke-interface {p1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-lt v3, v0, :cond_4

    iget-object v4, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    int-to-char v7, v3

    invoke-virtual {v4, v7}, Lcom/ibm/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMostDecompYesAndZeroCC(I)Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_3

    .line 851
    :cond_0
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_4

    .line 855
    :cond_1
    invoke-static {v3}, Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v4, v6, 0x1

    if-eq v4, p3, :cond_3

    .line 856
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 857
    invoke-static {v7, v4}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    goto :goto_2

    :cond_2
    if-ge p2, v6, :cond_3

    add-int/lit8 v4, v6, -0x1

    .line 860
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v6, v6, -0x1

    .line 862
    invoke-static {v4, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    .line 865
    :cond_3
    :goto_2
    invoke-virtual {p0, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->isMostDecompYesAndZeroCC(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 866
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v7

    add-int/2addr v6, v7

    goto :goto_1

    :cond_4
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_5
    :goto_4
    if-eq v6, p2, :cond_7

    if-eqz p4, :cond_6

    .line 875
    invoke-virtual {p4, p1, p2, v6}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_5

    :cond_6
    move v2, v6

    const/4 v5, 0x0

    :cond_7
    :goto_5
    if-ne v6, p3, :cond_8

    return v6

    .line 886
    :cond_8
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result p2

    add-int/2addr p2, v6

    if-eqz p4, :cond_9

    .line 888
    invoke-direct {p0, v3, v4, p4}, Lcom/ibm/icu/impl/Normalizer2Impl;->decompose(IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    goto :goto_0

    .line 890
    :cond_9
    invoke-virtual {p0, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 891
    invoke-static {v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v6

    if-le v5, v6, :cond_a

    if-nez v6, :cond_c

    :cond_a
    const/4 v5, 0x1

    if-gt v6, v5, :cond_b

    move v2, p2

    :cond_b
    move v5, v6

    goto/16 :goto_0

    :cond_c
    return v2
.end method

.method public decomposeAndAppend(Ljava/lang/CharSequence;ZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .locals 10

    .line 906
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 911
    invoke-virtual {p0, p1, v1, v0, p3}, Lcom/ibm/icu/impl/Normalizer2Impl;->decompose(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    return-void

    .line 915
    :cond_1
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p2

    .line 918
    invoke-virtual {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result v7

    move v2, v7

    move v3, v2

    :goto_0
    if-eqz v2, :cond_3

    .line 921
    invoke-static {p2}, Ljava/lang/Character;->charCount(I)I

    move-result p2

    add-int/2addr v1, p2

    if-lt v1, v0, :cond_2

    move v8, v2

    goto :goto_1

    .line 925
    :cond_2
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p2

    .line 926
    invoke-virtual {p0, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result v3

    move v9, v3

    move v3, v2

    move v2, v9

    goto :goto_0

    :cond_3
    move v8, v3

    :goto_1
    const/4 v5, 0x0

    move-object v3, p3

    move-object v4, p1

    move v6, v1

    .line 928
    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;IIII)V

    .line 929
    invoke-virtual {p3, p1, v1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    return-void
.end method

.method public decomposeShort(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .locals 2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 1646
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1647
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    add-int/2addr p2, v1

    .line 1648
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    invoke-direct {p0, v0, v1, p4}, Lcom/ibm/icu/impl/Normalizer2Impl;->decompose(IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public declared-synchronized ensureCanonIterData()Lcom/ibm/icu/impl/Normalizer2Impl;
    .locals 13

    monitor-enter p0

    .line 541
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonIterData:Lcom/ibm/icu/impl/Trie2_32;

    if-nez v0, :cond_c

    .line 542
    new-instance v0, Lcom/ibm/icu/impl/Trie2Writable;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/ibm/icu/impl/Trie2Writable;-><init>(II)V

    .line 543
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    .line 544
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v1}, Lcom/ibm/icu/impl/Trie2_16;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 546
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v3, v2, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v3, :cond_b

    .line 547
    iget v3, v2, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    if-eqz v3, :cond_0

    .line 548
    iget v4, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-gt v4, v3, :cond_1

    iget v4, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-ge v3, v4, :cond_1

    goto :goto_0

    .line 557
    :cond_1
    iget v4, v2, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    :goto_1
    iget v5, v2, Lcom/ibm/icu/impl/Trie2$Range;->endCodePoint:I

    if-gt v4, v5, :cond_0

    .line 558
    invoke-virtual {v0, v4}, Lcom/ibm/icu/impl/Trie2Writable;->get(I)I

    move-result v5

    .line 560
    iget v6, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v8, -0x80000000

    if-lt v3, v6, :cond_2

    or-int v6, v5, v8

    const v8, 0xfe00

    if-ge v3, v8, :cond_9

    or-int/2addr v6, v7

    goto/16 :goto_6

    .line 566
    :cond_2
    iget v6, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ge v3, v6, :cond_3

    or-int v6, v5, v7

    goto/16 :goto_6

    :cond_3
    move v6, v3

    move v7, v4

    .line 572
    :goto_2
    iget v9, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-gt v9, v6, :cond_4

    iget v9, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-ge v6, v9, :cond_4

    .line 573
    invoke-direct {p0, v7, v6}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v7

    .line 574
    invoke-virtual {p0, v7}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v6

    goto :goto_2

    .line 576
    :cond_4
    iget v9, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-gt v9, v6, :cond_8

    iget v9, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-ge v6, v9, :cond_8

    .line 578
    iget-object v9, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v10, v6, 0x1

    invoke-virtual {v9, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit8 v9, v6, 0x1f

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_6

    if-ne v4, v7, :cond_5

    .line 581
    iget-object v6, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    if-eqz v6, :cond_5

    or-int v6, v5, v8

    goto :goto_3

    :cond_5
    move v6, v5

    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_6
    move v6, v5

    :goto_4
    if-eqz v9, :cond_9

    add-int/2addr v9, v10

    .line 590
    iget-object v7, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->codePointAt(I)I

    move-result v7

    .line 591
    invoke-direct {p0, v0, v4, v7}, Lcom/ibm/icu/impl/Normalizer2Impl;->addToStartSet(Lcom/ibm/icu/impl/Trie2Writable;II)V

    .line 595
    iget v11, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt v10, v11, :cond_9

    .line 596
    :cond_7
    :goto_5
    invoke-static {v7}, Ljava/lang/Character;->charCount(I)I

    move-result v7

    add-int/2addr v10, v7

    if-ge v10, v9, :cond_9

    .line 597
    iget-object v7, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->codePointAt(I)I

    move-result v7

    .line 598
    invoke-virtual {v0, v7}, Lcom/ibm/icu/impl/Trie2Writable;->get(I)I

    move-result v11

    and-int v12, v11, v8

    if-nez v12, :cond_7

    or-int/2addr v11, v8

    .line 600
    invoke-virtual {v0, v7, v11}, Lcom/ibm/icu/impl/Trie2Writable;->set(II)Lcom/ibm/icu/impl/Trie2Writable;

    goto :goto_5

    .line 607
    :cond_8
    invoke-direct {p0, v0, v4, v7}, Lcom/ibm/icu/impl/Normalizer2Impl;->addToStartSet(Lcom/ibm/icu/impl/Trie2Writable;II)V

    move v6, v5

    :cond_9
    :goto_6
    if-eq v6, v5, :cond_a

    .line 611
    invoke-virtual {v0, v4, v6}, Lcom/ibm/icu/impl/Trie2Writable;->set(II)Lcom/ibm/icu/impl/Trie2Writable;

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 615
    :cond_b
    invoke-virtual {v0}, Lcom/ibm/icu/impl/Trie2Writable;->toTrie2_32()Lcom/ibm/icu/impl/Trie2_32;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonIterData:Lcom/ibm/icu/impl/Trie2_32;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 617
    :cond_c
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_8

    :goto_7
    throw v0

    :goto_8
    goto :goto_7
.end method

.method public getCC(I)I
    .locals 1

    const v0, 0xfe00

    if-lt p1, v0, :cond_0

    and-int/lit16 p1, p1, 0xff

    return p1

    .line 638
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt p1, v0, :cond_2

    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-gt v0, p1, :cond_1

    goto :goto_0

    .line 641
    :cond_1
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCCFromNoNo(I)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getCanonStartSet(ILcom/ibm/icu/text/UnicodeSet;)Z
    .locals 3

    .line 765
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonIterData:Lcom/ibm/icu/impl/Trie2_32;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_32;->get(I)I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 769
    :cond_0
    invoke-virtual {p2}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    const v1, 0x1fffff

    and-int/2addr v1, v0

    const/high16 v2, 0x200000

    and-int/2addr v2, v0

    if-eqz v2, :cond_1

    .line 772
    iget-object v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2, v1}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 774
    invoke-virtual {p2, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    :cond_2
    :goto_0
    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 777
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    if-ne v0, v1, :cond_3

    const v0, 0xac00

    add-int/lit16 p1, p1, -0x1100

    mul-int/lit16 p1, p1, 0x24c

    add-int/2addr p1, v0

    add-int/lit16 v0, p1, 0x24c

    sub-int/2addr v0, v1

    .line 780
    invoke-virtual {p2, p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->add(II)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_1

    .line 782
    :cond_3
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCompositionsList(I)I

    move-result p1

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->addComposites(ILcom/ibm/icu/text/UnicodeSet;)V

    :cond_4
    :goto_1
    return v1
.end method

.method public getCompQuickCheck(I)I
    .locals 1

    .line 623
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt p1, v0, :cond_2

    const v0, 0xff01

    if-gt v0, p1, :cond_0

    goto :goto_0

    .line 625
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_1

    const/4 p1, 0x2

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public getDecomposition(I)Ljava/lang/String;
    .locals 3

    const/4 v0, -0x1

    .line 717
    :goto_0
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    if-lt p1, v1, :cond_4

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 719
    :cond_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isHangul(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 722
    invoke-static {p1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl$Hangul;->decompose(ILjava/lang/Appendable;)I

    .line 723
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 724
    :cond_1
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 725
    invoke-direct {p0, p1, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v0

    move p1, v0

    goto :goto_0

    .line 729
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit8 v1, p1, 0x1f

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 734
    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/2addr v1, v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    if-gez v0, :cond_5

    const/4 p1, 0x0

    return-object p1

    .line 739
    :cond_5
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getFCD16(I)I
    .locals 1

    .line 654
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    return p1
.end method

.method public getFCD16FromSingleLead(C)I
    .locals 1

    .line 662
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result p1

    return p1
.end method

.method public declared-synchronized getFCDTrie()Lcom/ibm/icu/impl/Trie2_16;
    .locals 5

    monitor-enter p0

    .line 499
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    if-eqz v0, :cond_0

    .line 500
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 502
    :cond_0
    :try_start_1
    new-instance v0, Lcom/ibm/icu/impl/Trie2Writable;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/ibm/icu/impl/Trie2Writable;-><init>(II)V

    .line 503
    iget-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v1}, Lcom/ibm/icu/impl/Trie2_16;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 505
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v3, v2, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v3, :cond_2

    .line 507
    iget v3, v2, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    if-eqz v3, :cond_1

    .line 508
    iget v3, v2, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    iget v4, v2, Lcom/ibm/icu/impl/Trie2$Range;->endCodePoint:I

    iget v2, v2, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    invoke-direct {p0, v3, v4, v2, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->setFCD16FromNorm16(IIILcom/ibm/icu/impl/Trie2Writable;)V

    goto :goto_0

    :cond_2
    const v1, 0xd800

    :goto_1
    const v2, 0xdc00

    if-ge v1, v2, :cond_6

    .line 514
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/Trie2Writable;->get(I)I

    move-result v2

    .line 515
    iget-object v3, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/Trie2_16;->iteratorForLeadSurrogate(C)Ljava/util/Iterator;

    move-result-object v3

    .line 516
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 517
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/impl/Trie2$Range;

    iget v4, v4, Lcom/ibm/icu/impl/Trie2$Range;->value:I

    or-int/2addr v2, v4

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_5

    const/16 v3, 0xff

    if-le v2, v3, :cond_4

    and-int/lit16 v2, v2, 0xff

    or-int/lit16 v2, v2, 0x100

    .line 527
    :cond_4
    invoke-virtual {v0, v1, v2}, Lcom/ibm/icu/impl/Trie2Writable;->setForLeadSurrogateCodeUnit(CI)Lcom/ibm/icu/impl/Trie2Writable;

    :cond_5
    add-int/lit8 v1, v1, 0x1

    int-to-char v1, v1

    goto :goto_1

    .line 530
    :cond_6
    invoke-virtual {v0}, Lcom/ibm/icu/impl/Trie2Writable;->toTrie2_16()Lcom/ibm/icu/impl/Trie2_16;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public getNorm16(I)I
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    return p1
.end method

.method public getNormTrie()Lcom/ibm/icu/impl/Trie2_16;
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    return-object v0
.end method

.method getTrailCCFromCompYesAndZeroCC(Ljava/lang/CharSequence;II)I
    .locals 0

    add-int/lit8 p3, p3, -0x1

    if-ne p2, p3, :cond_0

    .line 1581
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    goto :goto_0

    .line 1583
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 1585
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p1

    .line 1586
    iget p2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-gt p1, p2, :cond_1

    const/4 p1, 0x0

    return p1

    .line 1589
    :cond_1
    iget-object p2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    shr-int/lit8 p1, p1, 0x8

    return p1
.end method

.method public hasCompBoundaryAfter(IZZ)Z
    .locals 4

    .line 1499
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    .line 1500
    invoke-static {v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isInert(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 1502
    :cond_0
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    const/4 v3, 0x0

    if-gt v0, v1, :cond_2

    .line 1505
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isHangul(I)Z

    move-result p2

    if-eqz p2, :cond_1

    int-to-char p1, p1

    invoke-static {p1}, Lcom/ibm/icu/impl/Normalizer2Impl$Hangul;->isHangulWithoutJamoT(C)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    return v2

    :cond_2
    if-eqz p3, :cond_3

    .line 1506
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    goto :goto_2

    :cond_3
    iget v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    :goto_2
    if-lt v0, v1, :cond_4

    return v3

    .line 1508
    :cond_4
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1509
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    goto :goto_0

    .line 1514
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit8 p3, p1, 0x1f

    if-eqz p3, :cond_6

    and-int/lit8 p3, p1, 0x60

    if-nez p3, :cond_6

    if-eqz p2, :cond_7

    const/16 p2, 0x1ff

    if-gt p1, p2, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :cond_7
    :goto_3
    return v2
.end method

.method public hasCompBoundaryBefore(I)Z
    .locals 1

    .line 1495
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    if-lt p1, v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(II)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public hasDecompBoundary(IZ)Z
    .locals 4

    .line 1460
    :goto_0
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_0

    return v1

    .line 1463
    :cond_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    .line 1464
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isHangul(I)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYesAndZeroCC(I)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const v2, 0xfe00

    const/4 v3, 0x0

    if-le v0, v2, :cond_2

    return v3

    .line 1468
    :cond_2
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1469
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    goto :goto_0

    .line 1472
    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    and-int/lit8 v0, p1, 0x1f

    if-nez v0, :cond_4

    return v3

    :cond_4
    if-nez p2, :cond_6

    const/16 p2, 0x1ff

    if-le p1, p2, :cond_5

    return v3

    :cond_5
    const/16 p2, 0xff

    if-gt p1, p2, :cond_6

    return v1

    :cond_6
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_8

    .line 1488
    iget-object p1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const p2, 0xff00

    and-int/2addr p1, p2

    if-nez p1, :cond_7

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    :cond_8
    :goto_1
    return v1
.end method

.method public hasFCDBoundaryAfter(I)Z
    .locals 1

    .line 1529
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_1

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public hasFCDBoundaryBefore(I)Z
    .locals 1

    const/16 v0, 0x300

    if-lt p1, v0, :cond_1

    .line 1527
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result p1

    const/16 v0, 0xff

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public isCanonSegmentStarter(I)Z
    .locals 1

    .line 752
    iget-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->canonIterData:Lcom/ibm/icu/impl/Trie2_32;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_32;->get(I)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isCompNo(I)Z
    .locals 1

    .line 631
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    if-gt v0, p1, :cond_0

    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isDecompInert(I)Z
    .locals 0

    .line 1492
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->isDecompYesAndZeroCC(I)Z

    move-result p1

    return p1
.end method

.method public isDecompYes(I)Z
    .locals 1

    .line 632
    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_1

    iget v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public isFCDInert(I)Z
    .locals 1

    .line 1532
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result p1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public load(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Normalizer2Impl;
    .locals 8

    .line 399
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 400
    sget-object v1, Lcom/ibm/icu/impl/Normalizer2Impl;->DATA_FORMAT:[B

    sget-object v2, Lcom/ibm/icu/impl/Normalizer2Impl;->IS_ACCEPTABLE:Lcom/ibm/icu/impl/Normalizer2Impl$IsAcceptable;

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/impl/ICUBinary;->readHeaderAndDataVersion(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->dataVersion:Lcom/ibm/icu/util/VersionInfo;

    .line 401
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 402
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    const/16 v2, 0xd

    if-le v0, v2, :cond_4

    .line 406
    new-array v3, v0, [I

    mul-int/lit8 v4, v0, 0x4

    const/4 v5, 0x0

    .line 407
    aput v4, v3, v5

    const/4 v4, 0x1

    const/4 v6, 0x1

    :goto_0
    if-ge v6, v0, :cond_0

    .line 409
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 412
    aget v0, v3, v0

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/16 v0, 0x9

    .line 413
    aget v0, v3, v0

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    const/16 v0, 0xa

    .line 415
    aget v0, v3, v0

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minYesNo:I

    const/16 v0, 0xb

    .line 416
    aget v0, v3, v0

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minNoNo:I

    const/16 v0, 0xc

    .line 417
    aget v0, v3, v0

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->limitNoNo:I

    .line 418
    aget v0, v3, v2

    iput v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    .line 421
    aget v0, v3, v5

    .line 422
    aget v2, v3, v4

    .line 423
    invoke-static {v1}, Lcom/ibm/icu/impl/Trie2_16;->createFromSerialized(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Trie2_16;

    move-result-object v4

    iput-object v4, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->normTrie:Lcom/ibm/icu/impl/Trie2_16;

    .line 424
    invoke-virtual {v4}, Lcom/ibm/icu/impl/Trie2_16;->getSerializedLength()I

    move-result v4

    sub-int v0, v2, v0

    if-gt v4, v0, :cond_3

    sub-int/2addr v0, v4

    .line 428
    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->skipBytes(I)I

    const/4 v0, 0x2

    .line 432
    aget v3, v3, v0

    sub-int/2addr v3, v2

    .line 433
    div-int/2addr v3, v0

    if-eqz v3, :cond_2

    .line 436
    new-array v0, v3, [C

    :goto_1
    if-ge v5, v3, :cond_1

    .line 438
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readChar()C

    move-result v2

    aput-char v2, v0, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 440
    :cond_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    iput-object v1, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    const v0, 0xfe00

    .line 441
    iget v2, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    .line 443
    :cond_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-object p0

    .line 426
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Normalizer2 data: not enough bytes for normTrie"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 404
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Normalizer2 data: not enough indexes"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 446
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public load(Ljava/lang/String;)Lcom/ibm/icu/impl/Normalizer2Impl;
    .locals 0

    .line 450
    invoke-static {p1}, Lcom/ibm/icu/impl/ICUData;->getRequiredStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->load(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Normalizer2Impl;

    move-result-object p1

    return-object p1
.end method

.method public makeFCD(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)I
    .locals 10

    const/4 v0, 0x0

    move v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    move v5, p2

    :goto_1
    const/16 v6, 0xff

    if-eq v5, p3, :cond_5

    .line 1323
    invoke-interface {p1, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v7, 0x300

    if-ge v2, v7, :cond_0

    xor-int/lit8 v3, v2, -0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1326
    :cond_0
    iget-object v4, p0, Lcom/ibm/icu/impl/Normalizer2Impl;->fcdTrie:Lcom/ibm/icu/impl/Trie2_16;

    int-to-char v7, v2

    invoke-virtual {v4, v7}, Lcom/ibm/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v4

    if-gt v4, v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    :goto_2
    move v3, v4

    goto :goto_1

    .line 1329
    :cond_1
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->isSurrogate(C)Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_4

    .line 1333
    :cond_2
    invoke-static {v2}, Lcom/ibm/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result v4

    if-eqz v4, :cond_3

    add-int/lit8 v4, v5, 0x1

    if-eq v4, p3, :cond_4

    .line 1334
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1335
    invoke-static {v7, v4}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    goto :goto_3

    :cond_3
    if-ge p2, v5, :cond_4

    add-int/lit8 v4, v5, -0x1

    .line 1338
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_4

    add-int/lit8 v5, v5, -0x1

    .line 1340
    invoke-static {v4, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    .line 1343
    :cond_4
    :goto_3
    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v4

    if-gt v4, v6, :cond_5

    .line 1345
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    add-int/2addr v5, v3

    goto :goto_2

    :cond_5
    :goto_4
    const/4 v7, 0x1

    if-eq v5, p2, :cond_c

    if-ne v5, p3, :cond_6

    if-eqz p4, :cond_d

    .line 1355
    invoke-virtual {p4, p1, p2, v5}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_6

    :cond_6
    if-gez v3, :cond_9

    xor-int/lit8 v1, v3, -0x1

    int-to-char v1, v1

    .line 1363
    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16FromSingleLead(C)I

    move-result v1

    if-le v1, v7, :cond_7

    add-int/lit8 v3, v5, -0x1

    move v9, v3

    move v3, v1

    move v1, v9

    goto :goto_5

    :cond_7
    move v3, v1

    :cond_8
    move v1, v5

    goto :goto_5

    :cond_9
    add-int/lit8 v1, v5, -0x1

    .line 1369
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_a

    if-ge p2, v1, :cond_a

    add-int/lit8 v8, v1, -0x1

    invoke-interface {p1, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v8

    if-eqz v8, :cond_a

    add-int/lit8 v1, v1, -0x1

    .line 1375
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    add-int/lit8 v8, v1, 0x1

    invoke-interface {p1, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/ibm/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v3

    :cond_a
    if-le v3, v7, :cond_8

    :goto_5
    if-eqz p4, :cond_b

    .line 1385
    invoke-virtual {p4, p1, p2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1386
    invoke-virtual {p4, p1, v1, v5}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    :cond_b
    move p2, v5

    goto :goto_7

    :cond_c
    if-ne v5, p3, :cond_e

    :cond_d
    :goto_6
    return v5

    .line 1394
    :cond_e
    :goto_7
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v5, v8

    and-int/2addr v3, v6

    shr-int/lit8 v6, v4, 0x8

    if-gt v3, v6, :cond_11

    and-int/lit16 p2, v4, 0xff

    if-gt p2, v7, :cond_f

    move v1, v5

    :cond_f
    if-eqz p4, :cond_10

    .line 1403
    invoke-virtual {p4, v2}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->appendZeroCC(I)V

    :cond_10
    move v3, v4

    move p2, v5

    goto/16 :goto_0

    :cond_11
    if-nez p4, :cond_12

    return v1

    :cond_12
    sub-int/2addr p2, v1

    .line 1415
    invoke-virtual {p4, p2}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1420
    invoke-direct {p0, p1, v5, p3}, Lcom/ibm/icu/impl/Normalizer2Impl;->findNextFCDBoundary(Ljava/lang/CharSequence;II)I

    move-result p2

    .line 1425
    invoke-virtual {p0, p1, v1, p2, p4}, Lcom/ibm/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    move v1, p2

    const/4 v3, 0x0

    goto/16 :goto_0
.end method

.method public makeFCDAndAppend(Ljava/lang/CharSequence;ZLcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .locals 7

    .line 1433
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1434
    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1435
    invoke-direct {p0, p1, v2, v0}, Lcom/ibm/icu/impl/Normalizer2Impl;->findNextFCDBoundary(Ljava/lang/CharSequence;II)I

    move-result v1

    if-eqz v1, :cond_0

    .line 1437
    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/ibm/icu/impl/Normalizer2Impl;->findPreviousFCDBoundary(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 1439
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v3

    add-int/2addr v5, v1

    add-int/lit8 v5, v5, 0x10

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1441
    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    invoke-virtual {v4, v5, v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1442
    invoke-virtual {p3}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p3, v5}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1443
    invoke-virtual {v4, p1, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1444
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {p0, v4, v2, v3, p3}, Lcom/ibm/icu/impl/Normalizer2Impl;->makeFCD(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    move v2, v1

    :cond_0
    if-eqz p2, :cond_1

    .line 1449
    invoke-virtual {p0, p1, v2, v0, p3}, Lcom/ibm/icu/impl/Normalizer2Impl;->makeFCD(Ljava/lang/CharSequence;IILcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    goto :goto_0

    .line 1451
    :cond_1
    invoke-virtual {p3, p1, v2, v0}, Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Lcom/ibm/icu/impl/Normalizer2Impl$ReorderingBuffer;

    :goto_0
    return-void
.end method
