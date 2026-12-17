.class public final Lcom/ibm/icu/impl/UCaseProps;
.super Ljava/lang/Object;
.source "UCaseProps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/UCaseProps$ContextIterator;,
        Lcom/ibm/icu/impl/UCaseProps$IsAcceptable;
    }
.end annotation


# static fields
.field private static final ABOVE:I = 0x20

.field private static final CASE_IGNORABLE:I = 0x40

.field private static final CLOSURE_MAX_LENGTH:I = 0xf

.field private static final DATA_FILE_NAME:Ljava/lang/String; = "ucase.icu"

.field private static final DATA_NAME:Ljava/lang/String; = "ucase"

.field private static final DATA_TYPE:Ljava/lang/String; = "icu"

.field private static final DELTA_SHIFT:I = 0x6

.field private static final DOT_MASK:I = 0x30

.field private static final EXCEPTION:I = 0x8

.field private static final EXC_CASE_IGNORABLE:I = 0x800

.field private static final EXC_CLOSURE:I = 0x6

.field private static final EXC_CONDITIONAL_FOLD:I = 0x8000

.field private static final EXC_CONDITIONAL_SPECIAL:I = 0x4000

.field private static final EXC_DOT_SHIFT:I = 0x8

.field private static final EXC_DOUBLE_SLOTS:I = 0x100

.field private static final EXC_FOLD:I = 0x1

.field private static final EXC_FULL_MAPPINGS:I = 0x7

.field private static final EXC_LOWER:I = 0x0

.field private static final EXC_SHIFT:I = 0x4

.field private static final EXC_TITLE:I = 0x3

.field private static final EXC_UPPER:I = 0x2

