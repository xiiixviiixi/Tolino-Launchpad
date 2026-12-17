.class public abstract Lcom/ibm/icu/impl/Trie2;
.super Ljava/lang/Object;
.source "Trie2.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lj$/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/Trie2$Trie2Iterator;,
        Lcom/ibm/icu/impl/Trie2$UTrie2Header;,
        Lcom/ibm/icu/impl/Trie2$ValueWidth;,
        Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;,
        Lcom/ibm/icu/impl/Trie2$CharSequenceValues;,
        Lcom/ibm/icu/impl/Trie2$ValueMapper;,
        Lcom/ibm/icu/impl/Trie2$Range;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/ibm/icu/impl/Trie2$Range;",
        ">;"
    }
.end annotation


# static fields
.field static final UNEWTRIE2_INDEX_1_LENGTH:I = 0x220

.field static final UNEWTRIE2_INDEX_GAP_LENGTH:I = 0x240

.field static final UNEWTRIE2_INDEX_GAP_OFFSET:I = 0x820

.field static final UNEWTRIE2_MAX_DATA_LENGTH:I = 0x110480

.field static final UNEWTRIE2_MAX_INDEX_2_LENGTH:I = 0x8aa0

.field static final UTRIE2_BAD_UTF8_DATA_OFFSET:I = 0x80

.field static final UTRIE2_CP_PER_INDEX_1_ENTRY:I = 0x800

.field static final UTRIE2_DATA_BLOCK_LENGTH:I = 0x20

.field static final UTRIE2_DATA_GRANULARITY:I = 0x4

.field static final UTRIE2_DATA_MASK:I = 0x1f

.field static final UTRIE2_DATA_START_OFFSET:I = 0xc0

.field static final UTRIE2_INDEX_1_OFFSET:I = 0x840

.field static final UTRIE2_INDEX_2_BLOCK_LENGTH:I = 0x40

.field static final UTRIE2_INDEX_2_BMP_LENGTH:I = 0x820

.field static final UTRIE2_INDEX_2_MASK:I = 0x3f

.field static final UTRIE2_INDEX_2_OFFSET:I = 0x0

.field static final UTRIE2_INDEX_SHIFT:I = 0x2

.field static final UTRIE2_LSCP_INDEX_2_LENGTH:I = 0x20

.field static final UTRIE2_LSCP_INDEX_2_OFFSET:I = 0x800

.field static final UTRIE2_MAX_INDEX_1_LENGTH:I = 0x200

.field static final UTRIE2_OMITTED_BMP_INDEX_1_LENGTH:I = 0x20

.field static final UTRIE2_OPTIONS_VALUE_BITS_MASK:I = 0xf

.field static final UTRIE2_SHIFT_1:I = 0xb

.field static final UTRIE2_SHIFT_1_2:I = 0x6

.field static final UTRIE2_SHIFT_2:I = 0x5

.field static final UTRIE2_UTF8_2B_INDEX_2_LENGTH:I = 0x20

.field static final UTRIE2_UTF8_2B_INDEX_2_OFFSET:I = 0x820

.field private static defaultValueMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;


# instance fields
.field data16:I

