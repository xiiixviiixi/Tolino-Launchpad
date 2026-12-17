.class public Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;
.super Ljava/lang/Object;
.source "CommandCleanUpLocalUserContent.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final UNIQUE_IDENTIFIER:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getUnusedOfflineEdataDeliverabelsFromDb()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectUnusedOfflineEdataDeliverables()Landroid/database/Cursor;

    move-result-object v0

    .line 65
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->edataDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 66
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private removeOldContentPathsOfRemovedSdcards()V
    .locals 4

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide v2, 0x3ae6bc400L

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 77
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v2, "contentPathsToRemovedSdcards"

    const-string v3, "removedOnDate< ?"

    .line 79
    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;->getUnusedOfflineEdataDeliverabelsFromDb()Ljava/util/List;

    move-result-object v0

    .line 43
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 44
    new-instance v2, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 46
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    goto :goto_0

    .line 49
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;->removeOldContentPathsOfRemovedSdcards()V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 58
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-object v0
.end method
