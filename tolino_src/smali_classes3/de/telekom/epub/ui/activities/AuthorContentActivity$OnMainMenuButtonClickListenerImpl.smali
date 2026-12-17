.class Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;
.super Ljava/lang/Object;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnMainMenuButtonClickListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    return-void
.end method


# virtual methods
.method public onClickedAnyMenuButton()V
    .locals 1

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public onClickedButtonBack()V
    .locals 1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->finish()V

    return-void
.end method

.method public onClickedButtonReady()V
    .locals 4

    .line 47
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 48
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 49
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startDeletionDialogs(Ljava/util/List;)V

    goto :goto_0

    .line 50
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 51
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v1, v0, v2, v2}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto :goto_0

    .line 52
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 53
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v1, v0, v3, v2}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto :goto_0

    .line 54
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v2, 0x5

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    .line 55
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->refreshContentList()V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->leaveSelectionMode(Z)V

    goto :goto_0

    .line 58
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_4

    .line 59
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->refreshContentList()V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->leaveSelectionMode(Z)V

    goto :goto_0

    .line 62
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v0, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->switchActivityToSelectCollection()V

    goto :goto_0

    .line 64
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget v0, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentActionType:I

    :goto_0
    return-void
.end method
