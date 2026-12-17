.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelectionHandleAdapterCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 3284
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V
    .locals 0

    .line 3284
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 6

    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Object;

    const-string v0, "onCreateActionMode()"

    .line 3288
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3289
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 3290
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 3291
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    new-instance v3, Landroid/graphics/Rect;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v5

    invoke-direct {v3, p1, p1, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p2, v1, v2, v3, v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenu(IILandroid/graphics/Rect;Z)Z

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->onSelectionStarted(Landroid/app/Activity;II)V

    :cond_0
    return v0
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 1

    .line 3309
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 3310
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Object;

    const-string v0, "onPrepareActionMode()"

    .line 3298
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return p1
.end method
