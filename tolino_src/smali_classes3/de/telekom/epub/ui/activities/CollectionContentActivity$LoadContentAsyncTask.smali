.class Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;
.super Landroid/os/AsyncTask;
.source "CollectionContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadContentAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V
    .locals 0

    .line 210
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 210
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 214
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    .line 216
    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    const/4 v2, 0x1

    const/4 v3, -0x1

    invoke-static {v0, v1, v2, p1, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$602(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;)Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    .line 224
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 210
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$700(Lde/telekom/epub/ui/activities/CollectionContentActivity;Ljava/util/List;)V

    .line 231
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    goto :goto_1

    .line 232
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showLetterBar()V

    .line 236
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$602(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;)Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateSelectedItemsOnReload:Z

    if-eqz v0, :cond_2

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateSelectedItemsOnReload:Z

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateSelectionToResumeBulkAction()Z

    .line 241
    :cond_2
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
