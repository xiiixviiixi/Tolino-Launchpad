.class Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ViewerGestureAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TxtViewerListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V

    return-void
.end method


# virtual methods
.method public dragBy(FF)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getHeight()F
    .locals 1

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public handleClick(Landroid/graphics/PointF;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public invalidate()V
    .locals 0

    return-void
.end method

.method public isMenuShownOfInSearchMode()Z
    .locals 1

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public nextPage()V
    .locals 2

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_0

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showRecommendations()V

    goto :goto_0

    .line 130
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->showNextPage()Z

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->makeMenuInvisible()V

    :goto_0
    return-void
.end method

.method public nextPartOfPage()V
    .locals 0

    return-void
.end method

.method public nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public previousPage()V
    .locals 1

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->showPreviousPage()Z

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->makeMenuInvisible()V

    return-void
.end method

.method public previousPartOfPage()V
    .locals 0

    return-void
.end method

.method public previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public toggleMenusVisibility()V
    .locals 2

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    return-void

    .line 189
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isNavigationMenuVisible:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideNavigationMenu()V

    goto :goto_0

    .line 192
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->toggleMenusVisibility()V

    :goto_0
    return-void
.end method

.method public touchSpecialPageArea(Landroid/graphics/PointF;)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method
