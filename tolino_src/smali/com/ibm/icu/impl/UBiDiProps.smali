.class public final Lcom/ibm/icu/impl/UBiDiProps;
.super Ljava/lang/Object;
.source "UBiDiProps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;
    }
.end annotation


# static fields
.field private static final BIDI_CONTROL_SHIFT:I = 0xb

.field private static final CLASS_MASK:I = 0x1f

.field private static final DATA_FILE_NAME:Ljava/lang/String; = "ubidi.icu"

.field private static final DATA_NAME:Ljava/lang/String; = "ubidi"

.field private static final DATA_TYPE:Ljava/lang/String; = "icu"

.field private static final ESC_MIRROR_DELTA:I = -0x4

.field private static final FMT:[B

.field public static final INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;

.field private static final IS_MIRRORED_SHIFT:I = 0xc

.field private static final IX_JG_LIMIT:I = 0x5

.field private static final IX_JG_START:I = 0x4

.field private static final IX_MAX_VALUES:I = 0xf

.field private static final IX_MIRROR_LENGTH:I = 0x3

.field private static final IX_TOP:I = 0x10

.field private static final IX_TRIE_SIZE:I = 0x2

.field private static final JOIN_CONTROL_SHIFT:I = 0xa

.field private static final JT_MASK:I = 0xe0

.field private static final JT_SHIFT:I = 0x5

.field private static final MAX_JG_MASK:I = 0xff0000

.field private static final MAX_JG_SHIFT:I = 0x10

.field private static final MIRROR_DELTA_SHIFT:I = 0xd

.field private static final MIRROR_INDEX_SHIFT:I = 0x15


# instance fields
.field private indexes:[I

.field private jgArray:[B

.field private mirrors:[I

.field private trie:Lcom/ibm/icu/impl/Trie2_16;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 238
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/impl/UBiDiProps;->FMT:[B

    .line 306
    :try_start_0
    new-instance v0, Lcom/ibm/icu/impl/UBiDiProps;

    invoke-direct {v0}, Lcom/ibm/icu/impl/UBiDiProps;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/UBiDiProps;->INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 308
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    nop

    :array_0
    .array-data 1
        0x42t
        0x69t
        0x44t
        0x69t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "data/icudt48b/ubidi.icu"

    .line 37
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->getStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 38
    new-instance v1, Ljava/io/BufferedInputStream;

    const/16 v2, 0x1000

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 39
    invoke-direct {p0, v1}, Lcom/ibm/icu/impl/UBiDiProps;->readData(Ljava/io/InputStream;)V

    .line 40
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    .line 41
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method private static final getClassFromProps(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method private static final getFlagFromProps(II)Z
    .locals 0

    shr-int/2addr p0, p1

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static final getMirrorCodePoint(I)I
    .locals 1

    const v0, 0x1fffff

    and-int/2addr p0, v0

    return p0
.end method

.method private static final getMirrorIndex(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x15

    return p0
.end method

.method private readData(Ljava/io/InputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 48
    sget-object p1, Lcom/ibm/icu/impl/UBiDiProps;->FMT:[B

    new-instance v1, Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;-><init>(Lcom/ibm/icu/impl/UBiDiProps;Lcom/ibm/icu/impl/UBiDiProps$1;)V

    invoke-static {v0, p1, v1}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    .line 52
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    const/16 v1, 0x10

    if-lt p1, v1, :cond_4

    .line 56
    new-array v1, p1, [I

    iput-object v1, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v2, 0x0

    .line 58
    aput p1, v1, v2

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 60
    iget-object v3, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/impl/Trie2_16;->createFromSerialized(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Trie2_16;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    .line 65
    iget-object v1, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v3, 0x2

    aget v1, v1, v3

    .line 66
    invoke-virtual {p1}, Lcom/ibm/icu/impl/Trie2_16;->getSerializedLength()I

    move-result p1

    if-gt p1, v1, :cond_3

    sub-int/2addr v1, p1

    .line 71
    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 74
    iget-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v1, 0x3

    aget p1, p1, v1

    if-lez p1, :cond_1

    .line 76
    new-array v1, p1, [I

    iput-object v1, p0, Lcom/ibm/icu/impl/UBiDiProps;->mirrors:[I

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p1, :cond_1

    .line 78
    iget-object v3, p0, Lcom/ibm/icu/impl/UBiDiProps;->mirrors:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v1, 0x5

    aget v1, p1, v1

    const/4 v3, 0x4

    aget p1, p1, v3

    sub-int/2addr v1, p1

    .line 84
    new-array p1, v1, [B

    iput-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->jgArray:[B

    :goto_2
    if-ge v2, v1, :cond_2

    .line 86
    iget-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->jgArray:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    aput-byte v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-void

    .line 68
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string/jumbo v0, "ubidi.icu: not enough bytes for the trie"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "indexes[0] too small in ubidi.icu"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public final addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 6

    .line 106
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/Trie2_16;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 108
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/Trie2$Range;

    iget-boolean v2, v1, Lcom/ibm/icu/impl/Trie2$Range;->leadSurrogate:Z

    if-nez v2, :cond_0

    .line 109
    iget v1, v1, Lcom/ibm/icu/impl/Trie2$Range;->startCodePoint:I

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    .line 115
    iget-object v3, p0, Lcom/ibm/icu/impl/UBiDiProps;->mirrors:[I

    aget v3, v3, v2

    invoke-static {v3}, Lcom/ibm/icu/impl/UBiDiProps;->getMirrorCodePoint(I)I

    move-result v3

    add-int/lit8 v4, v3, 0x1

    .line 116
    invoke-virtual {p1, v3, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(II)Lcom/ibm/icu/text/UnicodeSet;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 120
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v2, 0x4

    aget v2, v0, v2

    const/4 v3, 0x5

    .line 121
    aget v0, v0, v3

    sub-int v3, v0, v2

    move v4, v2

    const/4 v2, 0x0

    :goto_2
    if-ge v1, v3, :cond_3

    .line 125
    iget-object v5, p0, Lcom/ibm/icu/impl/UBiDiProps;->jgArray:[B

    aget-byte v5, v5, v1

    if-eq v5, v2, :cond_2

    .line 127
    invoke-virtual {p1, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    move v2, v5

    :cond_2
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    .line 134
    invoke-virtual {p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    :cond_4
    return-void
.end method

.method public final getClass(I)I
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    invoke-static {p1}, Lcom/ibm/icu/impl/UBiDiProps;->getClassFromProps(I)I

    move-result p1

    return p1
.end method

.method public final getJoiningGroup(I)I
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v1, 0x4

    aget v1, v0, v1

    const/4 v2, 0x5

    .line 217
    aget v0, v0, v2

    if-gt v1, p1, :cond_0

    if-ge p1, v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->jgArray:[B

    sub-int/2addr p1, v1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getJoiningType(I)I
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    and-int/lit16 p1, p1, 0xe0

    shr-int/lit8 p1, p1, 0x5

    return p1
.end method

.method public final getMaxValue(I)I
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/16 v1, 0xf

    aget v0, v0, v1

    const/16 v1, 0x1000

    if-eq p1, v1, :cond_2

    const/16 v1, 0x1006

    if-eq p1, v1, :cond_1

    const/16 v1, 0x1007

    if-eq p1, v1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    and-int/lit16 p1, v0, 0xe0

    shr-int/lit8 p1, p1, 0x5

    return p1

    :cond_1
    const/high16 p1, 0xff0000

    and-int/2addr p1, v0

    shr-int/lit8 p1, p1, 0x10

    return p1

    :cond_2
    and-int/lit8 p1, v0, 0x1f

    return p1
.end method

.method public final getMirror(I)I
    .locals 4

    .line 172
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result v0

    int-to-short v0, v0

    shr-int/lit8 v0, v0, 0xd

    const/4 v1, -0x4

    if-eq v0, v1, :cond_0

    add-int/2addr p1, v0

    return p1

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->indexes:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 186
    iget-object v2, p0, Lcom/ibm/icu/impl/UBiDiProps;->mirrors:[I

    aget v2, v2, v1

    .line 187
    invoke-static {v2}, Lcom/ibm/icu/impl/UBiDiProps;->getMirrorCodePoint(I)I

    move-result v3

    if-ne p1, v3, :cond_1

    .line 190
    iget-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps;->mirrors:[I

    invoke-static {v2}, Lcom/ibm/icu/impl/UBiDiProps;->getMirrorIndex(I)I

    move-result v0

    aget p1, p1, v0

    invoke-static {p1}, Lcom/ibm/icu/impl/UBiDiProps;->getMirrorCodePoint(I)I

    move-result p1

    return p1

    :cond_1
    if-ge p1, v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return p1
.end method

.method public final isBidiControl(I)Z
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    const/16 v0, 0xb

    invoke-static {p1, v0}, Lcom/ibm/icu/impl/UBiDiProps;->getFlagFromProps(II)Z

    move-result p1

    return p1
.end method

.method public final isJoinControl(I)Z
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcom/ibm/icu/impl/UBiDiProps;->getFlagFromProps(II)Z

    move-result p1

    return p1
.end method

.method public final isMirrored(I)Z
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/ibm/icu/impl/UBiDiProps;->trie:Lcom/ibm/icu/impl/Trie2_16;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/Trie2_16;->get(I)I

    move-result p1

    const/16 v0, 0xc

    invoke-static {p1, v0}, Lcom/ibm/icu/impl/UBiDiProps;->getFlagFromProps(II)Z

    move-result p1

    return p1
.end method
