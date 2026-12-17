.class Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;
.super Landroid/os/AsyncTask;
.source "AuthorContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V
    .locals 0

    .line 174
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 174
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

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

    .line 179
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 181
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 182
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$300(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$300(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 183
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$300(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthors(Ljava/util/List;ILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 185
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    invoke-static {v1, v2, v0, p1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthor(JILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 188
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-static {p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$402(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    .line 197
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 174
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->onPostExecute(Ljava/util/List;)V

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

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$500(Lde/telekom/epub/ui/activities/AuthorContentActivity;Ljava/util/List;)V

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    goto :goto_1

    .line 205
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showLetterBar()V

    .line 209
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$402(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateSelectedItemsOnReload:Z

    if-eqz v0, :cond_2

    .line 211
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateSelectedItemsOnReload:Z

    .line 212
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateSelectionToResumeBulkAction()Z

    .line 214
    :cond_2
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
