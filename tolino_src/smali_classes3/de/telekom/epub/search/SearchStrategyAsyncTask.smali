.class public abstract Lde/telekom/epub/search/SearchStrategyAsyncTask;
.super Ljava/lang/Object;
.source "SearchStrategyAsyncTask.java"

# interfaces
.implements Lde/telekom/epub/search/SearchStrategy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;
    }
.end annotation


# instance fields
.field private controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

.field private searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

.field private searchTerm:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    .line 15
    iput-object p2, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchTerm:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;
    .locals 0

    .line 7
    iget-object p0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    return-object p0
.end method


# virtual methods
.method public final close()V
    .locals 2

    .line 39
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 40
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->cancel(Z)Z

    .line 43
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->getSearchResult()Lde/telekom/epub/search/SearchResult;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lde/telekom/epub/search/SearchResult;->close()V

    return-void
.end method

.method public abstract getSearchResult()Lde/telekom/epub/search/SearchResult;
.end method

.method protected abstract searchTextAsync(Ljava/lang/String;Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;)V
.end method

.method public final start()V
    .locals 5

    .line 21
    new-instance v0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;-><init>(Lde/telekom/epub/search/SearchStrategyAsyncTask;)V

    .line 22
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xb

    if-ge v1, v4, :cond_0

    new-array v1, v3, [Ljava/lang/String;

    .line 23
    iget-object v3, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchTerm:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    iput-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    goto :goto_0

    .line 25
    :cond_0
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v3, v3, [Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchTerm:Ljava/lang/String;

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    iput-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    :goto_0
    return-void
.end method

.method public final stop()V
    .locals 2

    .line 31
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 32
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchAsyncTask:Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->cancel(Z)Z

    :cond_0
    return-void
.end method
