.class public Lde/telekom/epub/utils/TTFParser;
.super Ljava/lang/Object;
.source "TTFParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/TTFParser$NameRecord;,
        Lde/telekom/epub/utils/TTFParser$NameTableHeader;,
        Lde/telekom/epub/utils/TTFParser$TableDirectory;
    }
.end annotation


# static fields
.field public static COPYRIGHT:I = 0x0

.field public static DESCRIPTION:I = 0xa

.field public static DESIGNER:I = 0x9

.field public static FAMILY_NAME:I = 0x1

.field public static FONT_SUBFAMILY_NAME:I = 0x2

.field public static FULL_FONT_NAME:I = 0x4

.field public static LICENSE_DESCRIPTION:I = 0xd

.field public static LICENSE_INFO_URL:I = 0xe

.field public static MANUFACTURER:I = 0x8

.field public static POSTSCRIPT_NAME:I = 0x6

.field public static TRADEMARK:I = 0x7

.field public static UNIQUE_FONT_IDENTIFIER:I = 0x3

.field public static URL_DESIGNER:I = 0xc

.field public static URL_VENDOR:I = 0xb

.field public static VERSION:I = 0x5


# instance fields
.field private fontProperties:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    return-void
.end method

.method private parseInner(Ljava/io/RandomAccessFile;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    .line 72
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    .line 73
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v0

    const-wide/16 v1, 0xc

    .line 80
    invoke-virtual {p1, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v1, 0x4

    new-array v1, v1, [B

    .line 84
    new-instance v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lde/telekom/epub/utils/TTFParser$TableDirectory;-><init>(Lde/telekom/epub/utils/TTFParser$1;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_2

    .line 86
    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 87
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v1}, Ljava/lang/String;-><init>([B)V

    iput-object v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->name:Ljava/lang/String;

    .line 88
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v6

    iput v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->checkSum:I

    .line 89
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v6

    iput v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->offset:I

    .line 90
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v6

    iput v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->length:I

    .line 92
    iget-object v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->name:Ljava/lang/String;

    const-string v7, "name"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v0, 0x1

    goto :goto_2

    .line 95
    :cond_0
    iget-object v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->name:Ljava/lang/String;

    if-eqz v6, :cond_2

    iget-object v6, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_3

    return-void

    .line 105
    :cond_3
    iget v0, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->offset:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 106
    new-instance v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;

    invoke-direct {v0, v3}, Lde/telekom/epub/utils/TTFParser$NameTableHeader;-><init>(Lde/telekom/epub/utils/TTFParser$1;)V

    .line 107
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v1

    iput v1, v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;->fSelector:I

    .line 108
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v1

    iput v1, v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;->nRCount:I

    .line 109
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v1

    iput v1, v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;->storageOffset:I

    .line 111
    new-instance v1, Lde/telekom/epub/utils/TTFParser$NameRecord;

    invoke-direct {v1, v3}, Lde/telekom/epub/utils/TTFParser$NameRecord;-><init>(Lde/telekom/epub/utils/TTFParser$1;)V

    .line 112
    :goto_3
    iget v3, v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;->nRCount:I

    if-ge v4, v3, :cond_4

    .line 113
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->platformID:I

    .line 114
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->encodingID:I

    .line 115
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->languageID:I

    .line 116
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->nameID:I

    .line 117
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->stringLength:I

    .line 118
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readShort()S

    move-result v3

    iput v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->stringOffset:I

    .line 120
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v5

    .line 121
    iget v3, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->stringLength:I

    new-array v3, v3, [B

    .line 122
    iget v7, v2, Lde/telekom/epub/utils/TTFParser$TableDirectory;->offset:I

    iget v8, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->stringOffset:I

    add-int/2addr v7, v8

    iget v8, v0, Lde/telekom/epub/utils/TTFParser$NameTableHeader;->storageOffset:I

    add-int/2addr v7, v8

    int-to-long v7, v7

    .line 123
    invoke-virtual {p1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 124
    invoke-virtual {p1, v3}, Ljava/io/RandomAccessFile;->read([B)I

    .line 125
    new-instance v7, Ljava/lang/String;

    const-string/jumbo v8, "utf-16"

    invoke-static {v8}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v8

    invoke-direct {v7, v3, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 126
    iget-object v3, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    iget v8, v1, Lde/telekom/epub/utils/TTFParser$NameRecord;->nameID:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    invoke-virtual {p1, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method


# virtual methods
.method public getFontName()Ljava/lang/String;
    .locals 2

    .line 33
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    sget v1, Lde/telekom/epub/utils/TTFParser;->FULL_FONT_NAME:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    sget v1, Lde/telekom/epub/utils/TTFParser;->FULL_FONT_NAME:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 35
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    sget v1, Lde/telekom/epub/utils/TTFParser;->FAMILY_NAME:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 36
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    sget v1, Lde/telekom/epub/utils/TTFParser;->FAMILY_NAME:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFontPropertie(I)Ljava/lang/String;
    .locals 2

    .line 43
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFontProperties()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    return-object v0
.end method

.method public parse(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 58
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 59
    :try_start_1
    invoke-direct {p0, v1}, Lde/telekom/epub/utils/TTFParser;->parseInner(Ljava/io/RandomAccessFile;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    :try_start_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 66
    :catch_1
    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lde/telekom/epub/utils/TTFParser;->fontProperties:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
