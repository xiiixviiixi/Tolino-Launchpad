.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->onCallFinished(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

.field final synthetic val$result:Ljava/lang/Boolean;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Boolean;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->val$result:Ljava/lang/Boolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->hideProgressDialog()V

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$602(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->val$result:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$800(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1000(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V

    goto :goto_1

    .line 303
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "lcpl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenLcpWithLites()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 306
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;)V

    invoke-static {v1, v2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->checkStatusBeingOk(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lio/reactivex/rxjava3/disposables/Disposable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 354
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 355
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    goto :goto_1

    .line 360
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V

    goto :goto_1

    .line 363
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method
