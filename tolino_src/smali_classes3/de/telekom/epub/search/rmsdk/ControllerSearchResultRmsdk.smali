.class public Lde/telekom/epub/search/rmsdk/ControllerSearchResultRmsdk;
.super Lde/telekom/epub/search/ControllerSearchResult;
.source "ControllerSearchResultRmsdk.java"


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    return-void
.end method


# virtual methods
.method protected getPageForSearchResult(Landroid/util/Pair;)I
    .locals 2

    .line 22
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->getPageNumberFromBookmark(Ljava/lang/String;)D

    move-result-wide v0

    double-to-int p1, v0

    add-int/lit8 p1, p1, 0x1

    return p1
.end method
