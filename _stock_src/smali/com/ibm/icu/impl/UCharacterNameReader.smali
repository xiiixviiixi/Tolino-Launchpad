.class final Lcom/ibm/icu/impl/UCharacterNameReader;
.super Ljava/lang/Object;
.source "UCharacterNameReader.java"

# interfaces
.implements Lcom/ibm/icu/impl/ICUBinary$Authenticate;


# static fields
.field private static final ALG_INFO_SIZE_:I = 0xc

.field private static final DATA_FORMAT_ID_:[B

.field private static final DATA_FORMAT_VERSION_:[B

.field private static final GROUP_INFO_SIZE_:I = 0x3


# instance fields
.field private m_algnamesindex_:I

.field private m_dataInputStream_:Ljava/io/DataInputStream;

.field private m_groupindex_:I

.field private m_groupstringindex_:I

.field private m_tokenstringindex_:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 153
    fill-array-data v1, :array_0

    sput-object v1, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_VERSION_:[B

    new-array v0, v0, [B

    .line 155
    fill-array-data v0, :array_1

    sput-object v0, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_ID_:[B

    return-void

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x75t
        0x6et
        0x61t
        0x6dt
    .end array-data
.end method

.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    sget-object v0, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_ID_:[B

    invoke-static {p1, v0, p0}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    .line 47
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    return-void
.end method

.method private readAlg()Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    new-instance v0, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;

    invoke-direct {v0}, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;-><init>()V

    .line 169
    iget-object v1, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 170
    iget-object v2, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 171
    iget-object v3, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    .line 172
    iget-object v4, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    .line 173
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;->setInfo(IIBB)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readChar()C

    move-result v1

    const/4 v2, 0x1

    if-ne v3, v2, :cond_2

    .line 180
    new-array v3, v4, [C

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    .line 182
    iget-object v6, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v6}, Ljava/io/DataInputStream;->readChar()C

    move-result v6

    aput-char v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 185
    :cond_1
    invoke-virtual {v0, v3}, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;->setFactor([C)Z

    shl-int/lit8 v3, v4, 0x1

    sub-int/2addr v1, v3

    .line 189
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 190
    iget-object v4, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    :goto_1
    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    if-eqz v4, :cond_3

    .line 193
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 194
    iget-object v4, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    goto :goto_1

    .line 197
    :cond_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;->setPrefix(Ljava/lang/String;)Z

    .line 199
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0xc

    add-int/2addr v3, v2

    sub-int/2addr v1, v3

    if-lez v1, :cond_4

    .line 203
    new-array v1, v1, [B

    .line 204
    iget-object v2, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2, v1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 205
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;->setFactorString([B)Z

    :cond_4
    return-object v0
.end method


# virtual methods
.method protected authenticate([B[B)Z
    .locals 1

    .line 118
    sget-object v0, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_ID_:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_VERSION_:[B

    invoke-static {p1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isDataVersionAcceptable([B)Z
    .locals 2

    const/4 v0, 0x0

    .line 33
    aget-byte p1, p1, v0

    sget-object v1, Lcom/ibm/icu/impl/UCharacterNameReader;->DATA_FORMAT_VERSION_:[B

    aget-byte v1, v1, v0

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method protected read(Lcom/ibm/icu/impl/UCharacterName;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_tokenstringindex_:I

    .line 63
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_groupindex_:I

    .line 64
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_groupstringindex_:I

    .line 65
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_algnamesindex_:I

    .line 68
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v0

    .line 69
    new-array v1, v0, [C

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 71
    iget-object v4, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readChar()C

    move-result v4

    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    int-to-char v3, v3

    goto :goto_0

    .line 73
    :cond_0
    iget v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_groupindex_:I

    iget v3, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_tokenstringindex_:I

    sub-int/2addr v0, v3

    .line 74
    new-array v0, v0, [B

    .line 75
    iget-object v3, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v3, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 76
    invoke-virtual {p1, v1, v0}, Lcom/ibm/icu/impl/UCharacterName;->setToken([C[B)Z

    .line 79
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v0

    const/4 v1, 0x3

    .line 80
    invoke-virtual {p1, v0, v1}, Lcom/ibm/icu/impl/UCharacterName;->setGroupCountSize(II)Z

    mul-int/lit8 v0, v0, 0x3

    .line 82
    new-array v1, v0, [C

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v0, :cond_1

    .line 84
    iget-object v4, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readChar()C

    move-result v4

    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 87
    :cond_1
    iget v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_algnamesindex_:I

    iget v3, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_groupstringindex_:I

    sub-int/2addr v0, v3

    .line 88
    new-array v0, v0, [B

    .line 89
    iget-object v3, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v3, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 91
    invoke-virtual {p1, v1, v0}, Lcom/ibm/icu/impl/UCharacterName;->setGroup([C[B)Z

    .line 93
    iget-object v0, p0, Lcom/ibm/icu/impl/UCharacterNameReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 94
    new-array v1, v0, [Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;

    :goto_2
    if-ge v2, v0, :cond_3

    .line 99
    invoke-direct {p0}, Lcom/ibm/icu/impl/UCharacterNameReader;->readAlg()Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 103
    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 101
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string/jumbo v0, "unames.icu read error: Algorithmic names creation error"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 105
    :cond_3
    invoke-virtual {p1, v1}, Lcom/ibm/icu/impl/UCharacterName;->setAlgorithm([Lcom/ibm/icu/impl/UCharacterName$AlgorithmName;)Z

    return-void
.end method
