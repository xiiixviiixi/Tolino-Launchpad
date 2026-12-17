.class final Lcom/ibm/icu/text/CollatorReader;
.super Ljava/lang/Object;
.source "CollatorReader.java"


# static fields
.field private static final DATA_FORMAT_ID_:[B

.field private static final DATA_FORMAT_VERSION_:[B

.field private static final INVERSE_UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

.field private static final INVERSE_UCA_DATA_FORMAT_ID_:[B

.field private static final INVERSE_UCA_DATA_FORMAT_VERSION_:[B

.field private static final UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

.field private static final WRONG_UNICODE_VERSION_ERROR_:Ljava/lang/String; = "Unicode version in binary image is not compatible with the current Unicode version"


# instance fields
.field private m_UCAConstOffset_:I

.field private m_UCAcontractionSize_:I

.field private m_contractionCESize_:I

.field private m_contractionIndexSize_:I

.field private m_contractionSize_:I

.field private m_dataInputStream_:Ljava/io/DataInputStream;

.field private m_expansionEndCEMaxSizeSize_:I

.field private m_expansionEndCESize_:I

.field private m_expansionSize_:I

.field private m_headerSize_:I

.field private m_optionSize_:I

.field private m_size_:I

.field private m_unsafeSize_:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 570
    new-instance v0, Lcom/ibm/icu/text/CollatorReader$2;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollatorReader$2;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/CollatorReader;->UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

    .line 583
    new-instance v0, Lcom/ibm/icu/text/CollatorReader$3;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollatorReader$3;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 598
    fill-array-data v1, :array_0

    sput-object v1, Lcom/ibm/icu/text/CollatorReader;->DATA_FORMAT_VERSION_:[B

    new-array v1, v0, [B

    .line 599
    fill-array-data v1, :array_1

    sput-object v1, Lcom/ibm/icu/text/CollatorReader;->DATA_FORMAT_ID_:[B

    new-array v1, v0, [B

    .line 604
    fill-array-data v1, :array_2

    sput-object v1, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_DATA_FORMAT_VERSION_:[B

    new-array v0, v0, [B

    .line 605
    fill-array-data v0, :array_3

    sput-object v0, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_DATA_FORMAT_ID_:[B

    return-void

    :array_0
    .array-data 1
        0x3t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x55t
        0x43t
        0x6ft
        0x6ct
    .end array-data

    :array_2
    .array-data 1
        0x2t
        0x1t
        0x0t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        0x49t
        0x6et
        0x76t
        0x43t
    .end array-data
.end method

.method private constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 115
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/CollatorReader;-><init>(Ljava/io/InputStream;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/io/InputStream;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_1

    .line 139
    sget-object p2, Lcom/ibm/icu/text/CollatorReader;->DATA_FORMAT_ID_:[B

    sget-object v0, Lcom/ibm/icu/text/CollatorReader;->UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

    invoke-static {p1, p2, v0}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    move-result-object p2

    .line 142
    invoke-static {}, Lcom/ibm/icu/lang/UCharacter;->getUnicodeVersion()Lcom/ibm/icu/util/VersionInfo;

    move-result-object v0

    const/4 v1, 0x0

    .line 143
    aget-byte v1, p2, v1

    invoke-virtual {v0}, Lcom/ibm/icu/util/VersionInfo;->getMajor()I

    move-result v2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    aget-byte p2, p2, v1

    invoke-virtual {v0}, Lcom/ibm/icu/util/VersionInfo;->getMinor()I

    move-result v0

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unicode version in binary image is not compatible with the current Unicode version"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 147
    :cond_1
    :goto_0
    new-instance p2, Ljava/io/DataInputStream;

    invoke-direct {p2, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    return-void
.end method

.method static synthetic access$000()[B
    .locals 1

    .line 41
    sget-object v0, Lcom/ibm/icu/text/CollatorReader;->DATA_FORMAT_VERSION_:[B

    return-object v0
.end method

.method static synthetic access$100()[B
    .locals 1

    .line 41
    sget-object v0, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_DATA_FORMAT_VERSION_:[B

    return-object v0
.end method

.method static getInverseUCA()Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "data/icudt48b/coll/invuca.icu"

    .line 88
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->getRequiredStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 92
    new-instance v1, Ljava/io/BufferedInputStream;

    const v2, 0x1adb0

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 93
    invoke-static {v1}, Lcom/ibm/icu/text/CollatorReader;->readInverseUCA(Ljava/io/InputStream;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    move-result-object v2

    .line 94
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    .line 95
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object v2
.end method

.method static initRBC(Lcom/ibm/icu/text/RuleBasedCollator;Ljava/nio/ByteBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 75
    new-instance v1, Lcom/ibm/icu/text/CollatorReader;

    invoke-static {p1}, Lcom/ibm/icu/text/CollatorReader;->makeByteBufferInputStream(Ljava/nio/ByteBuffer;)Ljava/io/InputStream;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/ibm/icu/text/CollatorReader;-><init>(Ljava/io/InputStream;Z)V

    const/16 p1, 0x10c

    if-le v0, p1, :cond_0

    const/4 p1, 0x0

    .line 77
    invoke-direct {v1, p0, p1, p1}, Lcom/ibm/icu/text/CollatorReader;->readImp(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;)[C

    goto :goto_0

    .line 79
    :cond_0
    invoke-direct {v1, p0}, Lcom/ibm/icu/text/CollatorReader;->readHeader(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 80
    invoke-direct {v1, p0}, Lcom/ibm/icu/text/CollatorReader;->readOptions(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 82
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCATables()V

    :goto_0
    return-void
.end method

.method public static makeByteBufferInputStream(Ljava/nio/ByteBuffer;)Ljava/io/InputStream;
    .locals 1

    .line 53
    new-instance v0, Lcom/ibm/icu/text/CollatorReader$1;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/CollatorReader$1;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method static read(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;)[C
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "data/icudt48b/coll/ucadata.icu"

    .line 44
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->getRequiredStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 45
    new-instance v1, Ljava/io/BufferedInputStream;

    const v2, 0x15f90

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 46
    new-instance v0, Lcom/ibm/icu/text/CollatorReader;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CollatorReader;-><init>(Ljava/io/InputStream;)V

    .line 47
    invoke-direct {v0, p0, p1, p2}, Lcom/ibm/icu/text/CollatorReader;->readImp(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;)[C

    move-result-object p0

    .line 48
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    return-object p0
.end method

.method private readHeader(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_size_:I

    .line 165
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_headerSize_:I

    .line 169
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_UCAConstOffset_:I

    .line 173
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    .line 176
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 179
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 182
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    .line 185
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    .line 188
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 191
    iget-object v3, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 194
    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 198
    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 201
    iget-object v6, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v6}, Ljava/io/DataInputStream;->readInt()I

    .line 204
    iget-object v6, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v6}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    .line 207
    iget-object v7, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v7}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    .line 210
    iget-object v8, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v8}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    .line 213
    iget-object v9, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v9}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v9

    iput-boolean v9, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    .line 216
    iget-object v9, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 218
    iget-object v9, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v9}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    .line 220
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-static {v11}, Lcom/ibm/icu/text/CollatorReader;->readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v11

    iput-object v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_version_:Lcom/ibm/icu/util/VersionInfo;

    .line 222
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-static {v11}, Lcom/ibm/icu/text/CollatorReader;->readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v11

    iput-object v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    .line 224
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-static {v11}, Lcom/ibm/icu/text/CollatorReader;->readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v11

    iput-object v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCD_version_:Lcom/ibm/icu/util/VersionInfo;

    .line 226
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-static {v11}, Lcom/ibm/icu/text/CollatorReader;->readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;

    .line 228
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v11}, Ljava/io/DataInputStream;->readInt()I

    move-result v11

    iput v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_scriptToLeadBytes:I

    .line 230
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v11}, Ljava/io/DataInputStream;->readInt()I

    move-result v11

    iput v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadByteToScripts:I

    .line 234
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    const/16 v12, 0x20

    invoke-virtual {v11, v12}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 237
    iget-object v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    const/16 v12, 0x2c

    invoke-virtual {v11, v12}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 239
    iget v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_headerSize_:I

    const/16 v12, 0xa8

    if-lt v11, v12, :cond_1

    .line 244
    iget-object v13, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    sub-int/2addr v11, v12

    invoke-virtual {v13, v11}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 246
    iget v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    if-nez v11, :cond_0

    .line 247
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    move v2, v0

    .line 250
    :cond_0
    iget v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    iget v12, p0, Lcom/ibm/icu/text/CollatorReader;->m_headerSize_:I

    sub-int/2addr v11, v12

    iput v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_optionSize_:I

    .line 251
    iget v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    iget v12, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    sub-int/2addr v11, v12

    iput v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionSize_:I

    .line 252
    iget v11, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int v11, v2, v11

    iput v11, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionIndexSize_:I

    sub-int/2addr v0, v2

    .line 253
    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionCESize_:I

    sub-int v0, v5, v4

    .line 255
    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCESize_:I

    sub-int v0, v6, v5

    .line 256
    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCEMaxSizeSize_:I

    sub-int/2addr v7, v6

    .line 257
    iput v7, p0, Lcom/ibm/icu/text/CollatorReader;->m_unsafeSize_:I

    mul-int v8, v8, v9

    mul-int/lit8 v8, v8, 0x2

    .line 259
    iput v8, p0, Lcom/ibm/icu/text/CollatorReader;->m_UCAcontractionSize_:I

    mul-int/lit8 v0, v3, 0x2

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v0, v3

    .line 264
    iput v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionSize_:I

    .line 266
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    shr-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    .line 267
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    shr-int/2addr v0, v10

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    return-void

    .line 241
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Internal Error: Header size error"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readImp(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;)[C
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollatorReader;->readHeader(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 336
    iget v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_headerSize_:I

    .line 338
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollatorReader;->readOptions(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 339
    iget v1, p0, Lcom/ibm/icu/text/CollatorReader;->m_optionSize_:I

    add-int/2addr v0, v1

    .line 340
    iget v1, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionSize_:I

    shr-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionSize_:I

    .line 341
    new-array v1, v1, [I

    iput-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 342
    :goto_0
    iget v3, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionSize_:I

    if-ge v2, v3, :cond_0

    .line 343
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    shl-int/lit8 v2, v3, 0x2

    add-int/2addr v0, v2

    .line 346
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionIndexSize_:I

    const/4 v3, 0x1

    if-lez v2, :cond_3

    shr-int/2addr v2, v3

    .line 347
    iput v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionIndexSize_:I

    .line 348
    new-array v2, v2, [C

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    const/4 v2, 0x0

    .line 349
    :goto_1
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionIndexSize_:I

    if-ge v2, v4, :cond_1

    .line 350
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readChar()C

    move-result v5

    aput-char v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    shl-int/lit8 v2, v4, 0x1

    add-int/2addr v0, v2

    .line 353
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionCESize_:I

    shr-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionCESize_:I

    .line 354
    new-array v2, v2, [I

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    const/4 v2, 0x0

    .line 355
    :goto_2
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionCESize_:I

    if-ge v2, v4, :cond_2

    .line 356
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    shl-int/lit8 v2, v4, 0x2

    add-int/2addr v0, v2

    .line 360
    :cond_3
    new-instance v2, Lcom/ibm/icu/impl/IntTrie;

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;->getInstance()Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Lcom/ibm/icu/impl/IntTrie;-><init>(Ljava/io/InputStream;Lcom/ibm/icu/impl/Trie$DataManipulate;)V

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    .line 361
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v2}, Lcom/ibm/icu/impl/IntTrie;->isLatin1Linear()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 365
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v2}, Lcom/ibm/icu/impl/IntTrie;->getSerializedDataSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 366
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCESize_:I

    shr-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCESize_:I

    .line 367
    new-array v2, v2, [I

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    const/4 v2, 0x0

    .line 368
    :goto_3
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCESize_:I

    if-ge v2, v4, :cond_4

    .line 369
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    shl-int/lit8 v2, v4, 0x2

    add-int/2addr v0, v2

    .line 372
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCEMaxSizeSize_:I

    new-array v2, v2, [B

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    const/4 v2, 0x0

    .line 373
    :goto_4
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_expansionEndCEMaxSizeSize_:I

    if-ge v2, v4, :cond_5

    .line 374
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    aput-byte v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    add-int/2addr v0, v4

    .line 377
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_unsafeSize_:I

    new-array v2, v2, [B

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    const/4 v2, 0x0

    .line 378
    :goto_5
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_unsafeSize_:I

    if-ge v2, v4, :cond_6

    .line 379
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    aput-byte v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_6
    add-int/2addr v0, v4

    if-eqz p2, :cond_7

    .line 387
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_UCAConstOffset_:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionSize_:I

    goto :goto_6

    .line 389
    :cond_7
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_size_:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionSize_:I

    .line 391
    :goto_6
    iget v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionSize_:I

    new-array v2, v2, [B

    iput-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    const/4 v2, 0x0

    .line 392
    :goto_7
    iget v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_contractionSize_:I

    if-ge v2, v4, :cond_8

    .line 393
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    iget-object v5, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    aput-byte v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_8
    add-int/2addr v0, v4

    if-eqz p2, :cond_a

    .line 397
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TERTIARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 399
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TERTIARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 401
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TERTIARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 403
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TERTIARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 405
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_PRIMARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 407
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_PRIMARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 409
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_SECONDARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 411
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_SECONDARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 413
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_SECONDARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 415
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_SECONDARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 417
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_PRIMARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 419
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_PRIMARY_IGNORABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 421
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 423
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 425
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 427
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 429
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_NON_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 431
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_NON_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 433
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_NON_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 435
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_NON_VARIABLE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 437
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->RESET_TOP_VALUE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 439
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->RESET_TOP_VALUE_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 441
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 443
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 445
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_IMPLICIT_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 447
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_IMPLICIT_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 449
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TRAILING_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 451
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TRAILING_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 453
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TRAILING_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v1

    .line 455
    iget-object v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TRAILING_:[I

    iget-object v4, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    aput v4, v2, v3

    .line 457
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_TOP_MIN_:I

    .line 459
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MIN_:I

    .line 461
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MAX_:I

    .line 463
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_TRAILING_MIN_:I

    .line 465
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_TRAILING_MAX_:I

    .line 467
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_SPECIAL_MIN_:I

    .line 469
    iget-object v2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    iput v2, p2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_SPECIAL_MAX_:I

    add-int/lit16 v0, v0, 0x94

    .line 474
    iget p2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_scriptToLeadBytes:I

    sub-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    .line 475
    new-array v2, p2, [C

    :goto_8
    if-ge v1, p2, :cond_9

    .line 477
    iget-object v3, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readChar()C

    move-result v3

    aput-char v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 479
    :cond_9
    iget p2, p0, Lcom/ibm/icu/text/CollatorReader;->m_UCAcontractionSize_:I

    add-int/2addr v0, p2

    goto :goto_9

    :cond_a
    const/4 v2, 0x0

    :goto_9
    if-eqz p3, :cond_b

    int-to-long v3, v0

    .line 483
    iget-object p2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    iget p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_scriptToLeadBytes:I

    sub-int/2addr p1, v0

    int-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide p1

    add-long/2addr v3, p1

    long-to-int p1, v3

    .line 484
    iget-object p2, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {p3, p2}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->read(Ljava/io/DataInputStream;)V

    .line 485
    invoke-virtual {p3}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->getSerializedDataSize()I

    move-result p2

    add-int v0, p1, p2

    .line 488
    :cond_b
    iget p1, p0, Lcom/ibm/icu/text/CollatorReader;->m_size_:I

    if-ne v0, p1, :cond_c

    return-object v2

    .line 490
    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Internal Error: Data file size error"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 362
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Data corrupted, Collator Tries expected to have linear latin one data arrays"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_b

    :goto_a
    throw p1

    :goto_b
    goto :goto_a
.end method

.method private static readInverseUCA(Ljava/io/InputStream;)Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    sget-object v0, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_DATA_FORMAT_ID_:[B

    sget-object v1, Lcom/ibm/icu/text/CollatorReader;->INVERSE_UCA_AUTHENTICATE_:Lcom/ibm/icu/impl/ICUBinary$Authenticate;

    invoke-static {p0, v0, v1}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    move-result-object v0

    .line 511
    invoke-static {}, Lcom/ibm/icu/lang/UCharacter;->getUnicodeVersion()Lcom/ibm/icu/util/VersionInfo;

    move-result-object v1

    const/4 v2, 0x0

    .line 512
    aget-byte v3, v0, v2

    invoke-virtual {v1}, Lcom/ibm/icu/util/VersionInfo;->getMajor()I

    move-result v4

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    aget-byte v0, v0, v3

    invoke-virtual {v1}, Lcom/ibm/icu/util/VersionInfo;->getMinor()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 516
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;-><init>()V

    .line 517
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 518
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    .line 519
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 520
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 521
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    .line 522
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    .line 523
    invoke-static {v1}, Lcom/ibm/icu/text/CollatorReader;->readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v4

    iput-object v4, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    const/16 v4, 0x8

    .line 524
    invoke-virtual {v1, v4}, Ljava/io/DataInputStream;->skipBytes(I)I

    mul-int/lit8 p0, p0, 0x3

    .line 527
    new-array v4, p0, [I

    iput-object v4, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    .line 528
    new-array v4, v3, [C

    iput-object v4, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_continuations_:[C

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p0, :cond_0

    .line 531
    iget-object v5, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v2, v3, :cond_1

    .line 534
    iget-object p0, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_continuations_:[C

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readChar()C

    move-result v4

    aput-char v4, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 536
    :cond_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    return-object v0

    .line 513
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unicode version in binary image is not compatible with the current Unicode version"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method private readOptions(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultVariableTopValue_:I

    .line 283
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x11

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    .line 285
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    const/16 v4, 0x14

    if-ne v0, v4, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    .line 287
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    .line 291
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, v3, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 292
    :goto_2
    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    .line 294
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, v3, :cond_3

    const/16 v0, 0x11

    goto :goto_3

    :cond_3
    const/16 v0, 0x10

    .line 301
    :goto_3
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    .line 302
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    .line 304
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, v3, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    .line 306
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, v3, :cond_5

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    iput-boolean v1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsNumericCollation_:Z

    .line 308
    iget-object p1, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    const-wide/16 v0, 0x3c

    invoke-virtual {p1, v0, v1}, Ljava/io/DataInputStream;->skip(J)J

    const/16 p1, 0x60

    .line 310
    iget-object v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_dataInputStream_:Ljava/io/DataInputStream;

    iget v1, p0, Lcom/ibm/icu/text/CollatorReader;->m_optionSize_:I

    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 311
    iget v0, p0, Lcom/ibm/icu/text/CollatorReader;->m_optionSize_:I

    if-lt v0, p1, :cond_6

    return-void

    .line 313
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Internal Error: Option size error"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected static readVersion(Ljava/io/DataInputStream;)Lcom/ibm/icu/util/VersionInfo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 552
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 553
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    const/4 v3, 0x1

    aput-byte v1, v0, v3

    .line 554
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    const/4 v4, 0x2

    aput-byte v1, v0, v4

    .line 555
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    .line 557
    aget-byte p0, v0, v2

    aget-byte v2, v0, v3

    aget-byte v3, v0, v4

    aget-byte v0, v0, v1

    invoke-static {p0, v2, v3, v0}, Lcom/ibm/icu/util/VersionInfo;->getInstance(IIII)Lcom/ibm/icu/util/VersionInfo;

    move-result-object p0

    return-object p0
.end method
