.class Lde/telekom/epub/search/ControllerSearchResult$4;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Lde/telekom/epub/search/SearchResult$Visitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult;->onSearchFinished(Lde/telekom/epub/search/SearchResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Landroid/util/Pair;)V
    .locals 9

    .line 222
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 227
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget v1, v1, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    const/4 v7, 0x1

    add-int/lit8 v4, v1, 0x1

    .line 228
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object v1, v1, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v8

    .line 229
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {v1, p1}, Lde/telekom/epub/search/ControllerSearchResult;->getPageForSearchResult(Landroid/util/Pair;)I

    move-result v6

    .line 230
    new-instance p1, Lde/telekom/epub/search/ControllerSearchResult$4$1;

    move-object v1, p1

    move-object v2, p0

    move-object v3, v0

    move v5, v8

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/search/ControllerSearchResult$4$1;-><init>(Lde/telekom/epub/search/ControllerSearchResult$4;Lde/telekom/epub/ui/activities/BasicViewerActivity;III)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 242
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    const/4 v0, 0x0

    if-lez v8, :cond_1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {p1, v0, v7}, Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuVisible(ZZ)V

    return-void
.end method
