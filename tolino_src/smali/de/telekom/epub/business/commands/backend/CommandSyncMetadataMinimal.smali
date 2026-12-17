.class public Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;
.super Ljava/lang/Object;
.source "CommandSyncMetadataMinimal.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final INTERVAL_ASTERIX_TIMESTAMP:J = 0x240c8400L


# instance fields
.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private isSyncBeforeHibernation:Z

.field private final reduced:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->isSyncBeforeHibernation:Z

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->reduced:Z

    .line 59
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->isSyncBeforeHibernation:Z

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->reduced:Z

    return-void
.end method

.method private asterixTimestampCheck()Z
    .locals 7

    .line 219
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 220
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

    .line 73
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

    .line 74
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;-><init>(J)V

    .line 75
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

    .line 173
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;-><init>()V

    .line 174
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;->execute()V

    return-void
.end method

.method private executeDownloadCovers()V
    .locals 11

    const-string v0, "defaultCover"

    const-string v1, "frontCoverUrl"

    const-string v2, "scaledCoverUrl"

    const-string v3, "fkeyPublishing"

    .line 133
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    .line 134
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6, v6, v6}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 136
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 137
    invoke-interface {v4, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 138
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 139
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 141
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v5

    .line 143
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 144
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_0

    .line 149
    :cond_1
    invoke-interface {v4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 150
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 151
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 152
    invoke-static {v9, v10}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v9

    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v9

    .line 154
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_2

    :cond_2
    move-object v6, v8

    .line 155
    :goto_2
    invoke-static {v6, v9}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object v6

    .line 156
    invoke-virtual {v5, v6}, Lde/telekom/epub/persistence/BitmapManager;->hasBitmap(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_0

    .line 160
    :cond_3
    new-instance v8, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;

    invoke-direct {v8, v6, v7}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;-><init>(Ljava/lang/String;Z)V

    .line 162
    :try_start_0
    invoke-virtual {v8}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->executeCommand()Landroid/graphics/Bitmap;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v6

    .line 165
    invoke-virtual {v6}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_0

    .line 169
    :cond_4
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private executeInventory()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 68
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;-><init>(Z)V

    .line 69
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

    .line 194
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;-><init>()V

    .line 195
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    return-void
.end method

.method private executeSyncInfo()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    .line 180
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;-><init>()V

    goto :goto_0

    .line 182
    :cond_0
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    move-object v0, v1

    .line 184
    :goto_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->execute()V

    return-void
.end method

.method private executeUploadPendingAcsmFiles()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 81
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;-><init>()V

    .line 82
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->execute()V

    return-void
.end method

.method private executeUploadPendingDeliverableCover()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 87
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;-><init>(Z)V

    .line 88
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->execute()V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 97
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->isSyncBeforeHibernation:Z

    if-eqz v0, :cond_0

    .line 98
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeBoshTime()V

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeSyncInfo()V

    goto :goto_0

    .line 101
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->reduced:Z

    if-nez v0, :cond_1

    .line 102
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeUploadPendingAcsmFiles()V

    .line 103
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeUploadPendingDeliverableCover()V

    .line 105
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executePendingDeliverableDeletions()V

    .line 106
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeInventory()V

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeBoshTime()V

    .line 108
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeSyncInfo()V

    .line 109
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->asterixTimestampCheck()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 110
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixIds()Ljava/util/List;

    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 112
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->executeAsterix(Ljava/util/List;)V

    .line 116
    :cond_2
    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->syncJournalData()V

    .line 119
    invoke-static {}, Lde/telekom/epub/tracking/MetricsHelper;->sendMetrics()V

    :goto_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 205
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setSyncBeforeHibernationMode()V
    .locals 1

    const/4 v0, 0x1

    .line 209
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->isSyncBeforeHibernation:Z

    return-void
.end method
