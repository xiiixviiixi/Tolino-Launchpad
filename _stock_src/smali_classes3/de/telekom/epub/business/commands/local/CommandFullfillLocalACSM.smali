.class public Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;
.super Ljava/lang/Object;
.source "CommandFullfillLocalACSM.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private final progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;

    .line 24
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 30
    iput-object p2, p0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 42
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 43
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    .line 44
    new-instance v3, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    instance-of v5, v4, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    check-cast v4, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-direct {v3, v2, v1, v4}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;-><init>(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)V

    .line 48
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->executeCommand()Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    move-result-object v1

    .line 49
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getLocalPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 56
    new-instance v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    invoke-direct {v1, v2, v0, v0, v6}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 57
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 58
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 59
    sget-object v3, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "imported: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    :cond_1
    new-instance v2, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v2, v3, v0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 63
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    return-object v1

    .line 53
    :cond_2
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getAcsmErrorType()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;-><init>(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    throw v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    return-object v0
.end method
