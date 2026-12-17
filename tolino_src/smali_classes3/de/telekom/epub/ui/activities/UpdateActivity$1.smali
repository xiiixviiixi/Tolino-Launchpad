.class Lde/telekom/epub/ui/activities/UpdateActivity$1;
.super Landroid/os/AsyncTask;
.source "UpdateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;->executeUpdate()V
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method private deleteOutdatedCrashlogs()V
    .locals 1

    .line 229
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 207
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/UpdateActivity$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 211
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 212
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity$1;->deleteOutdatedCrashlogs()V

    .line 213
    new-instance p1, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;)V

    .line 215
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->execute()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 217
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 207
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/UpdateActivity$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 11

    .line 235
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result p1

    if-nez p1, :cond_0

    .line 237
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->unlock()V

    .line 238
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 239
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const v0, 0x7f0e01b6

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 240
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const v0, 0x7f0e05d1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 242
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity$1;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 255
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 258
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->downloadSystemUpdate(Lde/telekom/epub/ui/activities/BaseActivity;Z)Lde/telekom/epub/business/CommandCallBean;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$002(Lde/telekom/epub/ui/activities/UpdateActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    :cond_1
    :goto_0
    return-void
.end method
