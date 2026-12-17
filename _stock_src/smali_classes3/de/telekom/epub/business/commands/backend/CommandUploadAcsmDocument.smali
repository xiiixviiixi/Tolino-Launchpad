.class public Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;
.super Ljava/lang/Object;
.source "CommandUploadAcsmDocument.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private final progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessProgressListener;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 41
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 55
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 56
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    .line 57
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAcsmDocumentUploadUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v2

    const-string v3, "${uuid}"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 58
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v5, "content path: %s"

    .line 59
    invoke-static {v5, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v5

    const/4 v6, 0x0

    :try_start_0
    const-string v7, "deliverable id: %s"

    new-array v8, v0, [Ljava/lang/Object;

    .line 67
    iget-object v9, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v4

    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v7, "publishing id: %s"

    new-array v8, v0, [Ljava/lang/Object;

    .line 68
    iget-object v9, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingId()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v4

    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v7, "localfile: %s"

    new-array v8, v0, [Ljava/lang/Object;

    .line 69
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v4

    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v7, "uploadUrl: %s"

    new-array v8, v0, [Ljava/lang/Object;

    aput-object v1, v8, v4

    .line 70
    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v7, "uploading..."

    new-array v8, v4, [Ljava/lang/Object;

    .line 71
    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    iget-object v7, p0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    invoke-virtual {v5, v3, v1, v7, v6}, Lde/telekom/epub/business/http/ProxyConnector;->uploadToProxy(Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object v6

    const-string v3, "response: %s"

    new-array v5, v0, [Ljava/lang/Object;

    .line 73
    invoke-virtual {v6}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v4

    invoke-static {v3, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v4

    const-string v4, "failed upload of %s"

    .line 75
    invoke-static {v3, v4, v0}, Ltimber/log/Timber;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    if-eqz v6, :cond_2

    .line 81
    invoke-virtual {v6}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result v0

    const/16 v2, 0x194

    if-eq v0, v2, :cond_1

    const/16 v2, 0x199

    if-eq v0, v2, :cond_0

    .line 89
    invoke-static {v6, v1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(Lde/telekom/epub/business/http/ServerResponse;Ljava/lang/String;)V

    return-void

    .line 86
    :cond_0
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendHttpException;

    const-string v2, "Conflict: The acsm has been already replaced by a fulfilled file."

    invoke-direct {v1, v2, v0}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 83
    :cond_1
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendHttpException;

    const-string v2, "Not found the item: There is no deliverable that belongs to the upload."

    invoke-direct {v1, v2, v0}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 79
    :cond_2
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendHttpException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to upload acsm file: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 99
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandUploadAcsmDocument;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
