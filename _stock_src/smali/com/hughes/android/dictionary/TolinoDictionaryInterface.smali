.class public Lcom/hughes/android/dictionary/TolinoDictionaryInterface;
.super Ljava/lang/Object;
.source "TolinoDictionaryInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;,
        Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;
    }
.end annotation


# static fields
.field static final LOG:Ljava/lang/String; = "QuickDic"

.field static final WHITESPACE:Ljava/util/regex/Pattern;


# instance fields
.field private final context:Landroid/content/Context;

.field private currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

.field dictFile:Ljava/io/File;

.field dictRaf:Ljava/io/RandomAccessFile;

.field dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

.field private dictionarySearchListener:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

.field index:Lcom/hughes/android/dictionary/engine/Index;

.field indexIndex:I

.field rowsToShow:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field private final searchExecutor:Ljava/util/concurrent/Executor;

.field final uiHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\\s+"

    .line 119
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->WHITESPACE:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionarySearchListener:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

    .line 94
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictFile:Ljava/io/File;

    .line 95
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    .line 96
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    const/4 v1, 0x0

    .line 97
    iput v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    .line 98
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 99
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->rowsToShow:Ljava/util/List;

    .line 101
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->uiHandler:Landroid/os/Handler;

    .line 102
    new-instance v1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$1;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$1;-><init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)V

    .line 103
    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->searchExecutor:Ljava/util/concurrent/Executor;

    .line 111
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    .line 123
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->context:Landroid/content/Context;

    .line 124
    invoke-virtual {p0, p2, p3}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->initDictionary(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->searchFinished(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionarySearchListener:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

    return-object p0
.end method

.method private searchFinished(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
    .locals 5

    .line 316
    iget-object v0, p1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "QuickDic"

    if-eqz v0, :cond_0

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Search operation was interrupted: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    if-eq p1, v0, :cond_1

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stale searchOperation finished: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 325
    :cond_1
    iget-object v0, p1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 326
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "searchFinished: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", searchResult="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 328
    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    .line 329
    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->uiHandler:Landroid/os/Handler;

    new-instance v2, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;

    invoke-direct {v2, p0, v0, p1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;-><init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V

    const-wide/16 v3, 0x14

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 4

    .line 129
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    const/4 v1, 0x0

    .line 134
    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    const-string v2, "QuickDic"

    if-eqz v0, :cond_1

    const-string v3, "Interrupting search to shut down."

    .line 138
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    .line 140
    iget-object v0, v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    :try_start_0
    const-string v0, "Closing RAF."

    .line 144
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v3, "Failed to close dictionary"

    .line 147
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 149
    :goto_0
    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    return-void
.end method

.method clearFiltered()V
    .locals 1

    const/4 v0, 0x0

    .line 157
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->rowsToShow:Ljava/util/List;

    return-void
.end method

.method public getCurrentIndex()Lcom/hughes/android/dictionary/engine/Index;
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->index:Lcom/hughes/android/dictionary/engine/Index;

    return-object v0
.end method

.method public initDictionary(Ljava/io/File;Ljava/lang/String;)V
    .locals 5

    const-string v0, "QuickDic"

    .line 185
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictFile:Ljava/io/File;

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 187
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictFile:Ljava/io/File;

    const-string v4, "r"

    invoke-direct {v2, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    .line 188
    new-instance v3, Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {v3, v2}, Lcom/hughes/android/dictionary/engine/Dictionary;-><init>(Ljava/io/RandomAccessFile;)V

    iput-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    .line 190
    iput p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    .line 191
    iget-object v2, v3, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    .line 192
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_0

    .line 193
    iput v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    .line 196
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "selected index: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "passed language: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dictionary size: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dictionary language index 0: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object p2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object p2, p2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v1, :cond_1

    .line 201
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dictionary language index 1: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loading index "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object p2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object p2, p2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    iget v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->indexIndex:I

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hughes/android/dictionary/engine/Index;

    iput-object p2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->index:Lcom/hughes/android/dictionary/engine/Index;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    const-string v2, "Unable to load dictionary."

    .line 208
    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 209
    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_2

    .line 211
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v2

    const-string v3, "Unable to close dictRaf."

    .line 213
    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    .line 215
    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    .line 217
    :cond_2
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->context:Landroid/content/Context;

    sget v2, Lcom/hughes/android/dictionary/R$string;->invalidDictionary:I

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, ""

    aput-object v4, v3, p1

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v1

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "TolinoDictionaryInterface"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method isFiltered()Z
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->rowsToShow:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public searchText(Ljava/lang/String;)V
    .locals 3

    .line 357
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictRaf:Ljava/io/RandomAccessFile;

    const-string v1, "QuickDic"

    if-nez v0, :cond_0

    const-string p1, "searchText changed during shutdown, doing nothing."

    .line 358
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 362
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "searchText: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    if-eqz v0, :cond_1

    const-string v0, "Interrupting currentSearchOperation."

    .line 364
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 367
    :cond_1
    new-instance v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p0, p1, v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;-><init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Index;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->currentSearchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    .line 368
    iget-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->searchExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method setFiltered(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
    .locals 0

    .line 375
    iget-object p1, p1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->multiWordSearchResult:Ljava/util/List;

    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->rowsToShow:Ljava/util/List;

    return-void
.end method

.method public setOnDicationarySearchListener(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->dictionarySearchListener:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

    return-void
.end method
