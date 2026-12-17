.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;
.super Landroid/os/AsyncTask;
.source "CollectionsOverviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadCollectionsAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanCollections;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 220
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 220
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 224
    const-string p1, "TOLINO_MODE:coll task"

    invoke-static {p1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 227
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget p1, p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 234
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DataFacade;->getCollections(ZZLde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterCollections(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1200(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1102(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;)Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    .line 263
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 220
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$700(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    .line 241
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$800(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->enabledButtons(Z)V

    .line 245
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->updateCollectionsView(Ljava/util/List;)V

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v2, v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->enableSelectMode(I)V

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$302(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Z)Z

    .line 252
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$900(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Ljava/util/List;)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v2, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1000(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)V

    .line 254
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode:Z

    if-eqz v2, :cond_3

    :cond_2
    const/16 v1, 0x8

    :cond_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1102(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;)Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    .line 256
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
