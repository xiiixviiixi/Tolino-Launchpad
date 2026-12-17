.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelled()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> cancelled()"

    .line 325
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 326
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method

.method public checkFailed()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "lcp status -> checkFailed()"

    .line 349
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 350
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->ok(ZLjava/lang/String;)V

    return-void
.end method

.method public expired()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> expired()"

    .line 343
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method

.method public ok(ZLjava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 316
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "lcp status -> ok()    registration needed: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 318
    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->registerDevice(Ljava/lang/String;)V

    .line 320
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/String;)V

    return-void
.end method

.method public ready(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "lcp status -> ready()"

    .line 309
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->registerDevice(Ljava/lang/String;)V

    .line 311
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->ok(ZLjava/lang/String;)V

    return-void
.end method

.method public returned()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> returned()"

    .line 331
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method

.method public revoked()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> revoked()"

    .line 337
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method
