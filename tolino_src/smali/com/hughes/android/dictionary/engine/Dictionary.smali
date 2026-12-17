.class public Lcom/hughes/android/dictionary/engine/Dictionary;
.super Ljava/lang/Object;
.source "Dictionary.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/Dictionary;",
        ">;"
    }
.end annotation


# static fields
.field static final CACHE_SIZE:I = 0x1388

.field static final CURRENT_DICT_VERSION:I = 0x6

.field static final END_OF_DICTIONARY:Ljava/lang/String; = "END OF DICTIONARY"


# instance fields
.field final creationMillis:J

.field final dictFileVersion:I

.field public final dictInfo:Ljava/lang/String;

.field public final htmlEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;"
        }
    .end annotation
.end field

.field final htmlEntryIndexSerializer:Lcom/hughes/util/raf/RAFListSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final indexSerializer:Lcom/hughes/util/raf/RAFListSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "Lcom/hughes/android/dictionary/engine/Index;",
            ">;"
        }
    .end annotation
.end field

.field public final indices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/Index;",
            ">;"
        }
    .end annotation
.end field

.field public final pairEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/PairEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final sources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/EntrySource;",
            ">;"
        }
    .end annotation
.end field

.field public final textEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/TextEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/RandomAccessFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Lcom/hughes/android/dictionary/engine/Dictionary$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Dictionary$1;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    .line 124
    new-instance v0, Lcom/hughes/android/dictionary/engine/Dictionary$2;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Dictionary$2;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntryIndexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    .line 69
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    if-ltz v0, :cond_2

    const/4 v1, 0x6

    if-gt v0, v1, :cond_2

    .line 73
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->creationMillis:J

    .line 74
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictInfo:Ljava/lang/String;

    .line 78
    :try_start_0
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->sources:Ljava/util/List;

    .line 80
    invoke-virtual {v0}, Lcom/hughes/util/raf/RAFList;->getEndOffset()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 82
    new-instance v0, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    .line 83
    new-instance v0, Lcom/hughes/android/dictionary/engine/TextEntry$Serializer;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/TextEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-static {p1, v0, v2, v3}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    .line 84
    iget v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v2, 0x5

    if-lt v0, v2, :cond_0

    .line 85
    new-instance v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Serializer;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-static {p1, v0, v2, v3}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    goto :goto_0

    .line 87
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    .line 89
    :goto_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    invoke-static {v0}, Lcom/hughes/util/CachingList;->createFullyCached(Ljava/util/List;)Lcom/hughes/util/CachingList;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object p1

    const-string v0, "END OF DICTIONARY"

    .line 96
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 97
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dictionary seems corrupt: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p1

    .line 91
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RuntimeException loading dictionary"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v0, p1}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 93
    throw v0

    .line 71
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid dictionary version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Lcom/hughes/android/dictionary/engine/Dictionary$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Dictionary$1;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    .line 124
    new-instance v0, Lcom/hughes/android/dictionary/engine/Dictionary$2;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Dictionary$2;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntryIndexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    const/4 v0, 0x6

    .line 58
    iput v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->creationMillis:J

    .line 60
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictInfo:Ljava/lang/String;

    .line 61
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    .line 62
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    .line 63
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    .line 64
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->sources:Ljava/util/List;

    .line 65
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    return-void
.end method

.method public static getDictionaryInfo(Ljava/io/File;)Lcom/hughes/android/dictionary/DictionaryInfo;
    .locals 5

    const/4 v0, 0x0

    .line 161
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    :try_start_1
    new-instance v2, Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {v2, v1}, Lcom/hughes/android/dictionary/engine/Dictionary;-><init>(Ljava/io/RandomAccessFile;)V

    .line 163
    invoke-virtual {v2}, Lcom/hughes/android/dictionary/engine/Dictionary;->getDictionaryInfo()Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v2

    .line 164
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    .line 165
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedBytes:J

    .line 166
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 175
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-object v2

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catch_1
    nop

    goto :goto_3

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v0, :cond_0

    .line 173
    :try_start_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 178
    :cond_0
    :goto_2
    throw p0

    :catch_3
    move-object v1, v0

    :goto_3
    if-eqz v1, :cond_1

    .line 173
    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p0

    .line 175
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_4
    return-object v0
.end method


# virtual methods
.method public getDictionaryInfo()Lcom/hughes/android/dictionary/DictionaryInfo;
    .locals 4

    .line 149
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryInfo;

    invoke-direct {v0}, Lcom/hughes/android/dictionary/DictionaryInfo;-><init>()V

    .line 150
    iget-wide v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->creationMillis:J

    iput-wide v1, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->creationMillis:J

    .line 151
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictInfo:Ljava/lang/String;

    iput-object v1, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->dictInfo:Ljava/lang/String;

    .line 152
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/Index;

    .line 153
    iget-object v3, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-virtual {v2}, Lcom/hughes/android/dictionary/engine/Index;->getIndexInfo()Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 7

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dictInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->sources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/EntrySource;

    new-array v4, v4, [Ljava/lang/Object;

    .line 138
    iget-object v5, v1, Lcom/hughes/android/dictionary/engine/EntrySource;->name:Ljava/lang/String;

    aput-object v5, v4, v3

    iget v1, v1, Lcom/hughes/android/dictionary/engine/EntrySource;->numEntries:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v2

    const-string v1, "EntrySource: %s %d\n"

    invoke-virtual {p1, v1, v4}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_0

    .line 140
    :cond_0
    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    .line 141
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/Index;

    new-array v5, v4, [Ljava/lang/Object;

    .line 142
    iget-object v6, v1, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    aput-object v6, v5, v3

    iget-object v6, v1, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    aput-object v6, v5, v2

    const-string v6, "Index: %s %s\n"

    invoke-virtual {p1, v6, v5}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 143
    invoke-virtual {v1, p1}, Lcom/hughes/android/dictionary/engine/Index;->print(Ljava/io/PrintStream;)V

    .line 144
    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 104
    iget-wide v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->creationMillis:J

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->writeLong(J)V

    .line 105
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictInfo:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->sources:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    .line 107
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    .line 108
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/TextEntry$Serializer;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/engine/TextEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    .line 109
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/HtmlEntry$Serializer;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    .line 110
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Dictionary;->indexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    const-string v0, "END OF DICTIONARY"

    .line 111
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    return-void
.end method
