.class public Lde/telekom/epub/business/commands/login/CommandLogout;
.super Ljava/lang/Object;
.source "CommandLogout.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field private final refreshToken:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/login/CommandLogout;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    .line 37
    iput-object p1, p0, Lde/telekom/epub/business/commands/login/CommandLogout;->refreshToken:Ljava/lang/String;

    return-void
.end method

.method private clearCookies()V
    .locals 2

    .line 118
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 119
    new-instance v1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {v1, v0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-virtual {v1}, Lde/telekom/epub/utils/TolinoCookieManager;->removeAllCookies()V

    return-void
.end method

.method private removeAllBrowserCredentials()V
    .locals 2

    .line 127
    iget-object v0, p0, Lde/telekom/epub/business/commands/login/CommandLogout;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removeAllBrowserCredentials()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Stored user credentials removed from browser"

    .line 128
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string v0, ""

    .line 58
    iget-object v1, p0, Lde/telekom/epub/business/commands/login/CommandLogout;->refreshToken:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 60
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/login/CommandLogout;->refreshToken:Ljava/lang/String;

    .line 61
    invoke-static {v1}, Lde/telekom/epub/business/rxnet/RxManager;->revokeRefreshToken(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 62
    invoke-virtual {v1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lokhttp3/ResponseBody;

    const-string v3, "oauth -> revoke feedback: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 63
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v2

    invoke-static {v3, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 66
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    :try_start_1
    const-string v1, "oauth -> clean auth data"

    new-array v2, v2, [Ljava/lang/Object;

    .line 71
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    .line 73
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V

    .line 74
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/TokenManager;->setBookshelfId(Ljava/lang/String;)V

    .line 75
    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->resetUserId()V

    .line 76
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/TokenManager;->setDeviceKey(Ljava/lang/String;)V

    .line 78
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefIsLoggedOutDevice()V

    .line 79
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->delteFamilySharingSettings()V

    .line 80
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->removeAllTimestamps()V

    .line 82
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetBookshelfRevision()V

    const/4 v0, 0x0

    .line 83
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteCloudDeliverablesLocally(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    .line 85
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->clearSkotiRoomDatabases()V

    .line 88
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->deleteEmptyCollections()V

    .line 90
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->deleteAllAsterixEntries()V

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/business/commands/login/CommandLogout;->clearCookies()V

    .line 93
    invoke-direct {p0}, Lde/telekom/epub/business/commands/login/CommandLogout;->removeAllBrowserCredentials()V

    .line 96
    invoke-static {}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->resetNpsTrigger()V
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 102
    const-class v1, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Couldn\'t completely cleanup user data."

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 104
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 111
    const-class v0, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
