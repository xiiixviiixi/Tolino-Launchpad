.class public Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;
.super Ljava/lang/Object;
.source "CommandGetAllMetadata.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final INTERVAL_ASTERIX_TIMESTAMP:J = 0x240c8400L


# instance fields
.field includeAccountSpecificRequests:Z

.field useDeltaRequest:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->useDeltaRequest:Z

    .line 25
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->includeAccountSpecificRequests:Z

    .line 35
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->useDeltaRequest:Z

    return-void
.end method

.method private asterixTimestampCheck()Z
    .locals 7

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 158
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefAsterixTimestamp()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    const-wide/32 v4, 0x240c8400

    add-long/2addr v2, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private executeAsterix(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 102
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 103
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;-><init>(J)V

    .line 104
    invoke-interface {v2}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private executeBoshTime()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 92
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;-><init>()V

    .line 93
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;->execute()V

    return-void
.end method

.method private executeInventory()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 97
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->useDeltaRequest:Z

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;-><init>(Z)V

    .line 98
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    return-void
.end method

.method private executePendingDeliverableDeletions()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 114
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;-><init>()V

    .line 115
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    return-void
.end method

.method private executeRecommendation()V
    .locals 3

    .line 124
    :try_start_0
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;-><init>()V

    .line 125
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 127
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const-string v0, "Error during getting the recommendations: %s"

    invoke-static {v0, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private executeReseller()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 133
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetResellers;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellers;-><init>()V

    .line 134
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    return-void
.end method

.method private executeResellerConfig()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 139
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 140
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    return-void
.end method

.method private executeSyncInfo()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 145
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;-><init>()V

    .line 146
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->execute()V

    return-void
.end method

.method static synthetic lambda$execute$0(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "Family sync successful: %s"

    .line 79
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$execute$1(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Family sync unsuccessful with backend response"

    .line 80
    invoke-static {p0, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public excludeAccountSpecificRequests()V
    .locals 1

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->includeAccountSpecificRequests:Z

    return-void
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 62
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 71
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeResellerConfig()V

    .line 72
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->includeAccountSpecificRequests:Z

    if-eqz v0, :cond_0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executePendingDeliverableDeletions()V

    .line 74
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeInventory()V

    .line 75
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeBoshTime()V

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeSyncInfo()V

    .line 77
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeReseller()V

    .line 78
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->sync()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetAllMetadata$tpjmqwaY01LVDx8qWDKNEwa3AEY;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetAllMetadata$tpjmqwaY01LVDx8qWDKNEwa3AEY;

    sget-object v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetAllMetadata$otRMSq1nqZ2hgRDFF5l8R1-GbG8;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetAllMetadata$otRMSq1nqZ2hgRDFF5l8R1-GbG8;

    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->asterixTimestampCheck()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixIds()Ljava/util/List;

    move-result-object v0

    .line 83
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 84
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeAsterix(Ljava/util/List;)V

    .line 88
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->executeRecommendation()V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 169
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
