.class public Lde/telekom/epub/search/readium/SearchStrategyReadium;
.super Ljava/lang/Object;
.source "SearchStrategyReadium.java"

# interfaces
.implements Lde/telekom/epub/search/SearchStrategy;
.implements Lde/telekom/epub/search/readium/SearchListener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private controllerSearchResult:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lde/telekom/epub/search/ControllerSearchResult;",
            ">;"
        }
    .end annotation
.end field

.field private currentPageCfi:Ljava/lang/String;

.field private currentPageIdref:Ljava/lang/String;

.field private pkg:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/readium/sdk/android/Package;",
            ">;"
        }
    .end annotation
.end field

.field private readiumJSApi:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;",
            ">;"
        }
    .end annotation
.end field

.field private resultsBeforeCurrentPageCfi:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

.field private searchTerm:Ljava/lang/String;

.field private showFirstSearchResult:Z

.field private uuid:Ljava/util/UUID;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lde/telekom/epub/search/readium/SearchStrategyReadium;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-direct {v0}, Lde/telekom/epub/search/readium/SearchResultReadium;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    .line 74
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->controllerSearchResult:Ljava/lang/ref/WeakReference;

    .line 75
    iput-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchTerm:Ljava/lang/String;

    .line 76
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->readiumJSApi:Ljava/lang/ref/WeakReference;

    .line 77
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->pkg:Ljava/lang/ref/WeakReference;

    const/4 p1, 0x0

    .line 78
    iput-boolean p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    .line 79
    iput-object p5, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->currentPageCfi:Ljava/lang/String;

    .line 80
    iput-object p6, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->currentPageIdref:Ljava/lang/String;

    const/4 p1, 0x0

    .line 81
    iput-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->resultsBeforeCurrentPageCfi:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 115
    invoke-virtual {p0}, Lde/telekom/epub/search/readium/SearchStrategyReadium;->stop()V

    return-void
.end method

.method public getSearchResult()Lde/telekom/epub/search/SearchResult;
    .locals 1

    .line 120
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    return-object v0
.end method

.method public onSearchFinished(Ljava/util/UUID;Lorg/json/JSONArray;)V
    .locals 3

    .line 207
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    invoke-virtual {v0, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    sget-object v0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "1337 Search UUIDs do not match, discarding "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " results: Java UUID "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " and JavaScript UUID "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 214
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->resultsBeforeCurrentPageCfi:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 215
    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p2, p1}, Lde/telekom/epub/search/readium/SearchResultReadium;->addAll(Ljava/util/Collection;)V

    .line 219
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->controllerSearchResult:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/search/ControllerSearchResult;

    if-eqz p1, :cond_3

    .line 221
    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;->setSearchResult(Lde/telekom/epub/search/SearchResult;)V

    .line 222
    iget-boolean p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    if-eqz p2, :cond_2

    .line 225
    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearchResult;->showCurrentSearchResult()Z

    .line 227
    :cond_2
    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p2}, Lde/telekom/epub/search/readium/SearchResultReadium;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;->updateSearchNavigation(I)V

    .line 228
    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;->onSearchFinished(Lde/telekom/epub/search/SearchResult;)V

    :cond_3
    return-void
.end method

