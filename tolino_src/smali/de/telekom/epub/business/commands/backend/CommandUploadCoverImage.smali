.class public Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;
.super Ljava/lang/Object;
.source "CommandUploadCoverImage.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private final localCoverPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 37
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;->localCoverPath:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void

    .line 38
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Passed parameter are expected not to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 54
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 55
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUploadCoverUrl()Ljava/lang/String;

    move-result-object v0

    .line 56
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${uuid}"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 57
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;->localCoverPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lde/telekom/epub/business/DeliverableTransferManagerKt;->buildUploadHeaders()Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createMultipartGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    move-result-object v2

    .line 59
    invoke-static {v1}, Lde/telekom/epub/business/rxnet/ApiClient;->getMediaType(Ljava/io/File;)Lokhttp3/MediaType;

    move-result-object v3

    .line 60
    new-instance v4, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;

    invoke-direct {v4, v3, v1}, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;-><init>(Lokhttp3/MediaType;Ljava/io/File;)V

    .line 61
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "file"

    invoke-static {v3, v1, v4}, Lokhttp3/MultipartBody$Part;->createFormData(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Part;

    move-result-object v1

    .line 62
    invoke-interface {v2, v0, v1}, Lde/telekom/epub/business/rxnet/files/FileApiInterface;->postFileOnly(Ljava/lang/String;Lokhttp3/MultipartBody$Part;)Lio/reactivex/rxjava3/core/Single;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
