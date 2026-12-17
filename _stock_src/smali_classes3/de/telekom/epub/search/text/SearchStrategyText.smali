.class public Lde/telekom/epub/search/text/SearchStrategyText;
.super Lde/telekom/epub/search/SearchStrategyAsyncTask;
.source "SearchStrategyText.java"


# instance fields
.field private searchResultIndexes:Lde/telekom/epub/search/text/SearchResultText;

.field private txtView:Lde/telekom/epub/ui/views/TxtView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lde/telekom/epub/ui/views/TxtView;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/search/SearchStrategyAsyncTask;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;)V

    .line 20
    iput-object p3, p0, Lde/telekom/epub/search/text/SearchStrategyText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    .line 21
    new-instance p1, Lde/telekom/epub/search/text/SearchResultText;

    invoke-direct {p1}, Lde/telekom/epub/search/text/SearchResultText;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/search/text/SearchStrategyText;->searchResultIndexes:Lde/telekom/epub/search/text/SearchResultText;

    return-void
.end method

.method private findText(Ljava/lang/String;Ljava/lang/String;Landroid/util/Pair;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, -0x1

    const/4 v2, -0x1

    :goto_0
    add-int/lit8 v2, v2, 0x1

    .line 60
    invoke-virtual {p2, p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_0

    .line 61
    new-instance v3, Landroid/util/Pair;

    iget-object v4, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getSearchResult()Lde/telekom/epub/search/SearchResult;
    .locals 1

    .line 26
    iget-object v0, p0, Lde/telekom/epub/search/text/SearchStrategyText;->searchResultIndexes:Lde/telekom/epub/search/text/SearchResultText;

    return-object v0
.end method

.method protected searchTextAsync(Ljava/lang/String;Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;)V
    .locals 7

    .line 32
    iget-object v0, p0, Lde/telekom/epub/search/text/SearchStrategyText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v0

    .line 33
    iget-object v1, p0, Lde/telekom/epub/search/text/SearchStrategyText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    .line 35
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 38
    invoke-virtual {p2}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->isCancelled()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int v4, v3, v0

    .line 42
    rem-int/2addr v4, v1

    .line 43
    iget-object v5, p0, Lde/telekom/epub/search/text/SearchStrategyText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v5, v4}, Lde/telekom/epub/ui/views/TxtView;->getPageIndexes(I)Landroid/util/Pair;

    move-result-object v5

    .line 44
    iget-object v6, p0, Lde/telekom/epub/search/text/SearchStrategyText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v6, v4}, Lde/telekom/epub/ui/views/TxtView;->getPageText(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    if-eqz v5, :cond_1

    .line 47
    invoke-direct {p0, p1, v4, v5}, Lde/telekom/epub/search/text/SearchStrategyText;->findText(Ljava/lang/String;Ljava/lang/String;Landroid/util/Pair;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 48
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lde/telekom/epub/search/text/SearchStrategyText;->searchResultIndexes:Lde/telekom/epub/search/text/SearchResultText;

    if-eqz v5, :cond_1

    .line 49
    invoke-virtual {v5, v4}, Lde/telekom/epub/search/text/SearchResultText;->addAll(Ljava/util/Collection;)V

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Integer;

    .line 50
    iget-object v5, p0, Lde/telekom/epub/search/text/SearchStrategyText;->searchResultIndexes:Lde/telekom/epub/search/text/SearchResultText;

    invoke-virtual {v5}, Lde/telekom/epub/search/text/SearchResultText;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-virtual {p2, v4}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->publishProgressInTask([Ljava/lang/Integer;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
