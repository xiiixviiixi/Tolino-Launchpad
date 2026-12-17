.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnMainMenuButtonClickListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method


# virtual methods
.method public onClickedAnyMenuButton()V
    .locals 1

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public onClickedButtonBack()V
    .locals 3

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isActivityStackEmpty:Z

    if-eqz v0, :cond_0

    .line 96
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 97
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onClickedButtonReady()V
    .locals 6

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 70
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteCollections(Ljava/util/List;)V

    .line 71
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->leaveSelectionMode(Z)V

    .line 72
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)V

    goto :goto_2

    .line 73
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_6

    .line 74
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanCollections;

    .line 76
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    .line 78
    iget-object v5, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v5, v5, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    if-ne v5, v2, :cond_3

    .line 79
    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getCollectionDownloadAbleContent(J)Ljava/util/List;

    move-result-object v3

    goto :goto_0

    .line 81
    :cond_3
    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getCollectionUploadAbleContent(J)Ljava/util/List;

    move-result-object v3

    .line 83
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 84
    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 85
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 89
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v3, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    invoke-virtual {v0, v1, v3, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startBulkAction(Ljava/util/List;IZ)V

    :cond_6
    :goto_2
    return-void
.end method
