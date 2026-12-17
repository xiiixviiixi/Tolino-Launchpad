.class Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;
.super Landroid/os/AsyncTask;
.source "ContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadContentAsynchTask"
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
.field private final showFinishedReadings:Z

.field private showViewModeButton:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 1

    .line 265
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x1

    .line 262
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->showViewModeButton:Z

    .line 266
    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ContentActivity;->currentShowFinishedReadings:Z

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->showFinishedReadings:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 259
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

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
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 272
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 273
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->showFinishedReadings:Z

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {p1, v1, v0, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 274
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->isSelectionMode:Z

    if-nez v0, :cond_0

    .line 275
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasFinishedReadingItems()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->showViewModeButton:Z

    :cond_0
    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$502(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    .line 284
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 259
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->onPostExecute(Ljava/util/List;)V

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

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->showViewModeButton:Z

    invoke-static {v0, p1, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$600(Lde/telekom/epub/ui/activities/ContentActivity;Ljava/util/List;Z)V

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$000(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    goto :goto_1

    .line 292
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$000(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showLetterBar()V

    .line 296
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$502(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;->updateSelectedItemsOnReload:Z

    if-eqz v0, :cond_2

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/ContentActivity;->updateSelectedItemsOnReload:Z

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateSelectionToResumeBulkAction()Z

    .line 301
    :cond_2
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
