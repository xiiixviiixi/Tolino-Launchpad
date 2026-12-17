.class public final Lcom/ibm/icu/impl/UPropertyAliases;
.super Ljava/lang/Object;
.source "UPropertyAliases.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;
    }
.end annotation


# static fields
.field private static final DATA_FORMAT:[B

.field public static final INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

.field private static final IS_ACCEPTABLE:Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;

.field private static final IX_BYTE_TRIES_OFFSET:I = 0x1

.field private static final IX_NAME_GROUPS_OFFSET:I = 0x2

.field private static final IX_RESERVED3_OFFSET:I = 0x3

.field private static final IX_VALUE_MAPS_OFFSET:I


# instance fields
.field private bytesTries:[B

.field private nameGroups:Ljava/lang/String;

.field private valueMaps:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 76
    new-instance v0, Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;-><init>(Lcom/ibm/icu/impl/UPropertyAliases$1;)V

    sput-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->IS_ACCEPTABLE:Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 77
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->DATA_FORMAT:[B

    .line 231
    :try_start_0
    new-instance v0, Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-direct {v0}, Lcom/ibm/icu/impl/UPropertyAliases;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 234
    new-instance v1, Ljava/util/MissingResourceException;

    const-string v2, "Could not construct UPropertyAliases. Missing pnames.icu"

    const-string v3, ""

    invoke-direct {v1, v2, v3, v3}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    invoke-virtual {v1, v0}, Ljava/util/MissingResourceException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 237
    throw v1

    :array_0
    .array-data 1
        0x70t
        0x6et
        0x61t
        0x6dt
    .end array-data
.end method

.method private constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "data/icudt48b/pnames.icu"

    .line 124
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->getRequiredStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/UPropertyAliases;->load(Ljava/io/InputStream;)V

    return-void
.end method

.method private static asciiToLowercase(I)I
    .locals 1

    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x20

    :cond_0
    return p0
.end method

.method public static compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 326
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x5f

    const/16 v7, 0x2d

    const/16 v8, 0x20

    if-ge v1, v5, :cond_1

    .line 327
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v8, :cond_0

    if-eq v3, v7, :cond_0

    if-eq v3, v6, :cond_0

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :cond_0
    :pswitch_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 337
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_3

    .line 338
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v8, :cond_2

    if-eq v4, v7, :cond_2

    if-eq v4, v6, :cond_2

    packed-switch v4, :pswitch_data_1

    goto :goto_2

    :cond_2
    :pswitch_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 349
    :cond_3
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ne v1, v5, :cond_4

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    .line 350
    :goto_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v2, v7, :cond_5

    goto :goto_4

    :cond_5
    const/4 v6, 0x0

    :goto_4
    if-eqz v5, :cond_7

    if-eqz v6, :cond_6

    return v0

    :cond_6
    const/4 v3, 0x0

    goto :goto_5

    :cond_7
    if-eqz v6, :cond_8

    const/4 v4, 0x0

    .line 358
    :cond_8
    :goto_5
    invoke-static {v3}, Lcom/ibm/icu/impl/UPropertyAliases;->asciiToLowercase(I)I

    move-result v5

    invoke-static {v4}, Lcom/ibm/icu/impl/UPropertyAliases;->asciiToLowercase(I)I

    move-result v6

    sub-int/2addr v5, v6

    if-eqz v5, :cond_9

    return v5

    :cond_9
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x9
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private containsName(Lcom/ibm/icu/util/BytesTrie;Ljava/lang/CharSequence;)Z
    .locals 5

    .line 208
    sget-object v0, Lcom/ibm/icu/util/BytesTrie$Result;->NO_VALUE:Lcom/ibm/icu/util/BytesTrie$Result;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 209
    :goto_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 210
    invoke-interface {p2, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_2

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_2

    const/16 v4, 0x20

    if-eq v3, v4, :cond_2

    const/16 v4, 0x9

    if-gt v4, v3, :cond_0

    const/16 v4, 0xd

    if-gt v3, v4, :cond_0

    goto :goto_1

    .line 215
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/util/BytesTrie$Result;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 218
    :cond_1
    invoke-static {v3}, Lcom/ibm/icu/impl/UPropertyAliases;->asciiToLowercase(I)I

    move-result v0

    .line 219
    invoke-virtual {p1, v0}, Lcom/ibm/icu/util/BytesTrie;->next(I)Lcom/ibm/icu/util/BytesTrie$Result;

    move-result-object v0

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 221
    :cond_3
    invoke-virtual {v0}, Lcom/ibm/icu/util/BytesTrie$Result;->hasValue()Z

    move-result p1

    return p1
.end method

.method private findProperty(I)I
    .locals 6

    .line 129
    iget-object v0, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    :goto_0
    if-lez v0, :cond_2

    .line 131
    iget-object v3, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    aget v4, v3, v2

    add-int/lit8 v5, v2, 0x1

    .line 132
    aget v3, v3, v5

    add-int/lit8 v2, v2, 0x2

    if-ge p1, v4, :cond_0

    goto :goto_1

    :cond_0
    if-ge p1, v3, :cond_1

    sub-int/2addr p1, v4

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr v2, p1

    return v2

    :cond_1
    sub-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method private findPropertyValueNameGroup(II)I
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 150
    iget-object v1, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    add-int/lit8 v2, p1, 0x1

    aget p1, v1, p1

    const/16 v1, 0x10

    if-ge p1, v1, :cond_3

    :goto_0
    if-lez p1, :cond_7

    .line 155
    iget-object v1, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    aget v3, v1, v2

    add-int/lit8 v4, v2, 0x1

    .line 156
    aget v4, v1, v4

    add-int/lit8 v2, v2, 0x2

    if-ge p2, v3, :cond_1

    goto :goto_1

    :cond_1
    if-ge p2, v4, :cond_2

    add-int/2addr v2, p2

    sub-int/2addr v2, v3

    .line 162
    aget p1, v1, v2

    return p1

    :cond_2
    sub-int/2addr v4, v3

    add-int/2addr v2, v4

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_3
    add-int/2addr p1, v2

    sub-int/2addr p1, v1

    move v1, v2

    .line 171
    :cond_4
    iget-object v3, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    aget v4, v3, v1

    if-ge p2, v4, :cond_5

    goto :goto_1

    :cond_5
    if-ne p2, v4, :cond_6

    add-int/2addr p1, v1

    sub-int/2addr p1, v2

    .line 176
    aget p1, v3, p1

    return p1

    :cond_6
    add-int/lit8 v1, v1, 0x1

    if-lt v1, p1, :cond_4

    :cond_7
    :goto_1
    return v0
.end method

.method private getName(II)Ljava/lang/String;
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/ibm/icu/impl/UPropertyAliases;->nameGroups:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ltz p2, :cond_4

    if-le p1, p2, :cond_4

    :goto_0
    if-lez p2, :cond_1

    .line 190
    :goto_1
    iget-object p1, p0, Lcom/ibm/icu/impl/UPropertyAliases;->nameGroups:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eqz p1, :cond_0

    move v1, v0

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, -0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    .line 194
    :goto_2
    iget-object p2, p0, Lcom/ibm/icu/impl/UPropertyAliases;->nameGroups:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-eqz p2, :cond_2

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    if-ne v1, p1, :cond_3

    const/4 p1, 0x0

    return-object p1

    .line 200
    :cond_3
    iget-object p2, p0, Lcom/ibm/icu/impl/UPropertyAliases;->nameGroups:Ljava/lang/String;

    invoke-virtual {p2, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 186
    :cond_4
    new-instance p1, Lcom/ibm/icu/impl/IllegalIcuArgumentException;

    const-string p2, "Invalid property (value) name choice"

    invoke-direct {p1, p2}, Lcom/ibm/icu/impl/IllegalIcuArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method private getPropertyOrValueEnum(ILjava/lang/CharSequence;)I
    .locals 2

    .line 277
    new-instance v0, Lcom/ibm/icu/util/BytesTrie;

    iget-object v1, p0, Lcom/ibm/icu/impl/UPropertyAliases;->bytesTries:[B

    invoke-direct {v0, v1, p1}, Lcom/ibm/icu/util/BytesTrie;-><init>([BI)V

    .line 278
    invoke-direct {p0, v0, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->containsName(Lcom/ibm/icu/util/BytesTrie;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 279
    invoke-virtual {v0}, Lcom/ibm/icu/util/BytesTrie;->getValue()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private load(Ljava/io/InputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 82
    sget-object v1, Lcom/ibm/icu/impl/UPropertyAliases;->DATA_FORMAT:[B

    sget-object v2, Lcom/ibm/icu/impl/UPropertyAliases;->IS_ACCEPTABLE:Lcom/ibm/icu/impl/UPropertyAliases$IsAcceptable;

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/impl/ICUBinary;->readHeader(Ljava/io/InputStream;[BLcom/ibm/icu/impl/ICUBinary$Authenticate;)[B

    .line 83
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 84
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    const/16 v2, 0x8

    if-lt v0, v2, :cond_3

    .line 88
    new-array v2, v0, [I

    mul-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    .line 89
    aput v3, v2, v4

    const/4 v3, 0x1

    const/4 v5, 0x1

    :goto_0
    if-ge v5, v0, :cond_0

    .line 91
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 95
    :cond_0
    aget v0, v2, v4

    .line 96
    aget v3, v2, v3

    sub-int v0, v3, v0

    .line 97
    div-int/lit8 v0, v0, 0x4

    .line 98
    new-array v5, v0, [I

    iput-object v5, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v0, :cond_1

    .line 100
    iget-object v6, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    .line 105
    aget v0, v2, v0

    sub-int v3, v0, v3

    .line 107
    new-array v3, v3, [B

    iput-object v3, p0, Lcom/ibm/icu/impl/UPropertyAliases;->bytesTries:[B

    .line 108
    invoke-virtual {v1, v3}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v3, 0x3

    .line 112
    aget v2, v2, v3

    sub-int/2addr v2, v0

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_2
    if-ge v4, v2, :cond_2

    .line 116
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 118
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/impl/UPropertyAliases;->nameGroups:Ljava/lang/String;

    .line 120
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    .line 86
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "pnames.icu: not enough indexes"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public getPropertyEnum(Ljava/lang/CharSequence;)I
    .locals 1

    const/4 v0, 0x0

    .line 291
    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyOrValueEnum(ILjava/lang/CharSequence;)I

    move-result p1

    return p1
.end method

.method public getPropertyName(II)Ljava/lang/String;
    .locals 2

    .line 248
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->findProperty(I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 253
    iget-object p1, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    aget p1, p1, v0

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->getName(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 250
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid property enum "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " (0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public getPropertyValueEnum(ILjava/lang/CharSequence;)I
    .locals 3

    .line 298
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->findProperty(I)I

    move-result v0

    const-string v1, " (0x"

    if-eqz v0, :cond_1

    .line 303
    iget-object v2, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    add-int/lit8 v0, v0, 0x1

    aget v0, v2, v0

    if-eqz v0, :cond_0

    .line 311
    aget p1, v2, v0

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyOrValueEnum(ILjava/lang/CharSequence;)I

    move-result p1

    return p1

    .line 305
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Property "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") does not have named values"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 300
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid property enum "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public getPropertyValueName(III)Ljava/lang/String;
    .locals 3

    .line 262
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->findProperty(I)I

    move-result v0

    const-string v1, " (0x"

    if-eqz v0, :cond_1

    .line 267
    iget-object v2, p0, Lcom/ibm/icu/impl/UPropertyAliases;->valueMaps:[I

    add-int/lit8 v0, v0, 0x1

    aget v0, v2, v0

    invoke-direct {p0, v0, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->findPropertyValueNameGroup(II)I

    move-result p2

    if-eqz p2, :cond_0

    .line 273
    invoke-direct {p0, p2, p3}, Lcom/ibm/icu/impl/UPropertyAliases;->getName(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 269
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Property "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") does not have named values"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 264
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid property enum "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
