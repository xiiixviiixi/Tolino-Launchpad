.class public Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;
.super Ljava/lang/Object;
.source "CommandHandleDeliverablesWithRemovedContent.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final UNIQUE_IDENTIFIER:Ljava/lang/String;


# instance fields
.field dbHelper:Lde/telekom/epub/persistence/db/DbHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    return-void
.end method

.method private getAllDeliverablesWithContentPath()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const-string v0, "_id"

    const-string v1, "contentPath"

    .line 81
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    .line 87
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    const-string v3, "deliverables"

    const-string v5, "hidden= 0 AND contentPath NOT NULL AND contentPath IS NOT \"\" "

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 89
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 90
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private getOfflineEdataDeliverabelsFromDb()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 96
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectOfflineEdataDeliverables()Landroid/database/Cursor;

    move-result-object v0

    .line 98
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 99
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private isContentPathSetWithoutContent(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 114
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private resetContentPath(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 120
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "contentPath"

    const-string v2, ""

    .line 121
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    return-void
.end method

.method private storePathOfRemovedContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 132
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    .line 135
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "externalContentPath"

    .line 136
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "fkeyDeliverable"

    invoke-virtual {v1, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 138
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "removedOnDate"

    invoke-virtual {v1, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 139
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const-string v0, "contentPathsToRemovedSdcards"

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    return-void
.end method

.method private updateOfflineEdataDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 151
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 152
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->storePathOfRemovedContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 153
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const/4 v2, 0x1

    .line 154
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "hidden"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "contentPath"

    const-string v3, ""

    .line 155
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 158
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "contentRemovalDate"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 160
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateOfflineEdata(Landroid/content/ContentValues;J)I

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

    .line 56
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 59
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->getOfflineEdataDeliverabelsFromDb()Ljava/util/List;

    move-result-object v1

    .line 60
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 61
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->isContentPathSetWithoutContent(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 62
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->updateOfflineEdataDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 66
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->getAllDeliverablesWithContentPath()Ljava/util/List;

    move-result-object v1

    .line 67
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 68
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->isContentPathSetWithoutContent(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 69
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->storePathOfRemovedContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 70
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->resetContentPath(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_1

    .line 73
    :cond_3
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 76
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 109
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-object v0
.end method
