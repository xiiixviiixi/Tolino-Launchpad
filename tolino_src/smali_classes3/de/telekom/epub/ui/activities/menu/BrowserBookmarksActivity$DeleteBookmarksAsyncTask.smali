.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;
.super Landroid/os/AsyncTask;
.source "BrowserBookmarksActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeleteBookmarksAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 36
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->getBookmarksToDelete()Ljava/util/List;

    move-result-object p1

    .line 42
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->deleteBookmarksBrowser(Ljava/util/List;)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;)V"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$202(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Z)Z

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->hideProgressDialog()V

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->deselectAllItems()V

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->updateContentList(Ljava/util/List;)V

    .line 56
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 60
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    .line 61
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 67
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->showProgressDialog(ZZ)V

    return-void
.end method
