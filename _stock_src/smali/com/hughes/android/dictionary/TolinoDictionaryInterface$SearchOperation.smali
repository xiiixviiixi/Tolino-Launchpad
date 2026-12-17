.class final Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;
.super Ljava/lang/Object;
.source "TolinoDictionaryInterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/TolinoDictionaryInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SearchOperation"
.end annotation


# instance fields
.field done:Z

.field final index:Lcom/hughes/android/dictionary/engine/Index;

.field final interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field multiWordSearchResult:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

.field searchStartMillis:J

.field final searchText:Ljava/lang/String;

.field searchTokens:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Index;)V
    .locals 1

    .line 44
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 41
    iput-boolean v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->done:Z

    .line 45
    invoke-static {p2}, Lcom/hughes/util/StringUtil;->normalizeWhitespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    .line 46
    iput-object p3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->index:Lcom/hughes/android/dictionary/engine/Index;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x1

    .line 53
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchStartMillis:J

    .line 54
    sget-object v1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->WHITESPACE:Ljava/util/regex/Pattern;

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 55
    array-length v2, v1

    if-ne v2, v0, :cond_0

    .line 56
    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    iget-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2, v3}, Lcom/hughes/android/dictionary/engine/Index;->findInsertionPoint(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchTokens:Ljava/util/List;

    .line 59
    iget-object v2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    iget-object v4, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v3, v1, v4}, Lcom/hughes/android/dictionary/engine/Index;->multiWordSearch(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->multiWordSearchResult:Ljava/util/List;

    :goto_0
    const-string v1, "QuickDic"

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "searchText="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", searchDuration="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchStartMillis:J

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", interrupted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 61
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    .line 64
    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    iget-object v1, v1, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->uiHandler:Landroid/os/Handler;

    new-instance v2, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;

    invoke-direct {v2, p0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;-><init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_1
    const-string v1, "QuickDic"

    const-string v2, "interrupted, skipping searchFinished."

    .line 72
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    :goto_1
    monitor-enter p0

    .line 78
    :try_start_1
    iput-boolean v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->done:Z

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 80
    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    goto :goto_3

    :catch_0
    :try_start_2
    const-string v1, "QuickDic"

    const-string v2, "Failure during search (can happen during Activity close."

    .line 75
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 77
    monitor-enter p0

    .line 78
    :try_start_3
    iput-boolean v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->done:Z

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 80
    monitor-exit p0

    :goto_2
    return-void

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0

    .line 77
    :goto_3
    monitor-enter p0

    .line 78
    :try_start_4
    iput-boolean v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->done:Z

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 80
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 81
    throw v1

    :catchall_3
    move-exception v0

    .line 80
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 87
    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->searchText:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "SearchOperation(%s,%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