.method public onSearchProgress(Ljava/util/UUID;Lorg/json/JSONArray;)V
    .locals 11

    .line 125
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    invoke-virtual {v0, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    sget-object v0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[search] UUIDs do not match, discarding "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " results: Java UUID "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " and JavaScript UUID "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 130
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->pkg:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/Package;

    if-nez p1, :cond_1

    .line 132
    sget-object p1, Lde/telekom/epub/search/readium/SearchStrategyReadium;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[search] container reference invalidated, discarding "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " results."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 135
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->controllerSearchResult:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/search/ControllerSearchResult;

    if-nez v0, :cond_2

    .line 137
    sget-object p1, Lde/telekom/epub/search/readium/SearchStrategyReadium;->TAG:Ljava/lang/String;

    const-string p2, "[search] object ControllerSearchResult has already been disposed."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 145
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    :goto_0
    const/4 v6, 0x1

    .line 147
    :try_start_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v4, v7, :cond_5

    .line 148
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "start"

    .line 149
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "stop"

    .line 150
    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 152
    invoke-static {p1, v8, v7}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v7

    .line 153
    invoke-virtual {v7}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v8

    .line 154
    invoke-virtual {v7}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->getIdref()Ljava/lang/String;

    move-result-object v7

    const-string v9, ""

    .line 157
    iget-boolean v10, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    if-eqz v10, :cond_4

    .line 159
    iget-object v10, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->currentPageIdref:Ljava/lang/String;

    invoke-static {p1, v7, v10}, Lde/telekom/epub/dom/LocationFactory;->compareIdref(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-ne v7, v6, :cond_3

    goto :goto_1

    :cond_3
    if-nez v7, :cond_4

    .line 164
    iget-object v7, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->currentPageCfi:Ljava/lang/String;

    invoke-static {v8, v7}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-ne v7, v6, :cond_4

    :goto_1
    move v5, v4

    .line 172
    :cond_4
    new-instance v7, Landroid/util/Pair;

    invoke-direct {v7, v8, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 175
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 180
    :cond_5
    iget-boolean p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    if-eqz p1, :cond_8

    if-le v5, v3, :cond_7

    add-int/2addr v5, v6

    .line 182
    invoke-virtual {v1, v2, v5}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    .line 183
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {v1, v5, p2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p2

    .line 184
    iget-object v1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->resultsBeforeCurrentPageCfi:Ljava/util/ArrayList;

    if-nez v1, :cond_6

    .line 185
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->resultsBeforeCurrentPageCfi:Ljava/util/ArrayList;

    goto :goto_2

    .line 187
    :cond_6
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 189
    :goto_2
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p1, p2}, Lde/telekom/epub/search/readium/SearchResultReadium;->addAll(Ljava/util/Collection;)V

    goto :goto_3

    .line 191
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p1, v1}, Lde/telekom/epub/search/readium/SearchResultReadium;->addAll(Ljava/util/Collection;)V

    goto :goto_3

    .line 194
    :cond_8
    iget-object p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchResult:Lde/telekom/epub/search/readium/SearchResultReadium;

    invoke-virtual {p1, v1}, Lde/telekom/epub/search/readium/SearchResultReadium;->addAll(Ljava/util/Collection;)V

    .line 198
    :goto_3
    invoke-virtual {p0}, Lde/telekom/epub/search/readium/SearchStrategyReadium;->getSearchResult()Lde/telekom/epub/search/SearchResult;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/search/ControllerSearchResult;->setSearchResult(Lde/telekom/epub/search/SearchResult;)V

    .line 199
    invoke-virtual {p0}, Lde/telekom/epub/search/readium/SearchStrategyReadium;->getSearchResult()Lde/telekom/epub/search/SearchResult;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/search/ControllerSearchResult;->updateSearchNavigation(I)V

    .line 200
    iget-boolean p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    if-eqz p1, :cond_9

    .line 201
    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->showCurrentSearchResult()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    :cond_9
    return-void
.end method

.method public start()V
    .locals 3

    .line 86
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->readiumJSApi:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    if-nez v0, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    .line 92
    iget-object v2, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->searchTerm:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->performSearch(Ljava/lang/String;Ljava/util/UUID;)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->controllerSearchResult:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/search/ControllerSearchResult;

    if-eqz v0, :cond_1

    .line 96
    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->onSearchPrepare()V

    :cond_1
    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->showFirstSearchResult:Z

    return-void
.end method

.method public stop()V
    .locals 1

    .line 108
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/search/readium/SearchStrategyReadium;->uuid:Ljava/util/UUID;

    return-void
.end method
