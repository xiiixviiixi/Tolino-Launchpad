.class Lde/telekom/epub/search/ControllerSearchResult$2;
.super Landroid/os/AsyncTask;
.source "ControllerSearchResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult;->showPreviousSearchResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 121
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/ControllerSearchResult$2;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 3

    .line 125
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 126
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object p1, p1, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 130
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v1}, Lde/telekom/epub/search/ControllerSearchResult;->access$100(Lde/telekom/epub/search/ControllerSearchResult;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->removeHighlight(IZ)V

    .line 131
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    const/4 v1, -0x1

    invoke-static {p1, v1}, Lde/telekom/epub/search/ControllerSearchResult;->access$102(Lde/telekom/epub/search/ControllerSearchResult;I)I

    .line 132
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget p1, p1, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    if-lez p1, :cond_1

    .line 133
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget v1, p1, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    goto :goto_0

    .line 135
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object v1, p1, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v1}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Lde/telekom/epub/search/ControllerSearchResult;->currentPositionInSearchResult:I

    :goto_0
    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 121
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/search/ControllerSearchResult$2;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 143
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearchResult;->showCurrentSearchResult()Z

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 149
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$2;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearchResult;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 153
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showProgressDialog(ZZ)V

    return-void
.end method
