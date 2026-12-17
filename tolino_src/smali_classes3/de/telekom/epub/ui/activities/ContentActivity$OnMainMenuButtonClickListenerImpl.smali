.class Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnMainMenuButtonClickListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method


# virtual methods
.method public onClickedAnyMenuButton()V
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$000(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public onClickedButtonBack()V
    .locals 3

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->isActivityStackEmpty:Z

    if-eqz v0, :cond_0

    .line 104
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 105
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onClickedButtonReady()V
    .locals 7

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->startDeletionDialogs(Ljava/util/List;)V

    goto/16 :goto_2

    .line 67
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 68
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v1, v0, v2, v2}, Lde/telekom/epub/ui/activities/ContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto/16 :goto_2

    .line 69
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 70
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v1, v0, v3, v2}, Lde/telekom/epub/ui/activities/ContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto/16 :goto_2

    .line 71
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-ne v1, v3, :cond_3

    .line 72
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 73
    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v1, v3, v2, v0}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;ZLjava/util/List;)V

    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_2

    .line 74
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_4

    .line 75
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 76
    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v1, v2, v4, v0}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;ZLjava/util/List;)V

    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_2

    .line 77
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_5

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->switchActivityToSelectCollection()V

    goto :goto_2

    .line 79
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_6

    goto :goto_0

    .line 96
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->currentActionType:I

    goto :goto_2

    .line 81
    :cond_7
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$100(Lde/telekom/epub/ui/activities/ContentActivity;)J

    move-result-wide v1

    const-wide/16 v5, -0x1

    cmp-long v3, v1, v5

    if-eqz v3, :cond_9

    .line 83
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 84
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ContentActivity;->access$200(Lde/telekom/epub/ui/activities/ContentActivity;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 85
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z

    goto :goto_1

    .line 87
    :cond_8
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ContentActivity;->access$100(Lde/telekom/epub/ui/activities/ContentActivity;)J

    move-result-wide v2

    invoke-static {v2, v3, v0, v4}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollection(JLjava/util/List;Z)V

    .line 89
    :goto_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_REMOVE_COUNT"

    .line 90
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 91
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$100(Lde/telekom/epub/ui/activities/ContentActivity;)J

    move-result-wide v1

    const-string v3, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 93
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->setResult(ILandroid/content/Intent;)V

    .line 95
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->finish()V

    :goto_2
    return-void
.end method
