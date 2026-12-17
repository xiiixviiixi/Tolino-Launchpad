.class public Lde/telekom/epub/business/commands/CommandDeleteDeliverable;
.super Ljava/lang/Object;
.source "CommandDeleteDeliverable.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private final deleteCloudData:Z

.field private final deliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deliverables:Ljava/util/List;

    .line 33
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deleteCloudData:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deliverables:Ljava/util/List;

    .line 39
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deleteCloudData:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deliverables:Ljava/util/List;

    .line 45
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deleteCloudData:Z

    return-void
.end method

.method private storePendingDeliverableDeletionRequest(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 5

    .line 102
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 103
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTransactionId()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTransactionId()Ljava/lang/String;

    move-result-object v1

    .line 104
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v2

    .line 105
    :goto_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "deliverableId"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "transactionId"

    .line 106
    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "uuid"

    .line 107
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v3, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertPendingDeliverableDeletion(Landroid/content/ContentValues;)Z

    move-result v0

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 109
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object v1, v3, p1

    const/4 p1, 0x2

    aput-object v2, v3, p1

    const/4 p1, 0x3

    if-eqz v0, :cond_2

    const-string v0, "added successfully"

    goto :goto_2

    :cond_2
    const-string v0, "failed to add"

    :goto_2
    aput-object v0, v3, p1

    const/4 p1, 0x4

    const-string v0, "pendingDeliverableDeletion"

    aput-object v0, v3, p1

    const-string p1, "Deliverable to be deleted: {%s, %s, %s} %s in %s"

    invoke-static {p1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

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

    .line 66
    iget-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v1, :cond_2

    goto :goto_0

    .line 73
    :cond_2
    new-instance v2, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    invoke-direct {v2, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 74
    iget-boolean v3, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deleteCloudData:Z

    const/4 v4, 0x1

    if-nez v3, :cond_3

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 75
    invoke-virtual {v2, v4}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->setDeleteContentFileOnly(Z)V

    .line 77
    :cond_3
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 78
    iget-boolean v3, p0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->deleteCloudData:Z

    if-eqz v3, :cond_4

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v2

    if-nez v2, :cond_4

    .line 79
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->storePendingDeliverableDeletionRequest(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 82
    :cond_4
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->hasPendingDeletions()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 84
    :try_start_0
    invoke-static {v4, v4}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 85
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;-><init>()V

    .line 86
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v2

    const/4 v3, 0x0

    .line 87
    invoke-virtual {v2, v1, v3, v4}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 88
    invoke-virtual {v2}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Deliverables can\'t be deleted in cloud at the moment because device is offline - do it later."

    .line 90
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 53
    const-class v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
