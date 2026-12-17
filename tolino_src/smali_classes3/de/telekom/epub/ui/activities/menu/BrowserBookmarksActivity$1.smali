.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;
.super Landroid/os/AsyncTask;
.source "BrowserBookmarksActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->onResume()V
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 204
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 208
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 209
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getBookmarksBrowser()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$102(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/util/List;)Ljava/util/List;

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 204
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 216
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->updateContentList(Ljava/util/List;)V

    .line 217
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object v0

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1500()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 218
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 219
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 220
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 222
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 223
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 225
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    return-void
.end method
