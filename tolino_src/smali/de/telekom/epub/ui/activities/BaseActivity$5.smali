.class Lde/telekom/epub/ui/activities/BaseActivity$5;
.super Landroid/os/AsyncTask;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->startCleanupProcessForLoggedOutDevice()V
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
.field private hasUserConfirmed:Z

.field private isProcessFinished:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 1374
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 1376
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->isProcessFinished:Z

    .line 1377
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->hasUserConfirmed:Z

    return-void
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/BaseActivity$5;Z)Z
    .locals 0

    .line 1374
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->hasUserConfirmed:Z

    return p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/BaseActivity$5;)Z
    .locals 0

    .line 1374
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->isProcessFinished:Z

    return p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/BaseActivity$5;)V
    .locals 0

    .line 1374
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity$5;->updateOrLeaveScreen()V

    return-void
.end method

.method private showDialog()V
    .locals 10

    .line 1388
    new-instance v6, Lde/telekom/epub/ui/activities/BaseActivity$5$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/BaseActivity$5$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$5;)V

    .line 1400
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const v1, 0x7f0e01ac

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1401
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const v2, 0x7f0e01ab

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1402
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const v3, 0x7f0e01aa

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1403
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private updateOrLeaveScreen()V
    .locals 2

    .line 1380
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    instance-of v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;

    if-eqz v1, :cond_0

    .line 1381
    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    goto :goto_0

    .line 1383
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startHomeScreen()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1374
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$5;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 1414
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 1416
    :try_start_0
    new-instance p1, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    .line 1417
    invoke-virtual {p1}, Lde/telekom/epub/business/commands/login/CommandLogout;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1419
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1374
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$5;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 1426
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 1427
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->isProcessFinished:Z

    .line 1428
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 1429
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5;->hasUserConfirmed:Z

    if-eqz p1, :cond_0

    .line 1430
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity$5;->updateOrLeaveScreen()V

    :cond_0
    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1408
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 1409
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity$5;->showDialog()V

    return-void
.end method
