.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadAcsmDocumentListener"
.end annotation


# instance fields
.field private acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field private currentWorkflow:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->currentWorkflow:Ljava/lang/String;

    .line 95
    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
    .locals 0

    .line 89
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->currentWorkflow:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 89
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->currentWorkflow:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 229
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$7;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$7;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Object;)V
    .locals 1

    .line 249
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$202(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method public onDownloadAcsmDocumentFailed(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
    .locals 4

    .line 101
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-static {}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "obDownloadAcsmDocumentFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getAcsmErrorType()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p1

    .line 108
    new-instance v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)V

    .line 117
    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    .line 133
    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$3;

    invoke-direct {v3, p0, p1, v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$3;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadAcsmDocumentFinished(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
    .locals 2

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$202(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 156
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadAcsmProgress(Ljava/lang/String;DD)V
    .locals 9

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v8, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p4

    move-wide v5, p2

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;DDLjava/lang/String;)V

    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
