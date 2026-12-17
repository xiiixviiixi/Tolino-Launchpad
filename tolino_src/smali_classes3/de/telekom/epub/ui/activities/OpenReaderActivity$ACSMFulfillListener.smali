.class Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "OpenReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ACSMFulfillListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResultType:",
        "Ljava/lang/Object;",
        ">",
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "TResultType;>;",
        "Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;"
    }
.end annotation


# instance fields
.field private final acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field private currentWorkflow:Ljava/lang/String;

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    const/4 p1, 0x0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->currentWorkflow:Ljava/lang/String;

    .line 111
    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 112
    iput-object p3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
    .locals 0

    .line 96
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 96
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;
    .locals 0

    .line 96
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->currentWorkflow:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 96
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->currentWorkflow:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public synthetic lambda$onCallFailed$0$OpenReaderActivity$ACSMFulfillListener(Ljava/lang/Throwable;)V
    .locals 2

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->acsmProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->dismiss()V

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->hideProgressDialog()V

    .line 130
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$002(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 123
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResultType;)V"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadAcsmDocumentFailed(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
    .locals 3

    .line 166
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDocFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDownloadAcsmDocumentFinished(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
    .locals 3

    .line 172
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDocFinished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDownloadAcsmProgress(Ljava/lang/String;DD)V
    .locals 9

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v8, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p4

    move-wide v5, p2

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;DDLjava/lang/String;)V

    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
