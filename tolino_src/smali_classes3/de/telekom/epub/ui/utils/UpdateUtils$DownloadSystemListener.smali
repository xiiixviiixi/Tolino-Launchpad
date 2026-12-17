.class Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "UpdateUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/UpdateUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DownloadSystemListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    .line 64
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 0

    .line 58
    iget-object p0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object p0
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 2

    .line 70
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onCallCanceled, broken by user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x1

    .line 74
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsUpdateResume(Z)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$1;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 91
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onCallFailed, broken by exception"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 95
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 96
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsUpdateResume(Z)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 98
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsUpdateResume(Z)V

    .line 100
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 3

    .line 118
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallFinished "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 124
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 58
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
