.class Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;
.super Landroid/os/AsyncTask;
.source "AuthorsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;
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
        "Lde/telekom/epub/business/beans/BeanAuthor;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V
    .locals 0

    .line 147
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    return-void
.end method

.method private aggregateAuthorsWithSameName(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 173
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 174
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanAuthor;

    if-nez v0, :cond_0

    goto :goto_1

    .line 178
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 179
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanAuthor;->aggregateAuthorWithSameName(Lde/telekom/epub/business/beans/BeanAuthor;)V

    .line 180
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    :goto_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 147
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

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
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 151
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 152
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getAuthorsAll(Z)Ljava/util/List;

    move-result-object v0

    .line 154
    new-instance v1, Lde/telekom/epub/business/ComparatorAuthor;

    invoke-direct {v1, p1}, Lde/telekom/epub/business/ComparatorAuthor;-><init>(Z)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 156
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->aggregateAuthorsWithSameName(Ljava/util/List;)V

    const/4 p1, 0x0

    .line 157
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getNumberOfDocumentsWithoutAuthor(I)I

    move-result p1

    if-eqz p1, :cond_0

    .line 159
    new-instance v1, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanAuthor;-><init>()V

    const-wide/16 v2, -0x2

    .line 160
    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKey(J)V

    .line 161
    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanAuthor;->setNumberOfDocuments(I)V

    .line 162
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    :try_start_9
    invoke-static {v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterAuthors(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    return-object v0

    :catchall_9
    move-exception p1

    const-string v1, "TOLINO_CRASH"

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method protected onCancelled()V
    .locals 2

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$202(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    .line 191
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 147
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 198
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 200
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 201
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V

    .line 203
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->updateContentList(Ljava/util/List;)V

    .line 206
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$300(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$000(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showLetterBar()V

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$202(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    .line 209
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
