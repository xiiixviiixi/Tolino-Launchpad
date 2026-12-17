.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;
.super Landroid/os/AsyncTask;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitBookmarksAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 394
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 394
    check-cast p1, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->doInBackground([Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;)Ljava/lang/Void;
    .locals 1

    .line 398
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 399
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getBookmarksBrowser()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/util/List;)Ljava/util/List;

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 394
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 407
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 408
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1800()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 410
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    return-void
.end method
