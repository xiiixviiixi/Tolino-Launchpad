.class public Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;
.super Lde/telekom/epub/search/SearchStrategyAsyncTask;
.source "SearchStrategyRmsdk.java"


# instance fields
.field private document:Lde/telekom/epub/dom/interfaces/Document;

.field private searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;


# direct methods
.method public constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/search/SearchStrategyAsyncTask;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;)V

    .line 21
    iput-object p3, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 22
    new-instance p1, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    invoke-direct {p1}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    return-void
.end method


# virtual methods
.method public getSearchResult()Lde/telekom/epub/search/SearchResult;
    .locals 1

    .line 27
    iget-object v0, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    return-object v0
.end method

.method protected searchTextAsync(Ljava/lang/String;Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;)V
    .locals 13

    .line 33
    iget-object v0, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getDocumentCurrentPage()D

    move-result-wide v0

    double-to-int v0, v0

    .line 34
    iget-object v1, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    .line 35
    iget-object v2, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    double-to-int v2, v2

    .line 36
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v2, :cond_a

    .line 39
    invoke-virtual {p2}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->isCancelled()Z

    move-result v7

    if-nez v7, :cond_a

    iget-object v7, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v7}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v7

    if-nez v7, :cond_0

    goto/16 :goto_4

    :cond_0
    add-int v7, v5, v0

    .line 43
    rem-int/2addr v7, v2

    add-int/lit8 v8, v2, -0x1

    if-ne v7, v8, :cond_1

    .line 47
    iget-object v9, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    int-to-double v10, v7

    invoke-interface {v9, v10, v11}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v9

    .line 48
    iget-object v10, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v10}, Lde/telekom/epub/dom/interfaces/Document;->getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v10

    goto :goto_1

    :cond_1
    if-ne v7, v0, :cond_2

    .line 51
    iget-object v9, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    add-int/lit8 v10, v7, 0x1

    int-to-double v10, v10

    invoke-interface {v9, v10, v11}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v10

    move-object v9, v1

    goto :goto_1

    .line 53
    :cond_2
    iget-object v9, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    int-to-double v10, v7

    invoke-interface {v9, v10, v11}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v9

    .line 54
    iget-object v10, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    add-int/lit8 v11, v7, 0x1

    int-to-double v11, v11

    invoke-interface {v10, v11, v12}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v10

    :goto_1
    if-eqz v9, :cond_9

    if-eqz v10, :cond_9

    .line 58
    iget-object v11, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v11, p1, v9, v10}, Lde/telekom/epub/dom/interfaces/Document;->findTextBetween(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;

    move-result-object v9

    if-ne v7, v0, :cond_5

    .line 60
    iget-object v6, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    int-to-double v11, v0

    invoke-interface {v6, v11, v12}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 61
    iget-object v3, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v3, p1, v6, v10}, Lde/telekom/epub/dom/interfaces/Document;->findTextBetween(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;

    move-result-object v3

    :cond_3
    if-eqz v9, :cond_4

    .line 62
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 65
    :cond_5
    :goto_2
    iget-object v7, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    if-eqz v7, :cond_9

    if-eqz v9, :cond_6

    .line 66
    invoke-virtual {v7, v9}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;->addAll(Ljava/util/Collection;)V

    :cond_6
    if-ne v5, v8, :cond_8

    if-eqz v3, :cond_8

    .line 67
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_8

    .line 68
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    .line 69
    :goto_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v6

    if-ge v8, v9, :cond_7

    .line 70
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 72
    :cond_7
    iget-object v8, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    invoke-virtual {v8, v7}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;->addAll(Ljava/util/Collection;)V

    :cond_8
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Integer;

    .line 74
    iget-object v8, p0, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;->searchResultLocations:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    invoke-virtual {v8}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-virtual {p2, v7}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->publishProgressInTask([Ljava/lang/Integer;)V

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_a
    :goto_4
    return-void
.end method
