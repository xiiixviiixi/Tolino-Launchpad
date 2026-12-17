.class Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->requestCommentChange(Lde/telekom/epub/business/beans/BeanComment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancle()V
    .locals 2

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->resetHighlightChangeListener()V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method

.method public onChanged()V
    .locals 2

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->resetHighlightChangeListener()V

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onChanged("

    .line 248
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 249
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz v0, :cond_1

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getAllHighlights()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setComments(Ljava/util/List;)V

    .line 252
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method
