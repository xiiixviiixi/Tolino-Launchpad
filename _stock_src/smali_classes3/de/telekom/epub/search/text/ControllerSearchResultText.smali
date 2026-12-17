.class public Lde/telekom/epub/search/text/ControllerSearchResultText;
.super Lde/telekom/epub/search/ControllerSearchResult;
.source "ControllerSearchResultText.java"


# instance fields
.field private txtView:Lde/telekom/epub/ui/views/TxtView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/search/ControllerSearchResult;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    const p2, 0x7f080678

    .line 21
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TxtView;

    iput-object p1, p0, Lde/telekom/epub/search/text/ControllerSearchResultText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    return-void
.end method


# virtual methods
.method protected getPageForSearchResult(Landroid/util/Pair;)I
    .locals 1

    .line 27
    iget-object v0, p0, Lde/telekom/epub/search/text/ControllerSearchResultText;->txtView:Lde/telekom/epub/ui/views/TxtView;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView;->getPageNumberForIndex(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1
.end method
