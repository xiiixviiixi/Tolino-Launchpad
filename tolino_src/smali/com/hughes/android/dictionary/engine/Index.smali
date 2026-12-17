.class public final Lcom/hughes/android/dictionary/engine/Index;
.super Ljava/lang/Object;
.source "Index.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/Index;",
        ">;"
    }
.end annotation


# static fields
.field static final CACHE_SIZE:I = 0x1388

.field static final INDEX_ENTRY_TO_TOKEN:Lcom/hughes/util/TransformingList$Transformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/TransformingList$Transformer<",
            "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_SEARCH_ROWS:I = 0x3e8


# instance fields
.field public final dict:Lcom/hughes/android/dictionary/engine/Dictionary;

.field private final indexEntrySerializer:Lcom/hughes/util/raf/RAFSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFSerializer<",
            "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final longName:Ljava/lang/String;

.field mainTokenCount:I

.field private normalizer:Lcom/ibm/icu/text/Transliterator;

.field final normalizerRules:Ljava/lang/String;

.field private final prefixToNumRows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field public final shortName:Ljava/lang/String;

.field public final sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

.field public final sortedIndexEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final stoplist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final swapPairEntries:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 223
    new-instance v0, Lcom/hughes/android/dictionary/engine/Index$2;

    invoke-direct {v0}, Lcom/hughes/android/dictionary/engine/Index$2;-><init>()V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Index;->INDEX_ENTRY_TO_TOKEN:Lcom/hughes/util/TransformingList$Transformer;

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 78
    iput v0, p0, Lcom/hughes/android/dictionary/engine/Index;->mainTokenCount:I

    .line 157
    new-instance v0, Lcom/hughes/android/dictionary/engine/Index$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Index$1;-><init>(Lcom/hughes/android/dictionary/engine/Index;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->indexEntrySerializer:Lcom/hughes/util/raf/RAFSerializer;

    .line 292
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->prefixToNumRows:Ljava/util/Map;

    .line 114
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    .line 115
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    .line 116
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    .line 117
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    .line 118
    invoke-static {v0}, Lcom/hughes/android/dictionary/engine/Language;->lookup(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/Language;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    .line 119
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizerRules:Ljava/lang/String;

    .line 120
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readBoolean()Z

    move-result v1

    iput-boolean v1, p0, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    .line 121
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    if-eqz v1, :cond_2

    .line 124
    iget v0, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 125
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/Index;->mainTokenCount:I

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->indexEntrySerializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-static {p2, v0, v1, v2}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    .line 128
    iget p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v0, 0x4

    if-lt p1, v0, :cond_1

    .line 129
    new-instance p1, Lcom/hughes/util/raf/SerializableSerializer;

    invoke-direct {p1}, Lcom/hughes/util/raf/SerializableSerializer;-><init>()V

    invoke-virtual {p1, p2}, Lcom/hughes/util/raf/SerializableSerializer;->read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->stoplist:Ljava/util/Set;

    goto :goto_0

    .line 131
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->stoplist:Ljava/util/Set;

    .line 133
    :goto_0
    new-instance p1, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;

    invoke-direct {p1, p0}, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Index;)V

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-static {p2, p1, v2, v3}, Lcom/hughes/util/raf/UniformRAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/UniformRAFList;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    return-void

    .line 122
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsupported language: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/lang/String;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Language;Ljava/lang/String;ZLjava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hughes/android/dictionary/engine/Dictionary;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/hughes/android/dictionary/engine/Language;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 78
    iput v0, p0, Lcom/hughes/android/dictionary/engine/Index;->mainTokenCount:I

    .line 157
    new-instance v0, Lcom/hughes/android/dictionary/engine/Index$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/engine/Index$1;-><init>(Lcom/hughes/android/dictionary/engine/Index;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->indexEntrySerializer:Lcom/hughes/util/raf/RAFSerializer;

    .line 292
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->prefixToNumRows:Ljava/util/Map;

    .line 83
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    .line 84
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    .line 85
    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    .line 86
    iput-object p4, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    .line 87
    iput-object p5, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizerRules:Ljava/lang/String;

    .line 88
    iput-boolean p6, p0, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    .line 89
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    .line 90
    iput-object p7, p0, Lcom/hughes/android/dictionary/engine/Index;->stoplist:Ljava/util/Set;

    .line 91
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    const/4 p1, 0x0

    .line 93
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizer:Lcom/ibm/icu/text/Transliterator;

    return-void
.end method

.method private final declared-synchronized getUpperBoundOnRowsStartingWith(Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicBoolean;)I
    .locals 5

    monitor-enter p0

    .line 294
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->prefixToNumRows:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 296
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 298
    :cond_0
    :try_start_1
    invoke-virtual {p0, p1, p3}, Lcom/hughes/android/dictionary/engine/Index;->findInsertionPointIndex(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)I

    move-result v1

    const/4 v2, 0x0

    .line 301
    :goto_0
    iget-object v3, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 302
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    const/4 p1, -0x1

    monitor-exit p0

    return p1

    .line 303
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 304
    invoke-static {v3}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->access$000(Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 307
    :cond_2
    iget v4, v3, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    iget-object v3, v3, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v4, v3

    add-int/2addr v2, v4

    if-le v2, p2, :cond_3

    .line 309
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Giving up, too many words with prefix: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 313
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/hughes/android/dictionary/engine/Index;->prefixToNumRows:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 314
    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method private normalizeToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 427
    invoke-static {v0}, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init(Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/Index;->normalizer()Lcom/ibm/icu/text/Transliterator;

    move-result-object v0

    .line 429
    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/Transliterator;->transliterate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 432
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final windBackCase(Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicBoolean;)I
    .locals 2

    :cond_0
    if-lez p2, :cond_1

    .line 277
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 279
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_1
    return p2
.end method


# virtual methods
.method public findExact(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    sget-object v1, Lcom/hughes/android/dictionary/engine/Index;->INDEX_ENTRY_TO_TOKEN:Lcom/hughes/util/TransformingList$Transformer;

    invoke-static {v0, v1}, Lcom/hughes/util/TransformingList;->create(Ljava/util/List;Lcom/hughes/util/TransformingList$Transformer;)Lcom/hughes/util/TransformingList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/Index;->getSortComparator()Lcom/hughes/android/dictionary/engine/NormalizeComparator;

    move-result-object v1

    invoke-static {v0, p1, v1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 233
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public findInsertionPoint(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
    .locals 0

    .line 239
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Index;->findInsertionPointIndex(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 240
    iget-object p2, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public findInsertionPointIndex(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)I
    .locals 5

    .line 244
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/engine/Index;->normalizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 247
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 249
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    invoke-virtual {v1}, Lcom/hughes/android/dictionary/engine/Language;->getCollator()Lcom/ibm/icu/text/Collator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    add-int v3, v2, v0

    .line 251
    div-int/lit8 v3, v3, 0x2

    .line 252
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, -0x1

    return p1

    .line 255
    :cond_0
    iget-object v4, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 257
    invoke-virtual {v4}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Lcom/ibm/icu/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_1

    .line 259
    invoke-direct {p0, p1, v3, p2}, Lcom/hughes/android/dictionary/engine/Index;->windBackCase(Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicBoolean;)I

    move-result p1

    return p1

    :cond_1
    if-gez v4, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move v2, v3

    goto :goto_0

    .line 271
    :cond_3
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 272
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/hughes/android/dictionary/engine/Index;->windBackCase(Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicBoolean;)I

    move-result p1

    return p1
.end method

.method public getIndexInfo()Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;
    .locals 4

    .line 287
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    iget-object v2, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget v3, p0, Lcom/hughes/android/dictionary/engine/Index;->mainTokenCount:I

    invoke-direct {v0, v1, v2, v3}, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method public getSortComparator()Lcom/hughes/android/dictionary/engine/NormalizeComparator;
    .locals 3

    .line 110
    new-instance v0, Lcom/hughes/android/dictionary/engine/NormalizeComparator;

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/Index;->normalizer()Lcom/ibm/icu/text/Transliterator;

    move-result-object v1

    iget-object v2, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    invoke-virtual {v2}, Lcom/hughes/android/dictionary/engine/Language;->getCollator()Lcom/ibm/icu/text/Collator;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/hughes/android/dictionary/engine/NormalizeComparator;-><init>(Lcom/ibm/icu/text/Transliterator;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public final multiWordSearch(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 320
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 321
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 323
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 327
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    const v10, 0x7fffffff

    move-object v12, v9

    const/4 v11, 0x0

    .line 328
    :goto_0
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v13

    const/16 v14, 0x3e8

    const/4 v15, -0x1

    if-ge v11, v13, :cond_4

    .line 329
    invoke-virtual/range {p3 .. p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v13

    if-eqz v13, :cond_0

    return-object v9

    .line 330
    :cond_0
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 331
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Ljava/lang/String;

    invoke-direct {v0, v9}, Lcom/hughes/android/dictionary/engine/Index;->normalizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 333
    invoke-interface {v1, v11, v9}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 335
    iget-object v8, v0, Lcom/hughes/android/dictionary/engine/Index;->stoplist:Ljava/util/Set;

    invoke-interface {v8, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 336
    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 337
    invoke-direct {v0, v9, v14, v2}, Lcom/hughes/android/dictionary/engine/Index;->getUpperBoundOnRowsStartingWith(Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicBoolean;)I

    move-result v8

    if-eq v8, v15, :cond_2

    if-ge v8, v10, :cond_2

    if-nez v8, :cond_1

    .line 341
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_1
    move v10, v8

    move-object v12, v9

    .line 349
    :cond_2
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_3

    const-string v8, "[\\s]*"

    .line 350
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    :cond_3
    invoke-static {v9}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    const/4 v9, 0x0

    goto :goto_0

    .line 354
    :cond_4
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v12, :cond_5

    .line 357
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v12, v8

    check-cast v12, Ljava/lang/String;

    .line 358
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "Everything was in the stoplist!"

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 360
    :cond_5
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Searching using prefix: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", leastRows="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", searchTokens="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 363
    new-instance v8, Ljava/util/EnumMap;

    const-class v9, Lcom/hughes/android/dictionary/engine/RowMatchType;

    invoke-direct {v8, v9}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 364
    invoke-static {}, Lcom/hughes/android/dictionary/engine/RowMatchType;->values()[Lcom/hughes/android/dictionary/engine/RowMatchType;

    move-result-object v9

    array-length v10, v9

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_7

    aget-object v13, v9, v11

    .line 365
    sget-object v7, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    if-eq v13, v7, :cond_6

    .line 366
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8, v13, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    goto :goto_1

    :cond_7
    move-object/from16 v7, p1

    .line 372
    invoke-virtual {v0, v7, v2}, Lcom/hughes/android/dictionary/engine/Index;->findInsertionPointIndex(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)I

    move-result v7

    if-eq v7, v15, :cond_8

    .line 374
    iget-object v9, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 375
    iget-object v9, v7, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 376
    sget-object v9, Lcom/hughes/android/dictionary/engine/RowMatchType;->TITLE_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    iget v7, v7, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    :cond_8
    invoke-virtual {v0, v12, v2}, Lcom/hughes/android/dictionary/engine/Index;->findInsertionPointIndex(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)I

    move-result v7

    .line 382
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    const/4 v10, 0x0

    .line 384
    :goto_2
    iget-object v11, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_f

    if-ge v10, v14, :cond_f

    .line 386
    invoke-virtual/range {p3 .. p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11

    if-eqz v11, :cond_9

    const/4 v11, 0x0

    return-object v11

    .line 387
    :cond_9
    iget-object v11, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 388
    invoke-static {v11}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->access$000(Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_a

    goto :goto_5

    .line 395
    :cond_a
    iget v13, v11, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    add-int/lit8 v13, v13, 0x1

    .line 396
    :goto_3
    iget v15, v11, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    add-int/lit8 v15, v15, 0x1

    iget v14, v11, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    add-int/2addr v15, v14

    if-ge v13, v15, :cond_e

    iget-object v14, v0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_e

    .line 398
    invoke-virtual/range {p3 .. p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v14

    if-eqz v14, :cond_b

    const/4 v14, 0x0

    return-object v14

    :cond_b
    const/4 v14, 0x0

    .line 399
    iget-object v15, v0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v15, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/hughes/android/dictionary/engine/RowBase;

    .line 400
    invoke-virtual {v15}, Lcom/hughes/android/dictionary/engine/RowBase;->getRowKey()Lcom/hughes/android/dictionary/engine/RowBase$RowKey;

    move-result-object v14

    .line 401
    invoke-interface {v9, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_c

    goto :goto_4

    .line 404
    :cond_c
    invoke-interface {v9, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 405
    invoke-virtual/range {p0 .. p0}, Lcom/hughes/android/dictionary/engine/Index;->normalizer()Lcom/ibm/icu/text/Transliterator;

    move-result-object v14

    iget-boolean v2, v0, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    invoke-virtual {v15, v1, v6, v14, v2}, Lcom/hughes/android/dictionary/engine/RowBase;->matches(Ljava/util/List;Ljava/util/regex/Pattern;Lcom/ibm/icu/text/Transliterator;Z)Lcom/hughes/android/dictionary/engine/RowMatchType;

    move-result-object v2

    .line 406
    sget-object v14, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    if-eq v2, v14, :cond_d

    .line 407
    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    :cond_d
    :goto_4
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p3

    const/16 v14, 0x3e8

    goto :goto_3

    :cond_e
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, p3

    const/16 v14, 0x3e8

    goto :goto_2

    .line 415
    :cond_f
    :goto_5
    new-instance v1, Lcom/hughes/android/dictionary/engine/RowBase$LengthComparator;

    iget-boolean v2, v0, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    invoke-direct {v1, v2}, Lcom/hughes/android/dictionary/engine/RowBase$LengthComparator;-><init>(Z)V

    .line 416
    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    .line 417
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 418
    invoke-static {v7, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 419
    invoke-interface {v5, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_6

    .line 422
    :cond_10
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "searchDuration: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v5
.end method

.method public declared-synchronized normalizer()Lcom/ibm/icu/text/Transliterator;
    .locals 3

    monitor-enter p0

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizer:Lcom/ibm/icu/text/Transliterator;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 101
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizerRules:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/Transliterator;->createFromRules(Ljava/lang/String;Ljava/lang/String;I)Lcom/ibm/icu/text/Transliterator;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizer:Lcom/ibm/icu/text/Transliterator;

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizer:Lcom/ibm/icu/text/Transliterator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/RowBase;

    .line 153
    invoke-virtual {v1, p1}, Lcom/hughes/android/dictionary/engine/RowBase;->print(Ljava/io/PrintStream;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 140
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortLanguage:Lcom/hughes/android/dictionary/engine/Language;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/Language;->getIsoCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 141
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->normalizerRules:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 142
    iget-boolean v0, p0, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeBoolean(Z)V

    .line 143
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget v0, v0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 144
    iget v0, p0, Lcom/hughes/android/dictionary/engine/Index;->mainTokenCount:I

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->indexEntrySerializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V

    .line 147
    new-instance v0, Lcom/hughes/util/raf/SerializableSerializer;

    invoke-direct {v0}, Lcom/hughes/util/raf/SerializableSerializer;-><init>()V

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index;->stoplist:Ljava/util/Set;

    invoke-virtual {v0, p1, v1}, Lcom/hughes/util/raf/SerializableSerializer;->write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V

    .line 148
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;-><init>(Lcom/hughes/android/dictionary/engine/Index;)V

    const/4 v2, 0x5

    invoke-static {p1, v0, v1, v2}, Lcom/hughes/util/raf/UniformRAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;I)V

    return-void
.end method
