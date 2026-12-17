.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;
.super Landroid/os/AsyncTask;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask"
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
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 443
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 443
    check-cast p1, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->doInBackground([Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;)Ljava/lang/Void;
    .locals 1

    .line 447
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 448
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 449
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2002(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 450
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 451
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->logout()Z

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 443
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 463
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1800()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 469
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 470
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->showProgressDialog(ZZ)V

    return-void
.end method
