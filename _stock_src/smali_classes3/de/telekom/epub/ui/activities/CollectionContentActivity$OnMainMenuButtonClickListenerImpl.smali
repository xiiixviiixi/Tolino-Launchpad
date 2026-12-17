.class Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnMainMenuButtonClickListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method


# virtual methods
.method public onClickedAnyMenuButton()V
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public onClickedButtonBack()V
    .locals 1

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$200(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method

.method public onClickedButtonReady()V
    .locals 4

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startDeletionDialogs(Ljava/util/List;)V

    goto :goto_0

    .line 67
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 68
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v1, v0, v2, v2}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto :goto_0

    .line 69
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 70
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v1, v0, v3, v2}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto :goto_0

    .line 71
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x5

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    .line 72
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->refreshContentList()V

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->leaveSelectionMode(Z)V

    goto :goto_0

    .line 75
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_4

    .line 76
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->refreshContentList()V

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->leaveSelectionMode(Z)V

    goto :goto_0

    .line 79
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_5

    goto :goto_0

    .line 81
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentActionType:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_6

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    invoke-static {v1, v0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollection(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->refreshContentList()V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->leaveSelectionMode(Z)V

    :cond_6
    :goto_0
    return-void
.end method
