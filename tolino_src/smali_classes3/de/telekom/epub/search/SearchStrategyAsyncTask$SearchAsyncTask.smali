.class public Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;
.super Landroid/os/AsyncTask;
.source "SearchStrategyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/search/SearchStrategyAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "SearchAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field subSequentResult:Z

.field final synthetic this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;


# direct methods
.method protected constructor <init>(Lde/telekom/epub/search/SearchStrategyAsyncTask;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 62
    iput-boolean p1, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->subSequentResult:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 60
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 67
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {v0, p1, p0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->searchTextAsync(Ljava/lang/String;Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 60
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 1

    .line 75
    iget-object p1, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-static {p1}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-virtual {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->getSearchResult()Lde/telekom/epub/search/SearchResult;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/search/ControllerSearchResult;->onSearchFinished(Lde/telekom/epub/search/SearchResult;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-static {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->onSearchPrepare()V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 2

    .line 87
    iget-boolean v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->subSequentResult:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->subSequentResult:Z

    .line 91
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-static {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->getSearchResult()Lde/telekom/epub/search/SearchResult;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearchResult;->setSearchResult(Lde/telekom/epub/search/SearchResult;)V

    .line 92
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-static {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->showCurrentSearchResult()Z

    :cond_0
    const/4 v0, 0x0

    .line 94
    aget-object p1, p1, v0

    .line 95
    iget-object v0, p0, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->this$0:Lde/telekom/epub/search/SearchStrategyAsyncTask;

    invoke-static {v0}, Lde/telekom/epub/search/SearchStrategyAsyncTask;->access$000(Lde/telekom/epub/search/SearchStrategyAsyncTask;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/search/ControllerSearchResult;->updateSearchNavigation(I)V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 60
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method

.method public varargs publishProgressInTask([Ljava/lang/Integer;)V
    .locals 0

    .line 99
    invoke-virtual {p0, p1}, Lde/telekom/epub/search/SearchStrategyAsyncTask$SearchAsyncTask;->publishProgress([Ljava/lang/Object;)V

    return-void
.end method
