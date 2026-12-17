.class public Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;
.super Ljava/lang/Object;
.source "CommandUploadPendingAcsmFiles.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 53
    :try_start_0
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v0, 0x0

    .line 57
    :try_start_1
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 58
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllPendingAcsmUploads()Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 60
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-lez v3, :cond_2

    .line 62
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 63
    sget-object v4, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "pending uploads #: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v3, "deliverableId"

    .line 65
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "publicationId"

    .line 66
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "contentPath"

    .line 67
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 71
    :cond_1
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 72
    new-instance v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v6}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    .line 73
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 74
    invoke-virtual {v6, v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 75
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingId(Ljava/lang/String;)V

    .line 76
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 82
    :try_start_3
    new-instance v8, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;

    invoke-direct {v8, v6, v0}, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessProgressListener;)V

    .line 83
    invoke-virtual {v8}, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->execute()V

    .line 86
    invoke-virtual {v1, v7}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingAcsmUpload(Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v8

    .line 89
    :try_start_4
    sget-object v9, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "failed uploading: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    instance-of v6, v8, Lde/telekom/epub/business/exceptions/BackendHttpException;

    if-eqz v6, :cond_1

    .line 92
    check-cast v8, Lde/telekom/epub/business/exceptions/BackendHttpException;

    .line 93
    invoke-virtual {v8}, Lde/telekom/epub/business/exceptions/BackendHttpException;->getHttpErrorCode()I

    move-result v6

    const/16 v8, 0x199

    if-ne v6, v8, :cond_1

    .line 95
    invoke-virtual {v1, v7}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingAcsmUpload(Ljava/lang/String;)I

    goto :goto_0

    .line 103
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 104
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    const-string v1, "no pending uploads"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_3
    if-eqz v2, :cond_5

    .line 111
    :goto_1
    :try_start_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    .line 108
    :goto_2
    :try_start_6
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    const-string v3, "failed uploading pending files"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v2, :cond_5

    goto :goto_1

    :catchall_2
    move-exception v0

    if-eqz v2, :cond_4

    .line 111
    :try_start_7
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 113
    :cond_4
    throw v0
    :try_end_7
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_7 .. :try_end_7} :catch_1

    :catch_1
    :cond_5
    :goto_3
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 128
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;->TAG:Ljava/lang/String;

    return-object v0
.end method
