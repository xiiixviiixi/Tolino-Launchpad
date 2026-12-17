.class Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;
.super Landroid/os/AsyncTask;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkConnectionCheckTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private final checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

.field private exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

.field private final isOnlyBoshConnectionNeeded:Z

.field private final showProgress:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V
    .locals 0

    .line 220
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 221
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->isOnlyBoshConnectionNeeded:Z

    .line 222
    iput-object p3, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    .line 223
    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->showProgress:Z

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 1

    .line 229
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 233
    :try_start_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->isOnlyBoshConnectionNeeded:Z

    invoke-static {v0, p1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 235
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    const/4 p1, 0x0

    .line 238
    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 211
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 244
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 245
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->showProgress:Z

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 248
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    if-eqz v0, :cond_2

    .line 249
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 250
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->hasNetworkConnection()V

    goto :goto_0

    .line 252
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 211
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 260
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 261
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->showProgress:Z

    if-eqz v0, :cond_0

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    :cond_0
    return-void
.end method
