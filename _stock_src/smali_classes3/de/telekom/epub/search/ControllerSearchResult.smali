.class public abstract Lde/telekom/epub/search/ControllerSearchResult;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Lde/telekom/epub/search/SearchResult$Visitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lde/telekom/epub/ui/activities/BasicViewerActivity;",
            ">;"
        }
    .end annotation
.end field

.field private controllerSearch:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lde/telekom/epub/search/ControllerSearch;",
            ">;"
        }
    .end annotation
.end field

.field protected currentPositionInSearchResult:I

.field private remainingSearchResultHighlightIndex:I

.field private searchInProgressCountText:Landroid/widget/TextView;

.field private searchInProgressText:Landroid/widget/TextView;

.field private searchMenuBottom:Landroid/widget/RelativeLayout;

.field private searchNoResultText:Landroid/widget/TextView;

.field protected searchResult:Lde/telekom/epub/search/SearchResult;

.field private searchResultNextButton:Landroid/view/View;

.field private searchResultPageText:Landroid/widget/TextView;

.field private searchResultPreviousButton:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/search/ControllerSearchResult;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    .line 39
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    .line 40
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->controllerSearch:Ljava/lang/ref/WeakReference;

    const p2, 0x7f080705

    .line 42
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchMenuBottom:Landroid/widget/RelativeLayout;

    const p2, 0x7f08070c

    .line 43
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPageText:Landroid/widget/TextView;

    const p2, 0x7f080707

    .line 44
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultNextButton:Landroid/view/View;

    const p2, 0x7f080708

    .line 45
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPreviousButton:Landroid/view/View;

    const p2, 0x7f080709

    .line 46
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchInProgressCountText:Landroid/widget/TextView;

    const p2, 0x7f08070a

    .line 47
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchInProgressText:Landroid/widget/TextView;

    const p2, 0x7f08070b

    .line 48
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchNoResultText:Landroid/widget/TextView;

    .line 50
    new-instance p1, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Lde/telekom/epub/search/ControllerSearchResult$1;)V

    .line 51
    iget-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultNextButton:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    iget-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPreviousButton:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/search/ControllerSearchResult;)I
    .locals 0

    .line 21
    iget p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/search/ControllerSearchResult;I)I
    .locals 0

    .line 21
    iput p1, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPageText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchNoResultText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchMenuBottom:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchInProgressCountText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchInProgressText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultNextButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPreviousButton:Landroid/view/View;

    return-object p0
.end method

