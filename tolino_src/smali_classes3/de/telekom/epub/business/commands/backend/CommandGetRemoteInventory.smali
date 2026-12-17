.class public Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;
.super Ljava/lang/Object;
.source "CommandGetRemoteInventory.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final commandRunningMonitor:Ljava/lang/Object;


# instance fields
.field private currPage:I

.field private dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

.field private includeSkoobe:Z

.field private lastModifiedTimeStamp:Ljava/lang/String;

.field private pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

.field private requestDeltaOnly:Z

.field private usePaging:Z

.field private validPage:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 129
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->commandRunningMonitor:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->lastModifiedTimeStamp:Ljava/lang/String;

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->requestDeltaOnly:Z

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->includeSkoobe:Z

    .line 69
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getInventoryTimestamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->lastModifiedTimeStamp:Ljava/lang/String;

    .line 70
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->requestDeltaOnly:Z

    .line 72
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isForcedSyncFinished()Z

    move-result p1

    if-nez p1, :cond_0

    .line 73
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetBookshelfRevision()V

    const/4 p1, 0x0

    .line 74
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->requestDeltaOnly:Z

    :cond_0
    return-void
.end method

.method private actualExecute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->usePaging:Z

    const/4 v0, 0x0

    .line 151
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    const/4 v0, 0x0

    .line 152
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    .line 153
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->validPage:Z

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "SYNC/Inventory starting syncing all pages from CommandGetRemoteInventoryCall"

    .line 154
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$HpVXoI-EBt5G7snRmsMhQgyYU1s;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$HpVXoI-EBt5G7snRmsMhQgyYU1s;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V

    .line 157
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$GDNAg3rSaNHVlpDGtP-RDCk4wZQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$GDNAg3rSaNHVlpDGtP-RDCk4wZQ;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V

    .line 158
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;

    .line 162
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$tRxip_4NpmknDuWCTxEURxiNHJ4;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$tRxip_4NpmknDuWCTxEURxiNHJ4;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V

    .line 163
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$AMyl6PsA9w-R1IjNp1j2D_eXqsc;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$AMyl6PsA9w-R1IjNp1j2D_eXqsc;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V

    .line 170
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->repeatUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$av7MTQyj0bzbbw1p5YHrBC7lhSw;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$av7MTQyj0bzbbw1p5YHrBC7lhSw;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V

    sget-object v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$ZWFq7iFfSfKW0N931D7ZJktBEdg;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$ZWFq7iFfSfKW0N931D7ZJktBEdg;

    .line 173
    invoke-virtual {v0, v1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V

    return-void
.end method

.method private cleanUpExtractData(Ljava/lang/String;)Z
    .locals 2

    .line 96
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 98
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 99
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private cleanupAuthorRelation(JJJ)V
    .locals 3

    const-wide/16 v0, -0x1

    cmp-long v2, p3, v0

    if-nez v2, :cond_0

    .line 566
    iget-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p3, p1, p2, p5, p6}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthorRelationsPublishing(JJ)V

    goto :goto_0

    .line 568
    :cond_0
    iget-object p5, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p5, p1, p2, p3, p4}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthorRelationsDeliverable(JJ)V

    .line 570
    :goto_0
    iget-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorRelations(J)Landroid/database/Cursor;

    move-result-object p3

    .line 571
    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result p4

    if-nez p4, :cond_1

    .line 572
    iget-object p4, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p4, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthor(J)I

    .line 574
    :cond_1
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private deleteItems(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;)V"
        }
    .end annotation

    .line 106
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 109
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->removePendingDeliverableDeletions(Ljava/util/List;)V

    .line 110
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    .line 111
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getUuid()Ljava/lang/String;

    move-result-object v1

    .line 112
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getTransactionId()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_2

    .line 114
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 115
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    .line 117
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 118
    invoke-static {v2}, Lde/telekom/epub/business/DataFacade;->getDeliverableByTransactionId(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    goto :goto_1

    .line 119
    :cond_3
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getDeliverableId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_1

    .line 122
    new-instance v1, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 123
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    goto :goto_0

    :cond_4
    return-void
.end method

.method private finishFullSyncUuidMigration(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 185
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isForcedSyncFinished()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "uuid migration: inventory full sync finished"

    .line 186
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 187
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setForcedSyncFinished(Z)V

    :cond_0
    return-void
.end method

.method private fixAuthors(Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 478
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ContentValues;

    const-string v2, "name"

    .line 479
    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, ""

    if-eqz v3, :cond_1

    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    const-string v5, "firstName"

    .line 480
    invoke-virtual {v1, v5}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v1, v5}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :cond_2
    move-object v6, v4

    :goto_2
    const-string v7, "lastName"

    .line 481
    invoke-virtual {v1, v7}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual {v1, v7}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_3
    move-object v8, v4

    :goto_3
    const-string v9, "sortableName"

    .line 482
    invoke-virtual {v1, v9}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-virtual {v1, v9}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    :cond_4
    move-object v10, v4

    .line 483
    :goto_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 484
    :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const/16 v12, 0x20

    const-string v13, ", "

    const/4 v14, 0x0

    if-nez v11, :cond_7

    .line 485
    invoke-virtual {v3, v12}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-lez v4, :cond_6

    .line 487
    invoke-virtual {v3, v14, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    .line 488
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 489
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v10, v8

    move-object v8, v4

    goto/16 :goto_7

    :cond_6
    move-object v8, v3

    move-object v10, v8

    goto/16 :goto_7

    .line 494
    :cond_7
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const-string v15, " "

    if-nez v11, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    .line 495
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 496
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_7

    .line 497
    :cond_8
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const/4 v12, 0x1

    if-nez v11, :cond_9

    const-string v11, ","

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_9

    .line 498
    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 499
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v6, v3, v12

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v3, v14

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 500
    aget-object v6, v3, v12

    .line 501
    aget-object v8, v3, v14

    move-object v3, v4

    goto/16 :goto_7

    .line 502
    :cond_9
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    const/16 v11, 0x20

    .line 503
    invoke-virtual {v6, v11}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    if-lez v8, :cond_a

    .line 505
    invoke-virtual {v6, v14, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v8, v8, 0x1

    .line 506
    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 507
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_5

    :cond_a
    move-object v3, v6

    move-object v8, v3

    :goto_5
    move-object v10, v8

    move-object v8, v6

    move-object v6, v4

    goto :goto_7

    .line 514
    :cond_b
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    const/16 v4, 0x20

    .line 515
    invoke-virtual {v8, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    if-lez v3, :cond_c

    .line 517
    invoke-virtual {v8, v14, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    .line 518
    invoke-virtual {v8, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 519
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 520
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_c
    move-object v3, v8

    move-object v4, v3

    :goto_6
    move-object v10, v4

    goto :goto_7

    :cond_d
    new-array v4, v12, [Ljava/lang/Object;

    aput-object v1, v4, v14

    const-string v11, "Invalid author %s"

    .line 526
    invoke-static {v11, v4}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 528
    :goto_7
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    invoke-virtual {v1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    invoke-virtual {v1, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    invoke-virtual {v1, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method private getAllExtractCollections(Ljava/lang/String;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v0

    const/4 p1, 0x0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    const-string v2, "fkeyCollectionId"

    .line 207
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x1

    new-array v7, v2, [Ljava/lang/String;

    .line 209
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v7, v1

    .line 210
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v4, "collectionDeliverables"

    const-string v6, "fkeyDeliverableId=?"

    invoke-virtual/range {v3 .. v10}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 212
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 213
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 215
    :cond_0
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-nez p1, :cond_0

    move-object p1, v2

    .line 218
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object p1
.end method

.method private getPrimaryKeyForExistingAuthor(Landroid/content/ContentValues;)J
    .locals 10

    const-string v0, "_id"

    .line 230
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    .line 231
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 232
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "name"

    .line 235
    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    const-string v7, "=? "

    if-eqz v5, :cond_0

    .line 236
    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    :goto_0
    const-string v5, "firstName"

    .line 240
    invoke-virtual {p1, v5}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v8

    const-string v9, "AND "

    if-eqz v8, :cond_2

    .line 241
    invoke-virtual {p1, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v4, :cond_1

    .line 243
    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 246
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    move v6, v4

    :goto_1
    const-string v4, "lastName"

    .line 248
    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 249
    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v6, :cond_3

    .line 251
    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 253
    :cond_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 255
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 256
    invoke-interface {v3, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 257
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthor([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 258
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 259
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 260
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-wide v0
.end method

.method private hasValidResponse(I)Z
    .locals 5

    const/16 v0, 0x130

    const/16 v1, 0xcc

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Inventory -> No more pages, NO Content!"

    .line 193
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Inventory -> No new changes since the last sync!"

    .line 195
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Inventory -> successfully downloaded page of data!"

    .line 197
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private insertAuthor(Landroid/content/ContentValues;JJ)V
    .locals 5

    .line 545
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->insertAuthor(Landroid/content/ContentValues;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 547
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->getPrimaryKeyForExistingAuthor(Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 549
    :cond_0
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 550
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "fkeyAuthor"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 551
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "fkeyDeliverable"

    invoke-virtual {p1, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 552
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "fkeyPublishing"

    invoke-virtual {p1, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 553
    iget-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p2, p1}, Lde/telekom/epub/persistence/db/DbHelper;->writeAllAuthorPublishingRelation(Landroid/content/ContentValues;)J

    return-void
.end method

.method private isAuthorSame(Lde/telekom/epub/business/beans/BeanAuthor;Landroid/content/ContentValues;)Z
    .locals 3

    .line 584
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    .line 585
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    .line 589
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 590
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getFirstName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "firstName"

    .line 591
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    move-object v1, v2

    .line 595
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 596
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getLastName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "lastName"

    .line 597
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, p2

    .line 601
    :goto_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$actualExecute$5()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "SYNC/Inventory finished syncing all pages from CommandGetRemoteInventoryCall"

    .line 180
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$containsDeliverableId$6(Ljava/lang/String;Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;)Z
    .locals 0

    .line 326
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$containsTransactionId$7(Ljava/lang/String;Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;)Z
    .locals 0

    .line 331
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getTransactionId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$containsUuid$8(Ljava/lang/String;Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;)Z
    .locals 0

    .line 336
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private logContentValues(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;",
            ">;)V"
        }
    .end annotation

    .line 293
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 294
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;

    .line 295
    invoke-virtual {v0}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->log()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private persistData(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;)V
    .locals 2

    .line 275
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->getContentValuesFromInventory()Ljava/util/List;

    move-result-object p1

    .line 277
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 279
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    .line 280
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 283
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeToContentProvider(Ljava/util/List;)V

    .line 284
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 288
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "inventorySync => %d elements written successfully to db"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 286
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 287
    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method private removePendingDeliverableDeletions(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;)V"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablePendingDeletionInfos()Ljava/util/List;

    move-result-object v0

    .line 310
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 311
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    .line 313
    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->containsUuid(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 314
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingDeliverableByUuid(Ljava/lang/String;)V

    goto :goto_0

    .line 315
    :cond_1
    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getTransactionId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->containsTransactionId(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 316
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getTransactionId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingDeliverableByTransactionId(Ljava/lang/String;)V

    goto :goto_0

    .line 317
    :cond_2
    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->containsDeliverableId(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 318
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingDeliverableByDeliverableId(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private writeAsterix(JJ)V
    .locals 6

    .line 801
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 802
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 803
    invoke-virtual {v1, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->existsAsterixEntry(J)Z

    move-result v2

    if-nez v2, :cond_0

    .line 806
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 807
    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertAsterix(Landroid/content/ContentValues;)J

    .line 809
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefAsterixTimestamp(J)V

    .line 811
    :cond_0
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 812
    invoke-virtual {v1, p1, p2, p3, p4}, Lde/telekom/epub/persistence/db/DbHelper;->existsAsterixDeliverableEntry(JJ)Z

    move-result v2

    if-nez v2, :cond_1

    .line 815
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "fkeyDeliverableId"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 816
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v4, "fkeyAsterixId"

    invoke-virtual {v0, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 817
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v4, "asterixDeliverable"

    const-string v5, "null"

    invoke-virtual {v2, v4, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 v0, 0x1

    .line 818
    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixIds(Z)Ljava/util/List;

    move-result-object v0

    .line 819
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 823
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 824
    invoke-virtual {v1, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixCollectionById(J)J

    move-result-wide p1

    .line 825
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "fkeyCollectionId"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 826
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p1, 0x0

    .line 827
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "isDeleted"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 828
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "isDirty"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 829
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide p3

    add-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "modified"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 830
    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableToCollection(Landroid/content/ContentValues;)J

    :cond_1
    return-void
.end method

.method private writeAuthors(Ljava/util/List;JJZ)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;JJZ)V"
        }
    .end annotation

    move-object/from16 v7, p0

    move-wide/from16 v8, p2

    .line 412
    invoke-direct/range {p0 .. p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->fixAuthors(Ljava/util/List;)V

    if-eqz p6, :cond_1

    .line 414
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/ContentValues;

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    .line 415
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->insertAuthor(Landroid/content/ContentValues;JJ)V

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    const-wide/16 v0, -0x1

    cmp-long v2, v8, v0

    if-eqz v2, :cond_2

    .line 421
    iget-object v0, v7, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, v8, v9}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorsByDeliverableKey(J)Landroid/database/Cursor;

    move-result-object v0

    move-wide/from16 v10, p4

    goto :goto_1

    .line 423
    :cond_2
    iget-object v0, v7, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    move-wide/from16 v10, p4

    invoke-virtual {v0, v10, v11}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorsByPublishingKey(J)Landroid/database/Cursor;

    move-result-object v0

    .line 425
    :goto_1
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v6

    .line 426
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 429
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v6, :cond_c

    .line 430
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 431
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 432
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v1

    move-object/from16 v0, p0

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->cleanupAuthorRelation(JJJ)V

    goto :goto_2

    .line 437
    :cond_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    :cond_4
    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v15, 0x1

    if-eqz v0, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/ContentValues;

    if-eqz v6, :cond_4

    .line 438
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 440
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 441
    invoke-direct {v7, v2, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->isAuthorSame(Lde/telekom/epub/business/beans/BeanAuthor;Landroid/content/ContentValues;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_4

    :cond_6
    const/4 v15, 0x0

    :goto_4
    if-eqz v15, :cond_7

    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_7
    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    .line 449
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->insertAuthor(Landroid/content/ContentValues;JJ)V

    goto :goto_3

    :cond_8
    if-eqz v6, :cond_c

    .line 455
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v14

    if-lez v0, :cond_c

    .line 456
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_9
    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 458
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    .line 459
    invoke-direct {v7, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->isAuthorSame(Lde/telekom/epub/business/beans/BeanAuthor;Landroid/content/ContentValues;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x0

    goto :goto_6

    :cond_b
    const/4 v1, 0x1

    :goto_6
    if-eqz v1, :cond_9

    .line 465
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v1

    move-object/from16 v0, p0

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->cleanupAuthorRelation(JJJ)V

    goto :goto_5

    :cond_c
    return-void
.end method

.method private writeDeliverable(Landroid/content/ContentValues;Ljava/lang/String;Ljava/util/List;J)J
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentValues;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;J)J"
        }
    .end annotation

    move-object/from16 v0, p1

    if-eqz v0, :cond_6

    const-string v1, "_id"

    const-string v2, "coverLastModified"

    const-string v3, "scaledCoverUrl"

    const-string v4, "frontCoverUrl"

    .line 345
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    const/4 v13, 0x1

    new-array v9, v13, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object p2, v9, v14

    .line 349
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v15

    .line 350
    invoke-virtual {v15}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v6, "deliverables"

    const-string v8, "deliverableId=?"

    invoke-virtual/range {v5 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 356
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, -0x1

    if-eqz v6, :cond_1

    .line 357
    invoke-interface {v5, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 358
    invoke-interface {v5, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    cmp-long v1, v16, v10

    if-eqz v1, :cond_0

    .line 360
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 361
    invoke-interface {v5, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 362
    invoke-interface {v5, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 363
    invoke-interface {v5, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 365
    invoke-interface {v5, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v1, v7

    move-object v3, v1

    move-wide v6, v8

    :goto_0
    move-wide/from16 v13, v16

    goto :goto_1

    :cond_1
    move-object v1, v7

    move-object v3, v1

    move-wide v6, v8

    move-wide v13, v10

    .line 368
    :goto_1
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    cmp-long v5, v13, v10

    if-nez v5, :cond_2

    const/4 v1, -0x1

    .line 372
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "screenOrientation"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 373
    invoke-virtual {v15, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverable(Landroid/content/ContentValues;)J

    move-result-wide v13

    const/4 v10, 0x1

    goto :goto_3

    :cond_2
    cmp-long v4, v6, v8

    if-lez v4, :cond_4

    .line 378
    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v2, v4, v6

    if-lez v2, :cond_4

    const/4 v2, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "Remove cached cover for a deliverable to trigger a BOSH request for an updated cover"

    .line 380
    invoke-static {v5, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v3, :cond_3

    .line 382
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    :cond_3
    if-eqz v1, :cond_5

    .line 385
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    .line 389
    :cond_5
    :goto_2
    invoke-virtual {v15, v0, v13, v14}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    const/4 v10, 0x0

    :goto_3
    move-object/from16 v4, p0

    move-object/from16 v5, p3

    move-wide v6, v13

    move-wide/from16 v8, p4

    .line 392
    invoke-direct/range {v4 .. v10}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeAuthors(Ljava/util/List;JJZ)V

    return-wide v13

    .line 343
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Parameter contentValues is not allowed to be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeDeliverableContentValues(Ljava/util/List;JLandroid/content/ContentValues;ILjava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/DeliverableContentValues;",
            ">;J",
            "Landroid/content/ContentValues;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v0, p4

    move-object/from16 v7, p6

    const-string v1, "type"

    .line 627
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 628
    invoke-static {v1}, Lde/telekom/epub/business/types/PublishingType;->fromInt(I)Lde/telekom/epub/business/types/PublishingType;

    move-result-object v8

    const-string v9, "scaledCoverUrl"

    .line 631
    invoke-virtual {v0, v9}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 632
    invoke-virtual {v0, v9}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    goto :goto_0

    :cond_0
    move-object v10, v2

    :goto_0
    const-string v11, "frontCoverUrl"

    .line 635
    invoke-virtual {v0, v11}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 636
    invoke-virtual {v0, v11}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    move-object v12, v2

    .line 639
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move-wide/from16 v0, p2

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/parser/DeliverableContentValues;

    .line 640
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/DeliverableContentValues;->getDeliverableContentValues()Landroid/content/ContentValues;

    move-result-object v3

    .line 641
    invoke-virtual {v3, v9}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    if-eqz v10, :cond_2

    .line 642
    invoke-virtual {v3, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    :cond_2
    invoke-virtual {v3, v11}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    if-eqz v12, :cond_3

    .line 645
    invoke-virtual {v3, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v4, "deliverableId"

    .line 647
    invoke-virtual {v3, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 648
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->isEmpty()Z

    move-result v4

    move-object/from16 v15, p8

    if-nez v4, :cond_4

    .line 651
    invoke-interface {v15, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "contentFormat"

    .line 652
    invoke-virtual {v3, v4}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 655
    :cond_4
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "fkeyPublishing"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 656
    sget-object v4, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    const-wide/16 v16, -0x1

    if-eq v8, v4, :cond_5

    move-wide/from16 v18, v16

    goto :goto_2

    :cond_5
    move-wide/from16 v18, v0

    .line 660
    :goto_2
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/DeliverableContentValues;->getAuthorsOfDeliverable()Ljava/util/List;

    move-result-object v4

    const-string v0, "asterixId"

    .line 662
    invoke-virtual {v3, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v20

    if-eqz v20, :cond_6

    .line 664
    invoke-virtual {v3, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    :cond_6
    move-object/from16 v0, p0

    move-object v1, v3

    move-object v2, v14

    move-object v3, v4

    move-wide/from16 v4, v18

    .line 667
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeDeliverable(Landroid/content/ContentValues;Ljava/lang/String;Ljava/util/List;J)J

    move-result-wide v0

    cmp-long v2, v0, v16

    if-eqz v2, :cond_9

    if-eqz v7, :cond_8

    if-eqz p7, :cond_8

    .line 671
    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 672
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v5, v3, v16

    if-eqz v5, :cond_7

    .line 674
    new-instance v5, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    invoke-direct {v5, v0, v1, v3, v4}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;-><init>(JJ)V

    const/4 v3, 0x1

    .line 675
    invoke-virtual {v5, v3}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setDirty(Z)V

    .line 676
    invoke-static {v5}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollectionDeliverable;)Landroid/content/ContentValues;

    move-result-object v3

    .line 677
    iget-object v4, v6, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v3}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableToCollection(Landroid/content/ContentValues;)J

    goto :goto_3

    :cond_8
    if-eqz v20, :cond_9

    .line 683
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {v6, v2, v3, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeAsterix(JJ)V

    :cond_9
    const/4 v2, -0x1

    move/from16 v3, p5

    if-eq v3, v2, :cond_a

    .line 687
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 688
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "resellerId"

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 689
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "fkeyDeliverable"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 690
    iget-object v0, v6, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, v2}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableResellerMapping(Landroid/content/ContentValues;)Z

    :cond_a
    move-wide/from16 v0, v18

    goto/16 :goto_1

    :cond_b
    return-void
.end method

.method private writeToContentProvider(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 703
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 708
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllExtractDeliverableIds()Ljava/util/List;

    move-result-object v0

    .line 710
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->getAllPendingAcsmUploadsDeliverableIds()Ljava/util/List;

    move-result-object v1

    .line 713
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;

    .line 714
    invoke-virtual {v3}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->isDeleteContainer()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 715
    invoke-virtual {v3}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->getDeletionsItems()Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->deleteItems(Ljava/util/ArrayList;)V

    goto :goto_0

    .line 721
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;

    .line 722
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->getPublishingContentValues()Landroid/content/ContentValues;

    move-result-object v6

    .line 726
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->isDeleteContainer()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "publishingId"

    .line 728
    invoke-virtual {v6, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 729
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_5

    .line 731
    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->getAllExtractCollections(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 732
    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->cleanUpExtractData(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Couldn\'t completely remove extract metadata. Skip the metadata import of the purchased item"

    .line 734
    invoke-static {v3, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    move-object v8, v3

    move-object v9, v4

    goto :goto_2

    :cond_5
    move-object v8, v5

    move-object v9, v8

    :goto_2
    const-string v3, "type"

    .line 740
    invoke-virtual {v6, v3}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 741
    sget-object v4, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v4

    if-eq v3, v4, :cond_6

    .line 744
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->getAuthorsOfPublishing()Ljava/util/List;

    move-result-object v5

    .line 746
    :cond_6
    invoke-virtual {p0, v6, v5}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writePublishing(Landroid/content/ContentValues;Ljava/util/List;)J

    move-result-wide v4

    const-wide/16 v10, -0x1

    cmp-long v3, v4, v10

    if-eqz v3, :cond_3

    .line 749
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->getDeliverablesContentValues()Ljava/util/List;

    move-result-object v3

    .line 750
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->getResellerId()I

    move-result v7

    move-object v2, p0

    move-object v10, v1

    .line 751
    invoke-direct/range {v2 .. v10}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeDeliverableContentValues(Ljava/util/List;JLandroid/content/ContentValues;ILjava/lang/String;Ljava/util/List;Ljava/util/List;)V

    goto :goto_1

    :cond_7
    :goto_3
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public containsDeliverableId(Ljava/util/List;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 325
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 326
    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$U8Z3Fox1nlVCEoZBZtTfurZoDNs;

    invoke-direct {v0, p2}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$U8Z3Fox1nlVCEoZBZtTfurZoDNs;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->anyMatch(Lj$/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsTransactionId(Ljava/util/List;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 330
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 331
    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$IldnOh5EKNBW5dN_thepQZCtT3w;

    invoke-direct {v0, p2}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$IldnOh5EKNBW5dN_thepQZCtT3w;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->anyMatch(Lj$/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsUuid(Ljava/util/List;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 335
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 336
    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$sNS2lccqJtFqsqyrGZrHI5s99lM;

    invoke-direct {v0, p2}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$sNS2lccqJtFqsqyrGZrHI5s99lM;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->anyMatch(Lj$/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public execute()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 136
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->commandRunningMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->actualExecute()V

    .line 138
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 270
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$actualExecute$0$CommandGetRemoteInventory(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 157
    iget-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->usePaging:Z

    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->requestDeltaOnly:Z

    const/16 v2, 0x12c

    invoke-static {p1, v0, v2, v1}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->fetchRemoteInventory(ZIIZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$actualExecute$1$CommandGetRemoteInventory(Lretrofit2/Response;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 159
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->hasValidResponse(I)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->validPage:Z

    return p1
.end method

.method public synthetic lambda$actualExecute$2$CommandGetRemoteInventory(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "SYNC/Inventory received inventory data from CommandGetRemoteInventoryCall"

    .line 164
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->persistData(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;)V

    .line 166
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->getPage()Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    .line 167
    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    .line 168
    invoke-static {p1}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$actualExecute$3$CommandGetRemoteInventory()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 170
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->validPage:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    if-eqz v0, :cond_1

    iget v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    .line 171
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getTotalPages()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    .line 172
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getCurrPageElements()I

    move-result v0

    if-nez v0, :cond_0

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

.method public synthetic lambda$actualExecute$4$CommandGetRemoteInventory(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    .line 174
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    .line 175
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getCurrPageNumber()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, p1, v2

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getTotalPages()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, v1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getCurrPageElements()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, p1, v3

    const-string v0, "SYNC/Inventory -> page %d / %d, synced %d items"

    .line 174
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->pageData:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    if-eqz p1, :cond_0

    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->currPage:I

    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getTotalPages()I

    move-result p1

    if-lt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 178
    :goto_0
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->finishFullSyncUuidMigration(Z)V

    return-void
.end method

.method public writePublishing(Landroid/content/ContentValues;Ljava/util/List;)J
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentValues;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)J"
        }
    .end annotation

    const-string v0, "publishingId"

    .line 771
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 772
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectPkPublishing(Ljava/lang/String;)J

    move-result-wide v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, -0x1

    cmp-long v6, v0, v4

    if-nez v6, :cond_0

    .line 776
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const-string v1, "publishings"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    const/4 v10, 0x1

    goto :goto_0

    .line 779
    :cond_0
    iget-object v4, p0, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->updatePublishing(Landroid/content/ContentValues;J)I

    move-result p1

    if-eq p1, v3, :cond_1

    new-array v3, v3, [Ljava/lang/Object;

    .line 781
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v2

    const-string p1, "couldn\'t update publishing object, number of affected rows: %s"

    invoke-static {p1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    const/4 v10, 0x0

    :goto_0
    if-eqz p2, :cond_2

    const-wide/16 v6, -0x1

    move-object v4, p0

    move-object v5, p2

    move-wide v8, v0

    .line 785
    invoke-direct/range {v4 .. v10}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->writeAuthors(Ljava/util/List;JJZ)V

    :cond_2
    return-wide v0
.end method
