.class Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestsManager.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestResellerConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 197
    invoke-interface {v1, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuFailed(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 199
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 5

    .line 205
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 206
    sput-boolean v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 208
    invoke-interface {v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuRequestsFinished()V

    goto :goto_0

    .line 211
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 212
    new-instance v2, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    const/4 v3, 0x4

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    invoke-interface {v1, v2}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuFailed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    return-void
.end method
