.class public Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;
.super Ljava/lang/Object;
.source "CommandInitializeApplication.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private loadRecommendations()V
    .locals 1

    .line 61
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;-><init>()V

    .line 63
    :try_start_0
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 65
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private loadResellerConfiguration()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 71
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 72
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->execute()V

    return-void
.end method

.method private loadTimeFromServer()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 77
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;-><init>()V

    .line 78
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->executeCommand()Ljava/lang/Void;

    return-void
.end method

.method private loadUpdateInformation()V
    .locals 2

    .line 83
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;)V

    .line 85
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->execute()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 87
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 88
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->removeUpdateInformation()V

    :goto_0
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 36
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;->loadTimeFromServer()V

    .line 41
    sget-boolean v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-eqz v0, :cond_0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;->loadResellerConfiguration()V

    .line 43
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;->loadRecommendations()V

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;->loadUpdateInformation()V

    :cond_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 56
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
