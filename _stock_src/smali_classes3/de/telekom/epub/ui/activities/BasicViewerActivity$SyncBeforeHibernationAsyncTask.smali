.class Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;
.super Landroid/os/AsyncTask;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SyncBeforeHibernationAsyncTask"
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 3546
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 3546
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 3546
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 3550
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 3551
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    new-array p1, v0, [Ljava/lang/Object;

    .line 3552
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const-string v0, "syncAsyncTask isWifiConnected false <----> with thread %s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3553
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;)V

    invoke-virtual {p1, v1, v1, v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    :cond_0
    new-array p1, v0, [Ljava/lang/Object;

    .line 3569
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const-string v0, "syncAsyncTask isWifiConnected true and starts sync <----> with thread %s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3570
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 3546
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 3578
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