.field data32:[I

.field dataLength:I

.field dataNullOffset:I

.field errorValue:I

.field fHash:I

.field header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

.field highStart:I

.field highValueIndex:I

.field index:[C

.field index2NullOffset:I

.field indexLength:I

.field initialValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 388
    new-instance v0, Lcom/ibm/icu/impl/Trie2$1;

    invoke-direct {v0}, Lcom/ibm/icu/impl/Trie2$1;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/Trie2;->defaultValueMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 27
    invoke-static {}, Lcom/ibm/icu/impl/Trie2;->initHash()I

    move-result v0

    return v0
.end method

.method static synthetic access$100(II)I
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Trie2;->hashUChar32(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(II)I
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Trie2;->hashInt(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(II)I
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    return p0
.end method

.method public static createFromSerialized(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Trie2;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 91
    new-instance p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    invoke-direct {p0}, Lcom/ibm/icu/impl/Trie2$UTrie2Header;-><init>()V

    .line 94
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    .line 95
    iget v1, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    const v2, 0x32697254

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    const v2, 0x54726932

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 104
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream does not contain a serialized UTrie2"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 101
    :cond_1
    iget v1, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    invoke-static {v1}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v1

    iput v1, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    const/4 v1, 0x1

    .line 107
    :goto_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->options:I

    .line 108
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    .line 109
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedDataLength:I

    .line 110
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->index2NullOffset:I

    .line 111
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->dataNullOffset:I

    .line 112
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v1, v2}, Lcom/ibm/icu/impl/Trie2;->swapShort(ZI)I

    move-result v2

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedHighStart:I

    .line 116
    iget v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->options:I

    and-int/lit8 v2, v2, 0xf

    const-string v5, "UTrie2 serialized format error."

    if-gt v2, v4, :cond_a

    .line 121
    iget v2, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->options:I

    and-int/lit8 v2, v2, 0xf

    if-nez v2, :cond_2

    .line 122
    sget-object v2, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    .line 123
    new-instance v6, Lcom/ibm/icu/impl/Trie2_16;

    invoke-direct {v6}, Lcom/ibm/icu/impl/Trie2_16;-><init>()V

    goto :goto_1

    .line 125
    :cond_2
    sget-object v2, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_32:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    .line 126
    new-instance v6, Lcom/ibm/icu/impl/Trie2_32;

    invoke-direct {v6}, Lcom/ibm/icu/impl/Trie2_32;-><init>()V

    .line 128
    :goto_1
    iput-object p0, v6, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    .line 131
    iget v7, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    iput v7, v6, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    .line 132
    iget v7, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedDataLength:I

    const/4 v8, 0x2

    shl-int/2addr v7, v8

    iput v7, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    .line 133
    iget v7, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->index2NullOffset:I

    iput v7, v6, Lcom/ibm/icu/impl/Trie2;->index2NullOffset:I

    .line 134
    iget v7, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->dataNullOffset:I

    iput v7, v6, Lcom/ibm/icu/impl/Trie2;->dataNullOffset:I

    .line 135
    iget p0, p0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedHighStart:I

    shl-int/lit8 p0, p0, 0xb

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->highStart:I

    .line 136
    iget p0, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    add-int/lit8 p0, p0, -0x4

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->highValueIndex:I

    .line 137
    sget-object p0, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    if-ne v2, p0, :cond_3

    .line 138
    iget p0, v6, Lcom/ibm/icu/impl/Trie2;->highValueIndex:I

    iget v7, v6, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    add-int/2addr p0, v7

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->highValueIndex:I

    .line 144
    :cond_3
    iget p0, v6, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    .line 145
    sget-object v7, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    if-ne v2, v7, :cond_4

    .line 146
    iget v7, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    add-int/2addr p0, v7

    .line 148
    :cond_4
    new-array p0, p0, [C

    iput-object p0, v6, Lcom/ibm/icu/impl/Trie2;->index:[C

    const/4 p0, 0x0

    .line 152
    :goto_2
    iget v7, v6, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    if-ge p0, v7, :cond_5

    .line 153
    iget-object v7, v6, Lcom/ibm/icu/impl/Trie2;->index:[C

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v9

    invoke-static {v1, v9}, Lcom/ibm/icu/impl/Trie2;->swapChar(ZC)C

    move-result v9

    aput-char v9, v7, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 159
    :cond_5
    sget-object p0, Lcom/ibm/icu/impl/Trie2$ValueWidth;->BITS_16:Lcom/ibm/icu/impl/Trie2$ValueWidth;

    if-ne v2, p0, :cond_6

    .line 160
    iget p0, v6, Lcom/ibm/icu/impl/Trie2;->indexLength:I

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->data16:I

    const/4 p0, 0x0

    .line 161
    :goto_3
    iget v7, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    if-ge p0, v7, :cond_7

    .line 162
    iget-object v7, v6, Lcom/ibm/icu/impl/Trie2;->index:[C

    iget v9, v6, Lcom/ibm/icu/impl/Trie2;->data16:I

    add-int/2addr v9, p0

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v10

    invoke-static {v1, v10}, Lcom/ibm/icu/impl/Trie2;->swapChar(ZC)C

    move-result v10

    aput-char v10, v7, v9

    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    .line 165
    :cond_6
    iget p0, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    new-array p0, p0, [I

    iput-object p0, v6, Lcom/ibm/icu/impl/Trie2;->data32:[I

    const/4 p0, 0x0

    .line 166
    :goto_4
    iget v7, v6, Lcom/ibm/icu/impl/Trie2;->dataLength:I

    if-ge p0, v7, :cond_7

    .line 167
    iget-object v7, v6, Lcom/ibm/icu/impl/Trie2;->data32:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    invoke-static {v1, v9}, Lcom/ibm/icu/impl/Trie2;->swapInt(ZI)I

    move-result v9

    aput v9, v7, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_4

    .line 171
    :cond_7
    sget-object p0, Lcom/ibm/icu/impl/Trie2$2;->$SwitchMap$com$ibm$icu$impl$Trie2$ValueWidth:[I

    invoke-virtual {v2}, Lcom/ibm/icu/impl/Trie2$ValueWidth;->ordinal()I

    move-result v0

    aget p0, p0, v0

    const/16 v0, 0x80

    if-eq p0, v4, :cond_9

    if-ne p0, v8, :cond_8

    .line 178
    iput v3, v6, Lcom/ibm/icu/impl/Trie2;->data16:I

    .line 179
    iget-object p0, v6, Lcom/ibm/icu/impl/Trie2;->data32:[I

    iget v1, v6, Lcom/ibm/icu/impl/Trie2;->dataNullOffset:I

    aget v1, p0, v1

    iput v1, v6, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    .line 180
    aget p0, p0, v0

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    goto :goto_5

    .line 183
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    const/4 p0, 0x0

    .line 173
    iput-object p0, v6, Lcom/ibm/icu/impl/Trie2;->data32:[I

    .line 174
    iget-object p0, v6, Lcom/ibm/icu/impl/Trie2;->index:[C

    iget v1, v6, Lcom/ibm/icu/impl/Trie2;->dataNullOffset:I

    aget-char v1, p0, v1

    iput v1, v6, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    .line 175
    iget v1, v6, Lcom/ibm/icu/impl/Trie2;->data16:I

    add-int/2addr v1, v0

    aget-char p0, p0, v1

    iput p0, v6, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    :goto_5
    return-object v6

    .line 117
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :goto_6
    throw p0

    :goto_7
    goto :goto_6
.end method

.method public static getVersion(Ljava/io/InputStream;Z)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x4

    .line 220
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    new-array v0, v0, [B

    .line 222
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 223
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    const/4 p0, 0x0

    .line 225
    aget-byte v1, v0, p0

    const/16 v2, 0x65

    const/4 v3, 0x3

    const/16 v4, 0x69

    const/16 v5, 0x72

    const/16 v6, 0x54

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ne v1, v6, :cond_0

    aget-byte v1, v0, v8

    if-ne v1, v5, :cond_0

    aget-byte v1, v0, v7

    if-ne v1, v4, :cond_0

    aget-byte v1, v0, v3

    if-ne v1, v2, :cond_0

    return v8

    .line 228
    :cond_0
    aget-byte v1, v0, p0

    const/16 v9, 0x32

    if-ne v1, v6, :cond_1

    aget-byte v1, v0, v8

    if-ne v1, v5, :cond_1

    aget-byte v1, v0, v7

    if-ne v1, v4, :cond_1

    aget-byte v1, v0, v3

    if-ne v1, v9, :cond_1

    return v7

    :cond_1
    if-eqz p1, :cond_3

    .line 232
    aget-byte p1, v0, p0

    if-ne p1, v2, :cond_2

    aget-byte p1, v0, v8

    if-ne p1, v4, :cond_2

    aget-byte p1, v0, v7

    if-ne p1, v5, :cond_2

    aget-byte p1, v0, v3

    if-ne p1, v6, :cond_2

    return v8

    .line 235
    :cond_2
    aget-byte p1, v0, p0

    if-ne p1, v9, :cond_3

    aget-byte p1, v0, v8

    if-ne p1, v4, :cond_3

    aget-byte p1, v0, v7

    if-ne p1, v5, :cond_3

    aget-byte p1, v0, v3

    if-ne p1, v6, :cond_3

    return v7

    :cond_3
    return p0

    .line 218
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input stream must support mark()."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static hashByte(II)I
    .locals 1

    const v0, 0x1000193

    mul-int p0, p0, v0

    xor-int/2addr p0, p1

    return p0
.end method

.method private static hashInt(II)I
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 1044
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 1045
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 1046
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 1047
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    return p0
.end method

.method private static hashUChar32(II)I
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 1037
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 1038
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    shr-int/lit8 p1, p1, 0x10

    .line 1039
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Trie2;->hashByte(II)I

    move-result p0

    return p0
.end method

.method private static initHash()I
    .locals 1

    const v0, -0x7ee3623b

    return v0
.end method

.method private static swapChar(ZC)C
    .locals 0

    if-eqz p0, :cond_0

    int-to-short p0, p1

    .line 195
    invoke-static {p0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result p0

    int-to-char p1, p0

    :cond_0
    return p1
.end method

.method private static swapInt(ZI)I
    .locals 0

    if-eqz p0, :cond_0

    .line 199
    invoke-static {p1}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p1

    :cond_0
    return p1
.end method

.method private static swapShort(ZI)I
    .locals 0

    if-eqz p0, :cond_0

    int-to-short p0, p1

    .line 191
    invoke-static {p0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result p0

    const p1, 0xffff

    and-int/2addr p1, p0

    :cond_0
    return p1
.end method


# virtual methods
.method public charSequenceIterator(Ljava/lang/CharSequence;I)Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;
    .locals 1

    .line 520
    new-instance v0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;-><init>(Lcom/ibm/icu/impl/Trie2;Ljava/lang/CharSequence;I)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    .line 297
    instance-of v0, p1, Lcom/ibm/icu/impl/Trie2;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 300
    :cond_0
    check-cast p1, Lcom/ibm/icu/impl/Trie2;

    .line 303
    invoke-virtual {p1}, Lcom/ibm/icu/impl/Trie2;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 304
    invoke-virtual {p0}, Lcom/ibm/icu/impl/Trie2;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/impl/Trie2$Range;

    .line 305
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    .line 308
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/impl/Trie2$Range;

    .line 309
    invoke-virtual {v3, v4}, Lcom/ibm/icu/impl/Trie2$Range;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return v1

    .line 313
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 317
    :cond_4
    iget v0, p0, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    iget v2, p1, Lcom/ibm/icu/impl/Trie2;->errorValue:I

    if-ne v0, v2, :cond_6

    iget v0, p0, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    iget p1, p1, Lcom/ibm/icu/impl/Trie2;->initialValue:I

    if-eq v0, p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x1

    return p1

    :cond_6
    :goto_0
    return v1
.end method

.method public synthetic forEach(Lj$/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/lang/Iterable$-CC;->$default$forEach(Ljava/lang/Iterable;Lj$/util/function/Consumer;)V

    return-void
.end method

.method public synthetic forEach(Ljava/util/function/Consumer;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Consumer$-V-WRP;->convert(Ljava/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Trie2;->forEach(Lj$/util/function/Consumer;)V

    return-void
.end method

.method public abstract get(I)I
.end method

.method public abstract getFromU16SingleLead(C)I
.end method

.method public hashCode()I
    .locals 3

    .line 327
    iget v0, p0, Lcom/ibm/icu/impl/Trie2;->fHash:I

    if-nez v0, :cond_2

    .line 328
    invoke-static {}, Lcom/ibm/icu/impl/Trie2;->initHash()I

    move-result v0

    .line 329
    invoke-virtual {p0}, Lcom/ibm/icu/impl/Trie2;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/impl/Trie2$Range;

    .line 330
    invoke-virtual {v2}, Lcom/ibm/icu/impl/Trie2$Range;->hashCode()I

    move-result v2

    invoke-static {v0, v2}, Lcom/ibm/icu/impl/Trie2;->hashInt(II)I

    move-result v0

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 335
    :cond_1
    iput v0, p0, Lcom/ibm/icu/impl/Trie2;->fHash:I

    .line 337
    :cond_2
    iget v0, p0, Lcom/ibm/icu/impl/Trie2;->fHash:I

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/ibm/icu/impl/Trie2$Range;",
            ">;"
        }
    .end annotation

    .line 385
    sget-object v0, Lcom/ibm/icu/impl/Trie2;->defaultValueMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/Trie2;->iterator(Lcom/ibm/icu/impl/Trie2$ValueMapper;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public iterator(Lcom/ibm/icu/impl/Trie2$ValueMapper;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/impl/Trie2$ValueMapper;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/ibm/icu/impl/Trie2$Range;",
            ">;"
        }
    .end annotation

    .line 405
    new-instance v0, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;

    invoke-direct {v0, p0, p1}, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;-><init>(Lcom/ibm/icu/impl/Trie2;Lcom/ibm/icu/impl/Trie2$ValueMapper;)V

    return-object v0
.end method

.method public iteratorForLeadSurrogate(C)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C)",
            "Ljava/util/Iterator<",
            "Lcom/ibm/icu/impl/Trie2$Range;",
            ">;"
        }
    .end annotation

    .line 440
    new-instance v0, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;

    sget-object v1, Lcom/ibm/icu/impl/Trie2;->defaultValueMapper:Lcom/ibm/icu/impl/Trie2$ValueMapper;

    invoke-direct {v0, p0, p1, v1}, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;-><init>(Lcom/ibm/icu/impl/Trie2;CLcom/ibm/icu/impl/Trie2$ValueMapper;)V

    return-object v0
.end method

.method public iteratorForLeadSurrogate(CLcom/ibm/icu/impl/Trie2$ValueMapper;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C",
            "Lcom/ibm/icu/impl/Trie2$ValueMapper;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/ibm/icu/impl/Trie2$Range;",
            ">;"
        }
    .end annotation

    .line 423
    new-instance v0, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/ibm/icu/impl/Trie2$Trie2Iterator;-><init>(Lcom/ibm/icu/impl/Trie2;CLcom/ibm/icu/impl/Trie2$ValueMapper;)V

    return-object v0
.end method

.method rangeEnd(III)I
    .locals 2

    .line 1009
    iget v0, p0, Lcom/ibm/icu/impl/Trie2;->highStart:I

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v0, :cond_1

    .line 1012
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Trie2;->get(I)I

    move-result v1

    if-eq v1, p3, :cond_0

    .line 1016
    :cond_1
    iget p3, p0, Lcom/ibm/icu/impl/Trie2;->highStart:I

    if-lt p1, p3, :cond_2

    goto :goto_0

    :cond_2
    move p2, p1

    :goto_0
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method protected serializeHeader(Ljava/io/DataOutputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->signature:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 478
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->options:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 479
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 480
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedDataLength:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 481
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->index2NullOffset:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 482
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->dataNullOffset:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 483
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v0, v0, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->shiftedHighStart:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/4 v0, 0x0

    .line 488
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget v1, v1, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    if-ge v0, v1, :cond_0

    .line 489
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2;->index:[C

    aget-char v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeChar(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 491
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/Trie2;->header:Lcom/ibm/icu/impl/Trie2$UTrie2Header;

    iget p1, p1, Lcom/ibm/icu/impl/Trie2$UTrie2Header;->indexLength:I

    const/16 v0, 0x10

    add-int/2addr v0, p1

    return v0
.end method

.method public synthetic spliterator()Lj$/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lj$/lang/Iterable$-CC;->$default$spliterator(Ljava/lang/Iterable;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic spliterator()Ljava/util/Spliterator;
    .locals 1

    invoke-virtual {p0}, Lcom/ibm/icu/impl/Trie2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, L$r8$wrapper$java$util$Spliterator$-WRP;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method
