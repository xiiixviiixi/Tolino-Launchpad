.class Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;
.implements Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookmarkListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 192
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onDeleteComment(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getComments()Ljava/util/List;

    move-result-object v0

    .line 199
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 200
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setComments(Ljava/util/List;)V

    .line 201
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 202
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 203
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onDeleteDogear(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 2

    .line 211
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->updateIsDeleted(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    .line 212
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 213
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->getDogears()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setDogears(Ljava/util/List;)V

    .line 214
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 216
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onDogearChanged(Lde/telekom/epub/business/beans/BeanDogear;Ljava/lang/String;)V
    .locals 1

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->changeDogearName(Lde/telekom/epub/business/beans/BeanDogear;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 225
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 226
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->getDogears()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setDogears(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public requestCommentChange(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 2

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;)V

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showNoteMenuForEdit(Lde/telekom/epub/business/beans/BeanComment;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;)V

    return-void
.end method
