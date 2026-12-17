.class public Lcom/ibm/icu/impl/TextTrieMap;
.super Ljava/lang/Object;
.source "TextTrieMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/TextTrieMap$Node;,
        Lcom/ibm/icu/impl/TextTrieMap$LongestMatchHandler;,
        Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;,
        Lcom/ibm/icu/impl/TextTrieMap$CharIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field _ignoreCase:Z

.field private _root:Lcom/ibm/icu/impl/TextTrieMap$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/TextTrieMap<",
            "TV;>.Node;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Z)V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lcom/ibm/icu/impl/TextTrieMap$Node;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/ibm/icu/impl/TextTrieMap$Node;-><init>(Lcom/ibm/icu/impl/TextTrieMap;Lcom/ibm/icu/impl/TextTrieMap$1;)V

    iput-object v0, p0, Lcom/ibm/icu/impl/TextTrieMap;->_root:Lcom/ibm/icu/impl/TextTrieMap$Node;

    .line 31
    iput-boolean p1, p0, Lcom/ibm/icu/impl/TextTrieMap;->_ignoreCase:Z

    return-void
.end method

.method static synthetic access$200(Ljava/lang/CharSequence;)[C
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/ibm/icu/impl/TextTrieMap;->toCharArray(Ljava/lang/CharSequence;)[C

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300([CI)[C
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/TextTrieMap;->subArray([CI)[C

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400([CII)[C
    .locals 0

    .line 20
    invoke-static {p0, p1, p2}, Lcom/ibm/icu/impl/TextTrieMap;->subArray([CII)[C

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized find(Lcom/ibm/icu/impl/TextTrieMap$Node;Lcom/ibm/icu/impl/TextTrieMap$CharIterator;Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/impl/TextTrieMap<",
            "TV;>.Node;",
            "Lcom/ibm/icu/impl/TextTrieMap$CharIterator;",
            "Lcom/ibm/icu/impl/TextTrieMap$ResultHandler<",
            "TV;>;)V"
        }
    .end annotation

    monitor-enter p0

    .line 93
    :try_start_0
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TextTrieMap$Node;->values()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {p2}, Lcom/ibm/icu/impl/TextTrieMap$CharIterator;->processedLength()I

    move-result v1

    invoke-interface {p3, v1, v0}, Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;->handlePrefixMatch(ILjava/util/Iterator;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 96
    monitor-exit p0

    return-void

    .line 100
    :cond_0
    :try_start_1
    invoke-virtual {p1, p2}, Lcom/ibm/icu/impl/TextTrieMap$Node;->findMatch(Lcom/ibm/icu/impl/TextTrieMap$CharIterator;)Lcom/ibm/icu/impl/TextTrieMap$Node;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 102
    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/impl/TextTrieMap;->find(Lcom/ibm/icu/impl/TextTrieMap$Node;Lcom/ibm/icu/impl/TextTrieMap$CharIterator;Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static subArray([CI)[C
    .locals 3

    if-nez p1, :cond_0

    return-object p0

    .line 372
    :cond_0
    array-length v0, p0

    sub-int/2addr v0, p1

    new-array v1, v0, [C

    const/4 v2, 0x0

    .line 373
    invoke-static {p0, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method private static subArray([CII)[C
    .locals 2

    if-nez p1, :cond_0

    .line 378
    array-length v0, p0

    if-ne p2, v0, :cond_0

    return-object p0

    :cond_0
    sub-int/2addr p2, p1

    .line 381
    new-array v0, p2, [C

    const/4 v1, 0x0

    .line 382
    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static toCharArray(Ljava/lang/CharSequence;)[C
    .locals 4

    .line 361
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 363
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method


# virtual methods
.method public find(Ljava/lang/String;ILcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/ibm/icu/impl/TextTrieMap$ResultHandler<",
            "TV;>;)V"
        }
    .end annotation

    .line 88
    new-instance v0, Lcom/ibm/icu/impl/TextTrieMap$CharIterator;

    iget-boolean v1, p0, Lcom/ibm/icu/impl/TextTrieMap;->_ignoreCase:Z

    invoke-direct {v0, p1, p2, v1}, Lcom/ibm/icu/impl/TextTrieMap$CharIterator;-><init>(Ljava/lang/CharSequence;IZ)V

    .line 89
    iget-object p1, p0, Lcom/ibm/icu/impl/TextTrieMap;->_root:Lcom/ibm/icu/impl/TextTrieMap$Node;

    invoke-direct {p0, p1, v0, p3}, Lcom/ibm/icu/impl/TextTrieMap;->find(Lcom/ibm/icu/impl/TextTrieMap$Node;Lcom/ibm/icu/impl/TextTrieMap$CharIterator;Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V

    return-void
.end method

.method public find(Ljava/lang/String;Lcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/impl/TextTrieMap$ResultHandler<",
            "TV;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p0, p1, v0, p2}, Lcom/ibm/icu/impl/TextTrieMap;->find(Ljava/lang/String;ILcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/impl/TextTrieMap;->get(Ljava/lang/String;I)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/impl/TextTrieMap;->get(Ljava/lang/String;I[I)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;I[I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[I)",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 75
    new-instance v0, Lcom/ibm/icu/impl/TextTrieMap$LongestMatchHandler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/TextTrieMap$LongestMatchHandler;-><init>(Lcom/ibm/icu/impl/TextTrieMap$1;)V

    .line 76
    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/impl/TextTrieMap;->find(Ljava/lang/String;ILcom/ibm/icu/impl/TextTrieMap$ResultHandler;)V

    if-eqz p3, :cond_0

    .line 77
    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    .line 78
    invoke-virtual {v0}, Lcom/ibm/icu/impl/TextTrieMap$LongestMatchHandler;->getMatchLength()I

    move-result p2

    aput p2, p3, p1

    .line 80
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/impl/TextTrieMap$LongestMatchHandler;->getMatches()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/CharSequence;Ljava/lang/Object;)Lcom/ibm/icu/impl/TextTrieMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "TV;)",
            "Lcom/ibm/icu/impl/TextTrieMap<",
            "TV;>;"
        }
    .end annotation

    .line 41
    new-instance v0, Lcom/ibm/icu/impl/TextTrieMap$CharIterator;

    iget-boolean v1, p0, Lcom/ibm/icu/impl/TextTrieMap;->_ignoreCase:Z

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2, v1}, Lcom/ibm/icu/impl/TextTrieMap$CharIterator;-><init>(Ljava/lang/CharSequence;IZ)V

    .line 42
    iget-object p1, p0, Lcom/ibm/icu/impl/TextTrieMap;->_root:Lcom/ibm/icu/impl/TextTrieMap$Node;

    invoke-virtual {p1, v0, p2}, Lcom/ibm/icu/impl/TextTrieMap$Node;->add(Lcom/ibm/icu/impl/TextTrieMap$CharIterator;Ljava/lang/Object;)V

    return-object p0
.end method
