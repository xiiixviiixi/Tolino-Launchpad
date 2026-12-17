.class public Lde/telekom/epub/search/readium/ControllerSearchResultReadium;
.super Lde/telekom/epub/search/ControllerSearchResult;
.source "ControllerSearchResultReadium.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;Landroid/util/Pair;)V
    .locals 0

    .line 14
    invoke-virtual {p0, p1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->updateHighlight(Landroid/util/Pair;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;)I
    .locals 0

    .line 14
    iget p0, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->currentPositionInSearchResult:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;)Lde/telekom/epub/search/SearchResult;
    .locals 0

    .line 14
    iget-object p0, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->searchResult:Lde/telekom/epub/search/SearchResult;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;III)V
    .locals 0

    .line 14
    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->setSearchResultPageText(III)V

    return-void
.end method


# virtual methods
.method protected getPageForSearchResult(Landroid/util/Pair;)I
    .locals 0

    .line 25
    iget-object p1, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public visit(Landroid/util/Pair;)V
    .locals 2

    .line 35
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 36
    new-instance v1, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;-><init>(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;Landroid/util/Pair;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 47
    iget v0, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->currentPositionInSearchResult:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v1

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->getPageForSearchResult(Landroid/util/Pair;)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->setSearchResultPageText(III)V

    return-void
.end method
