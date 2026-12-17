.class Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnMainMenuButtonClickListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    return-void
.end method


# virtual methods
.method public onClickedAnyMenuButton()V
    .locals 1

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public onClickedButtonBack()V
    .locals 3

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->isActivityStackEmpty:Z

    if-eqz v0, :cond_0

    .line 89
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 90
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onClickedButtonReady()V
    .locals 7

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_5

    .line 67
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 70
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 71
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 72
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget v3, v3, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    invoke-static {v4, v3, v5}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthors(Ljava/util/List;ILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object v3

    goto :goto_0

    .line 74
    :cond_2
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v3

    iget-object v6, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget v6, v6, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    invoke-static {v3, v4, v6, v5}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthor(JILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object v3

    .line 76
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 77
    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 78
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 82
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget v3, v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    invoke-virtual {v0, v1, v3, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startBulkAction(Ljava/util/List;IZ)V

    :cond_5
    return-void
.end method