.method private removeSearchHighlightAndClearScreen()V
    .locals 4

    .line 189
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/4 v3, 0x1

    .line 194
    invoke-virtual {v0, v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->removeHighlight(IZ)V

    .line 195
    iput v2, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    :cond_1
    return-void
.end method


# virtual methods
.method protected abstract getPageForSearchResult(Landroid/util/Pair;)I
.end method

.method public makeSearchResultMenuInvisible()V
    .locals 4

    .line 283
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 288
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchMenuBottom:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    .line 289
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchMenuBottom:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 290
    new-instance v1, Landroid/content/Intent;

    const-string v2, "de.telekom.epub.action.OVERLAY_DETACHED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    const-string v3, "enableSuspend"

    .line 292
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 293
    sget-object v2, Lde/telekom/epub/search/ControllerSearchResult;->TAG:Ljava/lang/String;

    const-string v3, "enableSuspend makeSearchResultMenuInvisible"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method

.method public final makeSearchResultMenuVisible(ZZ)V
    .locals 2

    .line 260
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 264
    :cond_0
    new-instance v1, Lde/telekom/epub/search/ControllerSearchResult$5;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/search/ControllerSearchResult$5;-><init>(Lde/telekom/epub/search/ControllerSearchResult;ZZ)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 336
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v0, :cond_0

    .line 338
    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onSearchFinished(Lde/telekom/epub/search/SearchResult;)V
    .locals 2

    .line 217
    new-instance v0, Lde/telekom/epub/search/ControllerSearchResult$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearchResult$4;-><init>(Lde/telekom/epub/search/ControllerSearchResult;)V

    .line 247
    invoke-virtual {p1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 248
    iget v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/search/SearchResult;->accept(ILde/telekom/epub/search/SearchResult$Visitor;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 251
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuVisible(ZZ)V

    :goto_0
    return-void
.end method

.method public onSearchPrepare()V
    .locals 2

    .line 200
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchInProgressCountText:Landroid/widget/TextView;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultNextButton:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 202
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResultPreviousButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x1

    .line 204
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuVisible(ZZ)V

    return-void
.end method

.method public resetSearchResults()V
    .locals 2

    .line 177
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchNoResultText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 178
    invoke-direct {p0}, Lde/telekom/epub/search/ControllerSearchResult;->removeSearchHighlightAndClearScreen()V

    const/4 v0, 0x0

    .line 179
    iput v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    .line 182
    invoke-virtual {p0, v0, v0, v0}, Lde/telekom/epub/search/ControllerSearchResult;->setSearchResultPageText(III)V

    return-void
.end method

.method public setSearchResult(Lde/telekom/epub/search/SearchResult;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    return-void
.end method

.method protected final setSearchResultPageText(III)V
    .locals 4

    .line 161
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f0e0622

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 166
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, p1

    const/4 p1, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, p1

    .line 165
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 168
    new-instance p2, Lde/telekom/epub/search/ControllerSearchResult$3;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/search/ControllerSearchResult$3;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final showCurrentSearchResult()Z
    .locals 2

    .line 60
    iget v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 61
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    iget v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    invoke-virtual {v0, v1, p0}, Lde/telekom/epub/search/SearchResult;->accept(ILde/telekom/epub/search/SearchResult$Visitor;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public showNextSearchResult()V
    .locals 2

    .line 69
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    .line 74
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setNavigating(Z)V

    .line 75
    new-instance v0, Lde/telekom/epub/search/ControllerSearchResult$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearchResult$1;-><init>(Lde/telekom/epub/search/ControllerSearchResult;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 110
    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearchResult$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method public showPreviousSearchResult()V
    .locals 2

    .line 115
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    .line 120
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setNavigating(Z)V

    .line 121
    new-instance v0, Lde/telekom/epub/search/ControllerSearchResult$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearchResult$2;-><init>(Lde/telekom/epub/search/ControllerSearchResult;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 156
    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearchResult$2;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method protected final updateHighlight(Landroid/util/Pair;)V
    .locals 4

    .line 314
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v0, :cond_1

    .line 316
    iget v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v3, 0x0

    .line 317
    invoke-virtual {v0, v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->removeHighlight(IZ)V

    .line 318
    iput v2, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    .line 320
    :cond_0
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->addSelection(Landroid/util/Pair;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/search/ControllerSearchResult;->remainingSearchResultHighlightIndex:I

    :cond_1
    return-void
.end method

.method public final updateSearchNavigation(I)V
    .locals 3

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 300
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v1, :cond_1

    .line 302
    new-instance v2, Lde/telekom/epub/search/ControllerSearchResult$6;

    invoke-direct {v2, p0, v0, p1}, Lde/telekom/epub/search/ControllerSearchResult$6;-><init>(Lde/telekom/epub/search/ControllerSearchResult;ZI)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public visit(Landroid/util/Pair;)V
    .locals 2

    .line 349
    invoke-virtual {p0, p1}, Lde/telekom/epub/search/ControllerSearchResult;->updateHighlight(Landroid/util/Pair;)V

    .line 351
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 352
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/search/ControllerSearchResult;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 354
    iget v0, p0, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v1

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/ControllerSearchResult;->getPageForSearchResult(Landroid/util/Pair;)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/search/ControllerSearchResult;->setSearchResultPageText(III)V

    return-void
.end method