.field private static final FMT:[B

.field private static final FOLD_CASE_OPTIONS_MASK:I = 0xff

.field private static final FULL_LOWER:I = 0xf

.field public static final INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

.field private static final IX_EXC_LENGTH:I = 0x3

.field private static final IX_TOP:I = 0x10

.field private static final IX_TRIE_SIZE:I = 0x2

.field private static final IX_UNFOLD_LENGTH:I = 0x4

.field private static final LOC_LITHUANIAN:I = 0x3

.field private static final LOC_ROOT:I = 0x1

.field private static final LOC_TURKISH:I = 0x2

.field private static final LOC_UNKNOWN:I = 0x0

.field public static final LOWER:I = 0x1

.field public static final MAX_STRING_LENGTH:I = 0x1f

.field public static final NONE:I = 0x0

.field private static final OTHER_ACCENT:I = 0x30

.field private static final SENSITIVE:I = 0x4

.field private static final SOFT_DOTTED:I = 0x10

.field public static final TITLE:I = 0x3

.field public static final TYPE_MASK:I = 0x3

.field private static final UNFOLD_ROWS:I = 0x0

.field private static final UNFOLD_ROW_WIDTH:I = 0x1

.field private static final UNFOLD_STRING_WIDTH:I = 0x2

.field public static final UPPER:I = 0x2

.field public static final dummyStringBuilder:Ljava/lang/StringBuilder;

.field private static final flagsOffset:[B

.field private static final iDot:Ljava/lang/String; = "i\u0307"

.field private static final iDotAcute:Ljava/lang/String; = "i\u0307\u0301"

.field private static final iDotGrave:Ljava/lang/String; = "i\u0307\u0300"

.field private static final iDotTilde:Ljava/lang/String; = "i\u0307\u0303"

.field private static final iOgonekDot:Ljava/lang/String; = "\u012f\u0307"

.field private static final jDot:Ljava/lang/String; = "j\u0307"

.field private static final rootLocCache:[I


# instance fields
.field private exceptions:[C

.field private indexes:[I

.field private trie:Lcom/ibm/icu/impl/Trie2_16;

.field private unfold:[C


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 133
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/impl/UCaseProps;->flagsOffset:[B

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v0, v1, v2

    .line 1262
    sput-object v1, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    .line 1272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 1334
    fill-array-data v0, :array_1

    sput-object v0, Lcom/ibm/icu/impl/UCaseProps;->FMT:[B

    .line 1444
    :try_start_0
    new-instance v0, Lcom/ibm/icu/impl/UCaseProps;

    invoke-direct {v0}, Lcom/ibm/icu/impl/UCaseProps;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1446
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
        0x1t
        0x2t
        0x1t
        0x2t
        0x2t
        0x3t
        0x1t
        0x2t
        0x2t
        0x3t
        0x2t
        0x3t
        0x3t
        0x4t
        0x1t
        0x2t
        0x2t
        0x3t
        0x2t
        0x3t
        0x3t
        0x4t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x1t
        0x2t
        0x2t
        0x3t
        0x2t
        0x3t
        0x3t
        0x4t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x1t
        0x2t
        0x2t
        0x3t
        0x2t
        0x3t
        0x3t
        0x4t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x4t
        0x5t
        0x5t
        0x6t
        0x5t
        0x6t
        0x6t
        0x7t
        0x1t
        0x2t
        0x2t
        0x3t
        0x2t
        0x3t
        0x3t
        0x4t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x4t
        0x5t
        0x5t
        0x6t
        0x5t
        0x6t
        0x6t
        0x7t
        0x2t
        0x3t
        0x3t
        0x4t
        0x3t
        0x4t
        0x4t
        0x5t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x4t
        0x5t
        0x5t
        0x6t
        0x5t
        0x6t
        0x6t
        0x7t
        0x3t
        0x4t
        0x4t
        0x5t
        0x4t
        0x5t
        0x5t
        0x6t
        0x4t
        0x5t
        0x5t
        0x6t
        0x5t
        0x6t
        0x6t
        0x7t
        0x4t
        0x5t
        0x5t
        0x6t
        0x5t
        0x6t
        0x6t
        0x7t
        0x5t
        0x6t
        0x6t
        0x7t
        0x6t
        0x7t
        0x7t
        0x8t
    .end array-data

    :array_1
    .array-data 1
        0x63t
        0x41t
        0x53t
        0x45t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "data/icudt48b/ucase.icu"

    .line 40
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->getRequiredStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 41
    new-instance v1, Ljava/io/BufferedInputStream;

    const/16 v2, 0x1000

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 42
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/UCaseProps;->readData(Ljava/io/InputStream;)V

    .line 43
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    .line 44
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method private static final getCaseLocale(Lcom/ibm/icu/util/ULocale;[I)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 640
    aget v1, p1, v0

    if-eqz v1, :cond_0

    return v1

    :cond_0
    const/4 v1, 0x1

    .line 646
    invoke-virtual {p0}, Lcom/ibm/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v2, "tr"

    .line 647
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string/jumbo v2, "tur"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "az"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "aze"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "lt"

    .line 649
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "lit"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_2
    const/4 v1, 0x3

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v1, 0x2

    :cond_4
    :goto_1
    if-eqz p1, :cond_5

    .line 654
    aput v1, p1, v0

    :cond_5
    return v1
.end method

.method private static final getDelta(I)I
    .locals 0

    int-to-short p0, p0

    shr-int/lit8 p0, p0, 0x6

    return p0
.end method

.method private static final getExceptionsOffset(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private final getSlotValue(III)I
    .locals 1

    and-int/lit16 v0, p1, 0x100

    if-nez v0, :cond_0

    .line 185
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/UCaseProps;->slotOffset(II)B

    move-result p1

    add-int/2addr p3, p1

    .line 186
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    aget-char p1, p1, p3

    goto :goto_0

    .line 188
    :cond_0
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/UCaseProps;->slotOffset(II)B

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p3, p1

    .line 189
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 p2, p3, 0x1

    aget-char p3, p1, p3

    shl-int/lit8 p3, p3, 0x10

    .line 190
    aget-char p1, p1, p2

    or-int/2addr p1, p3

    :goto_0
    return p1
.end method

.method private final getSlotValueAndOffset(III)J
    .locals 4

    and-int/lit16 v0, p1, 0x100

    if-nez v0, :cond_0

    .line 171
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/UCaseProps;->slotOffset(II)B

    move-result p1

    add-int/2addr p3, p1

    .line 172
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    aget-char p1, p1, p3

    int-to-long p1, p1

    goto :goto_0

    .line 174
    :cond_0
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/UCaseProps;->slotOffset(II)B

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p3, p1

    .line 175
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 p2, p3, 0x1

    aget-char p3, p1, p3

    int-to-long v0, p3

    const/16 p3, 0x10

    shl-long/2addr v0, p3

    .line 176
    aget-char p1, p1, p2

    int-to-long v2, p1

    or-long/2addr v0, v2

    move p3, p2

    move-wide p1, v0

    :goto_0
    int-to-long v0, p3

    const/16 p3, 0x20

    shl-long/2addr v0, p3

    or-long/2addr p1, v0

    return-wide p1
.end method

.method private static final getTypeFromProps(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method private static final hasSlot(II)Z
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final isFollowedByCasedLetter(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;I)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 667
    :cond_0
    invoke-interface {p1, p2}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->reset(I)V

    :goto_0
    invoke-interface {p1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->next()I

    move-result p2

    if-ltz p2, :cond_2

    .line 668
    invoke-virtual {p0, p2}, Lcom/ibm/icu/impl/UCaseProps;->getTypeOrIgnorable(I)I

    move-result p2

    and-int/lit8 v1, p2, 0x4

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v0
.end method

.method private final isFollowedByDotAbove(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 788
    invoke-interface {p1, v1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->reset(I)V

    :cond_1
    invoke-interface {p1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->next()I

    move-result v2

    if-ltz v2, :cond_3

    const/16 v3, 0x307

    if-ne v2, v3, :cond_2

    return v1

    .line 792
    :cond_2
    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/UCaseProps;->getDotType(I)I

    move-result v2

    const/16 v3, 0x30

    if-eq v2, v3, :cond_1

    :cond_3
    return v0
.end method

.method private final isFollowedByMoreAbove(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 767
    invoke-interface {p1, v1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->reset(I)V

    :cond_1
    invoke-interface {p1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->next()I

    move-result v2

    if-ltz v2, :cond_3

    .line 768
    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/UCaseProps;->getDotType(I)I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_2

    return v1

    :cond_2
    const/16 v3, 0x30

    if-eq v2, v3, :cond_1

    :cond_3
    return v0
.end method

.method private final isPrecededBySoftDotted(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, -0x1

    .line 690
    invoke-interface {p1, v1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->reset(I)V

    :cond_1
    invoke-interface {p1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->next()I

    move-result v1

    if-ltz v1, :cond_3

    .line 691
    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/UCaseProps;->getDotType(I)I

    move-result v1

    const/16 v2, 0x10

    if-ne v1, v2, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/16 v2, 0x30

    if-eq v1, v2, :cond_1

    :cond_3
    return v0
.end method

.method private final isPrecededBy_I(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, -0x1

    .line 745
    invoke-interface {p1, v1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->reset(I)V

    :cond_1
    invoke-interface {p1}, Lcom/ibm/icu/impl/UCaseProps$ContextIterator;->next()I

    move-result v1

    if-ltz v1, :cond_3

    const/16 v2, 0x49

    if-ne v1, v2, :cond_2

    const/4 p1, 0x1

    return p1

    .line 749
    :cond_2
    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/UCaseProps;->getDotType(I)I

    move-result v1

    const/16 v2, 0x30

    if-eq v1, v2, :cond_1

    :cond_3
    return v0
.end method

.method private static final propsHasException(I)Z
    .locals 0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final readData(Ljava/io/InputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 51
    sget-object p1, Lcom/ibm/icu/impl/UCaseProps;->FMT:[B

    new-instance v1, Lcom/ibm/icu/impl/UCaseProps$IsAcceptable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/ibm/icu/impl/UCaseProps$IsAcceptable;-><init>(Lcom/ibm/icu/impl/UCaseProps;Lcom/ibm/icu/impl/UCaseProps$1;)V

    invoke-static {v0, p1, v1}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    .line 55
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    const/16 v1, 0x10

    if-lt p1, v1, :cond_4

    .line 59
    new-array v1, p1, [I

    iput-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->indexes:[I

    const/4 v2, 0x0

    .line 61
    aput p1, v1, v2

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 63
    iget-object v3, p0, Lcom/ibm/icu/impl/UCaseProps;->indexes:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/Trie2_16;->createFromSerialized(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Trie2_16;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    .line 68
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->indexes:[I

    const/4 v3, 0x2

    aget v1, v1, v3

    .line 69
    invoke-virtual {p1}, Lcom/ibm/icu/impl/Trie2_16;->getSerializedLength()I

    move-result p1

    if-gt p1, v1, :cond_3

    sub-int/2addr v1, p1

    .line 74
    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 77
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->indexes:[I

    const/4 v1, 0x3

    aget p1, p1, v1

    if-lez p1, :cond_1

    .line 79
    new-array v1, p1, [C

    iput-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p1, :cond_1

    .line 81
    iget-object v3, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v4

    aput-char v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 86
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->indexes:[I

    const/4 v1, 0x4

    aget p1, p1, v1

    if-lez p1, :cond_2

    .line 88
    new-array v1, p1, [C

    iput-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    :goto_2
    if-ge v2, p1, :cond_2

    .line 90
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-void

    .line 71
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string/jumbo v0, "ucase.icu: not enough bytes for the trie"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "indexes[0] too small in ucase.icu"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method private static final slotOffset(II)B
    .locals 2

    .line 156
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->flagsOffset:[B

    const/4 v1, 0x1

    shl-int p1, v1, p1

    sub-int/2addr p1, v1

    and-int/2addr p0, p1

    aget-byte p0, v0, p0

    return p0
.end method

.method private final strcmpMax(Ljava/lang/String;II)I
    .locals 6

    .line 376
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p3, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x1

    .line 380
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 381
    iget-object v4, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    add-int/lit8 v5, p2, 0x1

    aget-char p2, v4, p2

    if-nez p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    sub-int/2addr v2, p2

    if-eqz v2, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, -0x1

    if-gtz v0, :cond_4

    if-eqz p3, :cond_3

    .line 392
    aget-char p1, v4, v5

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    neg-int p1, p3

    return p1

    :cond_3
    :goto_1
    return v1

    :cond_4
    move v2, v3

    move p2, v5

    goto :goto_0
.end method

.method private final toUpperOrTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[IZ)I
    .locals 6

    .line 981
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 982
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 983
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result p2

    if-ne p2, v2, :cond_0

    .line 984
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result p2

    add-int/2addr p2, p1

    goto/16 :goto_2

    :cond_0
    move p2, p1

    goto/16 :goto_2

    .line 987
    :cond_1
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 988
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v3, v0, 0x1

    aget-char v0, v1, v0

    and-int/lit16 v1, v0, 0x4000

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v1, :cond_3

    .line 995
    invoke-static {p4, p5}, Lcom/ibm/icu/impl/UCaseProps;->getCaseLocale(Lcom/ibm/icu/util/ULocale;[I)I

    move-result p3

    if-ne p3, v5, :cond_2

    const/16 p4, 0x69

    if-ne p1, p4, :cond_2

    const/16 p1, 0x130

    return p1

    :cond_2
    if-ne p3, v4, :cond_5

    const/16 p3, 0x307

    if-ne p1, p3, :cond_5

    .line 1010
    invoke-direct {p0, p2}, Lcom/ibm/icu/impl/UCaseProps;->isPrecededBySoftDotted(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z

    move-result p2

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    return p1

    :cond_3
    const/4 p2, 0x7

    .line 1024
    invoke-static {v0, p2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p4

    if-eqz p4, :cond_5

    .line 1025
    invoke-direct {p0, v0, p2, v3}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValueAndOffset(III)J

    move-result-wide p4

    long-to-int p2, p4

    const v1, 0xffff

    and-int/2addr p2, v1

    const/16 v1, 0x20

    shr-long/2addr p4, v1

    long-to-int p5, p4

    add-int/2addr p5, v2

    and-int/lit8 p4, p2, 0xf

    add-int/2addr p5, p4

    shr-int/lit8 p2, p2, 0x4

    and-int/lit8 p4, p2, 0xf

    add-int/2addr p5, p4

    shr-int/lit8 p2, p2, 0x4

    if-eqz p6, :cond_4

    goto :goto_0

    :cond_4
    and-int/lit8 p4, p2, 0xf

    add-int/2addr p5, p4

    shr-int/lit8 p2, p2, 0x4

    :goto_0
    and-int/lit8 p2, p2, 0xf

    if-eqz p2, :cond_5

    .line 1047
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-virtual {p3, p1, p5, p2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return p2

    :cond_5
    if-nez p6, :cond_6

    .line 1054
    invoke-static {v0, v4}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_1

    .line 1056
    :cond_6
    invoke-static {v0, v5}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p2

    if-eqz p2, :cond_8

    const/4 v4, 0x2

    .line 1062
    :goto_1
    invoke-direct {p0, v0, v4, v3}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p2

    :goto_2
    if-ne p2, p1, :cond_7

    xor-int/lit8 p2, p2, -0x1

    :cond_7
    return p2

    :cond_8
    xor-int/lit8 p1, p1, -0x1

    return p1
.end method


# virtual methods
.method public final addCaseClosure(ILcom/ibm/icu/text/UnicodeSet;)V
    .locals 7

    const/16 v0, 0x69

    const/16 v1, 0x49

    if-eq p1, v1, :cond_9

    if-eq p1, v0, :cond_8

    const/16 v0, 0x130

    if-eq p1, v0, :cond_7

    const/16 v0, 0x131

    if-eq p1, v0, :cond_6

    .line 289
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 290
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 291
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v1

    if-eqz v1, :cond_6

    .line 293
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result v0

    if-eqz v0, :cond_6

    add-int/2addr p1, v0

    .line 295
    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto/16 :goto_3

    .line 303
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result p1

    .line 305
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v1, p1, 0x1

    aget-char p1, v0, p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-gt v2, v3, :cond_2

    .line 312
    invoke-static {p1, v2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 314
    invoke-direct {p0, p1, v2, v1}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result v3

    .line 315
    invoke-virtual {p2, v3}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x6

    .line 320
    invoke-static {p1, v2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v3

    const/16 v4, 0x20

    if-eqz v3, :cond_3

    .line 322
    invoke-direct {p0, p1, v2, v1}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValueAndOffset(III)J

    move-result-wide v2

    long-to-int v5, v2

    and-int/lit8 v5, v5, 0xf

    shr-long/2addr v2, v4

    long-to-int v3, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_1
    const/4 v2, 0x7

    .line 331
    invoke-static {p1, v2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 333
    invoke-direct {p0, p1, v2, v1}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValueAndOffset(III)J

    move-result-wide v1

    long-to-int p1, v1

    shr-long/2addr v1, v4

    long-to-int v2, v1

    add-int/lit8 v2, v2, 0x1

    const v1, 0xffff

    and-int/2addr p1, v1

    and-int/lit8 v1, p1, 0xf

    add-int/2addr v2, v1

    shr-int/lit8 p1, p1, 0x4

    and-int/lit8 v1, p1, 0xf

    if-eqz v1, :cond_4

    .line 348
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-direct {v3, v4, v2, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p2, v3}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    add-int/2addr v2, v1

    :cond_4
    shr-int/lit8 p1, p1, 0x4

    and-int/lit8 v1, p1, 0xf

    add-int/2addr v2, v1

    shr-int/lit8 p1, p1, 0x4

    add-int v3, v2, p1

    :cond_5
    :goto_2
    if-ge v0, v5, :cond_6

    .line 363
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    array-length v1, p1

    invoke-static {p1, v3, v1, v0}, Lcom/ibm/icu/text/UTF16;->charAt([CIII)I

    move-result p1

    .line 364
    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    .line 362
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result p1

    add-int/2addr v0, p1

    goto :goto_2

    :cond_6
    :goto_3
    return-void

    :cond_7
    const-string p1, "i\u0307"

    .line 279
    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    return-void

    .line 275
    :cond_8
    invoke-virtual {p2, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    return-void

    .line 272
    :cond_9
    invoke-virtual {p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public final addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 3

    .line 107
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/Trie2_16;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 109
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v2, v1, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v2, :cond_0

    .line 110
    iget v1, v1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final addStringCaseClosure(Ljava/lang/String;Lcom/ibm/icu/text/UnicodeSet;)Z
    .locals 11

    .line 413
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    .line 416
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_1

    return v1

    .line 428
    :cond_1
    iget-object v3, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    aget-char v4, v3, v1

    .line 429
    aget-char v5, v3, v2

    const/4 v6, 0x2

    .line 430
    aget-char v3, v3, v6

    if-le v0, v3, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v4, :cond_6

    add-int v7, v0, v4

    .line 442
    div-int/2addr v7, v6

    add-int/lit8 v8, v7, 0x1

    mul-int v9, v8, v5

    .line 444
    invoke-direct {p0, p1, v9, v3}, Lcom/ibm/icu/impl/UCaseProps;->strcmpMax(Ljava/lang/String;II)I

    move-result v10

    if-nez v10, :cond_4

    :goto_1
    if-ge v3, v5, :cond_3

    .line 450
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->unfold:[C

    add-int v0, v9, v3

    aget-char v0, p1, v0

    if-eqz v0, :cond_3

    .line 451
    array-length v0, p1

    invoke-static {p1, v9, v0, v3}, Lcom/ibm/icu/text/UTF16;->charAt([CIII)I

    move-result p1

    .line 452
    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    .line 453
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/impl/UCaseProps;->addCaseClosure(ILcom/ibm/icu/text/UnicodeSet;)V

    .line 450
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result p1

    add-int/2addr v3, p1

    goto :goto_1

    :cond_3
    return v2

    :cond_4
    if-gez v10, :cond_5

    move v4, v7

    goto :goto_0

    :cond_5
    move v0, v8

    goto :goto_0

    :cond_6
    :goto_2
    return v1
.end method

.method public final fold(II)I
    .locals 5

    .line 1130
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 1131
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1132
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result p2

    const/4 v1, 0x2

    if-lt p2, v1, :cond_6

    .line 1133
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result p2

    add-int/2addr p1, p2

    goto :goto_1

    .line 1136
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 1137
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v2, v0, 0x1

    aget-char v0, v1, v0

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_4

    and-int/lit16 p2, p2, 0xff

    const/16 v1, 0x69

    const/16 v3, 0x130

    const/16 v4, 0x49

    if-nez p2, :cond_2

    if-ne p1, v4, :cond_1

    return v1

    :cond_1
    if-ne p1, v3, :cond_4

    return p1

    :cond_2
    if-ne p1, v4, :cond_3

    const/16 p1, 0x131

    return p1

    :cond_3
    if-ne p1, v3, :cond_4

    return v1

    :cond_4
    const/4 p2, 0x1

    .line 1161
    invoke-static {v0, p2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    goto :goto_0

    .line 1163
    :cond_5
    invoke-static {v0, v3}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p2

    if-eqz p2, :cond_6

    const/4 p2, 0x0

    .line 1168
    :goto_0
    invoke-direct {p0, v0, p2, v2}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p1

    :cond_6
    :goto_1
    return p1
.end method

.method public final getDotType(I)I
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    .line 488
    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v0

    if-nez v0, :cond_0

    and-int/lit8 p1, p1, 0x30

    return p1

    .line 491
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result p1

    aget-char p1, v0, p1

    shr-int/lit8 p1, p1, 0x8

    and-int/lit8 p1, p1, 0x30

    return p1
.end method

.method public final getType(I)I
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result p1

    return p1
.end method

.method public final getTypeOrIgnorable(I)I
    .locals 2

    .line 473
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    .line 474
    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v0

    .line 475
    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 476
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-static {p1}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result p1

    aget-char p1, v1, p1

    and-int/lit16 p1, p1, 0x800

    if-eqz p1, :cond_1

    :goto_0
    or-int/lit8 v0, v0, 0x4

    goto :goto_1

    :cond_0
    if-nez v0, :cond_1

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method public final hasBinaryProperty(II)Z
    .locals 9

    const/16 v0, 0x16

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p2, v0, :cond_c

    const/16 v0, 0x1b

    if-eq p2, v0, :cond_b

    const/16 v0, 0x1e

    const/4 v3, 0x2

    if-eq p2, v0, :cond_9

    const/16 v0, 0x22

    if-eq p2, v0, :cond_8

    const/16 v0, 0x37

    if-eq p2, v0, :cond_5

    packed-switch p2, :pswitch_data_0

    return v2

    .line 1307
    :pswitch_0
    sget-object p2, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v5, 0x0

    .line 1308
    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p1

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 1304
    :pswitch_1
    sget-object p2, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v5, 0x0

    .line 1305
    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullUpper(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p1

    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 1301
    :pswitch_2
    sget-object p2, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v5, 0x0

    .line 1302
    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p1

    if-ltz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return v1

    .line 1287
    :pswitch_3
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->getTypeOrIgnorable(I)I

    move-result p1

    shr-int/2addr p1, v3

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    return v1

    .line 1285
    :pswitch_4
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->getType(I)I

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    return v1

    .line 1311
    :cond_5
    sget-object p2, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v5, 0x0

    .line 1312
    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p2

    if-gez p2, :cond_7

    const/4 v5, 0x0

    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullUpper(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p2

    if-gez p2, :cond_7

    const/4 v5, 0x0

    sget-object v6, Lcom/ibm/icu/impl/UCaseProps;->dummyStringBuilder:Ljava/lang/StringBuilder;

    sget-object v7, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    sget-object v8, Lcom/ibm/icu/impl/UCaseProps;->rootLocCache:[I

    move-object v3, p0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/UCaseProps;->toFullTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result p1

    if-ltz p1, :cond_6

    goto :goto_5

    :cond_6
    const/4 v1, 0x0

    :cond_7
    :goto_5
    return v1

    .line 1283
    :cond_8
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->isCaseSensitive(I)Z

    move-result p1

    return p1

    .line 1279
    :cond_9
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->getType(I)I

    move-result p1

    if-ne v3, p1, :cond_a

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    return v1

    .line 1281
    :cond_b
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->isSoftDotted(I)Z

    move-result p1

    return p1

    .line 1277
    :cond_c
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->getType(I)I

    move-result p1

    if-ne v1, p1, :cond_d

    goto :goto_7

    :cond_d
    const/4 v1, 0x0

    :goto_7
    return v1

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final isCaseSensitive(I)Z
    .locals 1

    .line 500
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final isSoftDotted(I)Z
    .locals 1

    .line 496
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->getDotType(I)I

    move-result p1

    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final toFullFolding(ILjava/lang/StringBuilder;I)I
    .locals 7

    .line 1193
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 1194
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_1

    .line 1195
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result p2

    if-lt p2, v2, :cond_0

    .line 1196
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result p2

    add-int/2addr p2, p1

    goto :goto_1

    :cond_0
    move p2, p1

    goto :goto_1

    .line 1199
    :cond_1
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 1200
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v3, v0, 0x1

    aget-char v0, v1, v0

    const v1, 0x8000

    and-int/2addr v1, v0

    const/4 v4, 0x1

    if-eqz v1, :cond_5

    and-int/lit16 p3, p3, 0xff

    const/16 v1, 0x69

    const/16 v5, 0x130

    const/16 v6, 0x49

    if-nez p3, :cond_3

    if-ne p1, v6, :cond_2

    return v1

    :cond_2
    if-ne p1, v5, :cond_6

    const-string p1, "i\u0307"

    .line 1214
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v2

    :cond_3
    if-ne p1, v6, :cond_4

    const/16 p1, 0x131

    return p1

    :cond_4
    if-ne p1, v5, :cond_6

    return v1

    :cond_5
    const/4 p3, 0x7

    .line 1227
    invoke-static {v0, p3}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1228
    invoke-direct {p0, v0, p3, v3}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValueAndOffset(III)J

    move-result-wide v1

    long-to-int p3, v1

    const v5, 0xffff

    and-int/2addr p3, v5

    const/16 v5, 0x20

    shr-long/2addr v1, v5

    long-to-int v2, v1

    add-int/2addr v2, v4

    and-int/lit8 v1, p3, 0xf

    add-int/2addr v2, v1

    shr-int/lit8 p3, p3, 0x4

    and-int/lit8 p3, p3, 0xf

    if-eqz p3, :cond_6

    .line 1240
    iget-object p1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-virtual {p2, p1, v2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return p3

    .line 1247
    :cond_6
    invoke-static {v0, v4}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_7

    goto :goto_0

    .line 1249
    :cond_7
    invoke-static {v0, p3}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result p2

    if-eqz p2, :cond_9

    const/4 v4, 0x0

    .line 1254
    :goto_0
    invoke-direct {p0, v0, v4, v3}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p2

    :goto_1
    if-ne p2, p1, :cond_8

    xor-int/lit8 p2, p2, -0x1

    :cond_8
    return p2

    :cond_9
    xor-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public final toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 833
    iget-object v4, v0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v4, v1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v4

    .line 834
    invoke-static {v4}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v5

    const/4 v6, 0x2

    if-nez v5, :cond_0

    .line 835
    invoke-static {v4}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v2

    if-lt v2, v6, :cond_11

    .line 836
    invoke-static {v4}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result v2

    add-int/2addr v2, v1

    goto/16 :goto_0

    .line 839
    :cond_0
    invoke-static {v4}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v4

    .line 840
    iget-object v5, v0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v7, v4, 0x1

    aget-char v4, v5, v4

    and-int/lit16 v5, v4, 0x4000

    const/4 v9, 0x0

    if-eqz v5, :cond_f

    .line 847
    invoke-static/range {p4 .. p5}, Lcom/ibm/icu/impl/UCaseProps;->getCaseLocale(Lcom/ibm/icu/util/ULocale;[I)I

    move-result v5

    const-string v10, "i\u0307"

    const/16 v11, 0x49

    const/4 v12, 0x3

    if-ne v5, v12, :cond_a

    const/16 v13, 0x12e

    const/16 v14, 0x128

    const/16 v15, 0xcd

    const/16 v8, 0xcc

    const/16 v12, 0x4a

    if-eq v1, v11, :cond_1

    if-eq v1, v12, :cond_1

    if-ne v1, v13, :cond_2

    .line 855
    :cond_1
    invoke-direct {v0, v2}, Lcom/ibm/icu/impl/UCaseProps;->isFollowedByMoreAbove(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z

    move-result v16

    if-nez v16, :cond_3

    :cond_2
    if-eq v1, v8, :cond_3

    if-eq v1, v15, :cond_3

    if-ne v1, v14, :cond_a

    :cond_3
    if-eq v1, v11, :cond_9

    if-eq v1, v12, :cond_8

    if-eq v1, v8, :cond_7

    if-eq v1, v15, :cond_6

    if-eq v1, v14, :cond_5

    if-eq v1, v13, :cond_4

    return v9

    :cond_4
    const-string/jumbo v1, "\u012f\u0307"

    .line 886
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v6

    :cond_5
    const-string v1, "i\u0307\u0303"

    .line 895
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    return v1

    :cond_6
    const/4 v1, 0x3

    const-string v2, "i\u0307\u0301"

    .line 892
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v1

    :cond_7
    const/4 v1, 0x3

    const-string v2, "i\u0307\u0300"

    .line 889
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v1

    :cond_8
    const-string v1, "j\u0307"

    .line 883
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v6

    .line 880
    :cond_9
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v6

    :cond_a
    const/16 v8, 0x130

    if-ne v5, v6, :cond_b

    if-ne v1, v8, :cond_b

    const/16 v1, 0x69

    return v1

    :cond_b
    if-ne v5, v6, :cond_c

    const/16 v12, 0x307

    if-ne v1, v12, :cond_c

    .line 910
    invoke-direct {v0, v2}, Lcom/ibm/icu/impl/UCaseProps;->isPrecededBy_I(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z

    move-result v12

    if-eqz v12, :cond_c

    return v9

    :cond_c
    if-ne v5, v6, :cond_d

    if-ne v1, v11, :cond_d

    .line 919
    invoke-direct {v0, v2}, Lcom/ibm/icu/impl/UCaseProps;->isFollowedByDotAbove(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;)Z

    move-result v5

    if-nez v5, :cond_d

    const/16 v1, 0x131

    return v1

    :cond_d
    if-ne v1, v8, :cond_e

    .line 933
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v6

    :cond_e
    const/16 v3, 0x3a3

    if-ne v1, v3, :cond_10

    const/4 v3, 0x1

    .line 935
    invoke-direct {v0, v2, v3}, Lcom/ibm/icu/impl/UCaseProps;->isFollowedByCasedLetter(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;I)Z

    move-result v3

    if-nez v3, :cond_10

    const/4 v3, -0x1

    invoke-direct {v0, v2, v3}, Lcom/ibm/icu/impl/UCaseProps;->isFollowedByCasedLetter(Lcom/ibm/icu/impl/UCaseProps$ContextIterator;I)Z

    move-result v2

    if-eqz v2, :cond_10

    const/16 v1, 0x3c2

    return v1

    :cond_f
    const/4 v2, 0x7

    .line 949
    invoke-static {v4, v2}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 950
    invoke-direct {v0, v4, v2, v7}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValueAndOffset(III)J

    move-result-wide v5

    long-to-int v2, v5

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_10

    const/16 v1, 0x20

    shr-long v4, v5, v1

    long-to-int v1, v4

    const/4 v4, 0x1

    add-int/2addr v1, v4

    .line 957
    iget-object v4, v0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    invoke-virtual {v3, v4, v1, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return v2

    .line 964
    :cond_10
    invoke-static {v4, v9}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 965
    invoke-direct {v0, v4, v9, v7}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result v2

    goto :goto_0

    :cond_11
    move v2, v1

    :goto_0
    if-ne v2, v1, :cond_12

    xor-int/lit8 v2, v2, -0x1

    :cond_12
    return v2
.end method

.method public final toFullTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1077
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/UCaseProps;->toUpperOrTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[IZ)I

    move-result p1

    return p1
.end method

.method public final toFullUpper(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I
    .locals 7

    const/4 v6, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1071
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/impl/UCaseProps;->toUpperOrTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[IZ)I

    move-result p1

    return p1
.end method

.method public final tolower(I)I
    .locals 4

    .line 198
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 199
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 200
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    .line 201
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    .line 204
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 205
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v2, v0, 0x1

    aget-char v0, v1, v0

    const/4 v1, 0x0

    .line 206
    invoke-static {v0, v1}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 207
    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p1

    :cond_1
    :goto_0
    return p1
.end method

.method public final totitle(I)I
    .locals 5

    .line 230
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 231
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 232
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 233
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_1

    .line 236
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 237
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v2, v0, 0x1

    aget-char v0, v1, v0

    const/4 v1, 0x3

    .line 239
    invoke-static {v0, v1}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_1

    goto :goto_0

    .line 241
    :cond_1
    invoke-static {v0, v4}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    .line 246
    :goto_0
    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p1

    :cond_2
    :goto_1
    return p1
.end method

.method public final toupper(I)I
    .locals 4

    .line 214
    iget-object v0, p0, Lcom/ibm/icu/impl/UCaseProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    .line 215
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 216
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 217
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getDelta(I)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    .line 220
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/UCaseProps;->getExceptionsOffset(I)I

    move-result v0

    .line 221
    iget-object v1, p0, Lcom/ibm/icu/impl/UCaseProps;->exceptions:[C

    add-int/lit8 v2, v0, 0x1

    aget-char v0, v1, v0

    const/4 v1, 0x2

    .line 222
    invoke-static {v0, v1}, Lcom/ibm/icu/impl/UCaseProps;->hasSlot(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 223
    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/impl/UCaseProps;->getSlotValue(III)I

    move-result p1

    :cond_1
    :goto_0
    return p1
.end method
