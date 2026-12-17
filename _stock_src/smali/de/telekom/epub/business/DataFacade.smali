.class public Lde/telekom/epub/business/DataFacade;
.super Ljava/lang/Object;
.source "DataFacade.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 111
    const-class v0, Lde/telekom/epub/business/DataFacade;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAdobeEncryptionInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)I
    .locals 5

    .line 2310
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 2311
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v3, :cond_1

    .line 2312
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lde/telekom/epub/ui/utils/EpubParser;->getAdobeEncryptionStatus(Ljava/io/File;)I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 2314
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 2315
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "hasAdobeDrm"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2316
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 2317
    invoke-virtual {p0, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setAdobeDrmStatus(I)V

    :cond_0
    move v1, v0

    :cond_1
    return v1
.end method

.method public static addComment(Lde/telekom/epub/business/beans/BeanComment;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 118
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->createContentValuesForBeanComment(Lde/telekom/epub/business/beans/BeanComment;)Landroid/content/ContentValues;

    move-result-object p0

    .line 119
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 120
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insertComment(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static addDeliverableToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 2234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2235
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2236
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static addDeliverablesToCollection(JLjava/util/List;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)V"
        }
    .end annotation

    const-wide/16 v0, -0x1

    cmp-long v2, p0, v0

    if-eqz v2, :cond_4

    if-eqz p2, :cond_4

    .line 134
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p3, :cond_0

    if-nez v0, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 137
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 138
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 139
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 141
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 142
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    if-eqz p3, :cond_2

    .line 145
    invoke-static {v3, p0, p1, v4, v5}, Lde/telekom/epub/business/DataFacade;->revertDeletedFlagForExistingDeliverableCollection(Landroid/database/sqlite/SQLiteDatabase;JJ)Z

    move-result v6

    xor-int/2addr v6, v2

    goto :goto_2

    :cond_2
    const/4 v6, 0x1

    :goto_2
    if-eqz v6, :cond_1

    .line 148
    new-instance v6, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    invoke-direct {v6, v4, v5, p0, p1}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;-><init>(JJ)V

    .line 149
    invoke-virtual {v6, v2}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setDirty(Z)V

    .line 150
    invoke-static {v6}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollectionDeliverable;)Landroid/content/ContentValues;

    move-result-object v4

    .line 151
    invoke-virtual {v0, v4}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableToCollection(Landroid/content/ContentValues;)J

    goto :goto_1

    .line 154
    :cond_3
    invoke-virtual {v0, p0, p1, v1}, Lde/telekom/epub/persistence/db/DbHelper;->updateLastModifiedOfCollection(JZ)I

    .line 155
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_3

    :catchall_0
    move-exception p0

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 158
    throw p0

    :cond_4
    :goto_3
    return-void
.end method

.method public static addDeliverablesToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 2205
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    const/4 p0, 0x0

    invoke-static {v0, v1, p1, p0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollection(JLjava/util/List;Z)V

    .line 2206
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v0, 0x1

    .line 2207
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFinishedReading(Z)V

    .line 2208
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 2209
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "isFinishedReading"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2210
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "##+finished+##"

    .line 2216
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    .line 2220
    new-instance v1, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    .line 2221
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    const-string/jumbo v0, "system"

    .line 2222
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    .line 2223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setLastModified(J)V

    .line 2224
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->createCollection(Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v3

    .line 2225
    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setPrimaryKey(J)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 2228
    :goto_1
    invoke-static {v1, p0}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V

    return v2
.end method

.method public static addDogearToDatabase(Lde/telekom/epub/business/beans/BeanDogear;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 207
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesForDogear(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/content/ContentValues;

    move-result-object p0

    .line 208
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 209
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insertDogear(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static clearSkotiRoomDatabases()V
    .locals 3

    .line 2456
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    .line 2457
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    move-result-object v1

    .line 2458
    invoke-interface {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao;->clearTable()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/business/-$$Lambda$DataFacade$awQKGjEkKeIz2GE0NbRjj92xUAc;

    invoke-direct {v2, v0}, Lde/telekom/epub/business/-$$Lambda$DataFacade$awQKGjEkKeIz2GE0NbRjj92xUAc;-><init>(Lde/telekom/epub/persistence/db/RoomDbHelper;)V

    .line 2459
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Maybe;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 2460
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 2461
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method public static createCollection(Lde/telekom/epub/business/beans/BeanCollections;)J
    .locals 2

    .line 220
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollections;)Landroid/content/ContentValues;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insertCollection(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static deleteAllAsterixEntries()V
    .locals 1

    .line 271
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAllAsterixEntries()V

    return-void
.end method

.method public static deleteAllExtracts()V
    .locals 3

    .line 1165
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectExtracts()Landroid/database/Cursor;

    move-result-object v0

    .line 1166
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 1167
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1168
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1169
    new-instance v2, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    invoke-direct {v2, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 1170
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    goto :goto_0

    .line 1172
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const-string v1, "extracts"

    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->clearTable(Ljava/lang/String;)V

    return-void
.end method

.method public static deleteAllLocalUserData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 231
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 232
    new-instance v1, Lde/telekom/epub/business/commands/CommandDeleteUserData;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/CommandDeleteUserData;-><init>()V

    const/4 v2, 0x1

    .line 233
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 234
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 235
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static deleteBookmarksBrowser(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;)V"
        }
    .end annotation

    .line 349
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 351
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 353
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 354
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_0

    .line 355
    invoke-virtual {v0, v2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Z

    goto :goto_0

    .line 358
    :cond_1
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 361
    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static deleteBookmarksBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Z
    .locals 1

    .line 343
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 344
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->deleteBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Z

    move-result p0

    return p0
.end method

.method public static deleteCloudDeliverablesLocally(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 4

    .line 1127
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1128
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1129
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1131
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectCloudContent()Landroid/database/Cursor;

    move-result-object v0

    .line 1132
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v2

    .line 1133
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1134
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1135
    new-instance v3, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;

    invoke-direct {v3, v2}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 1136
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    goto :goto_0

    .line 1138
    :cond_0
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1140
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    if-eqz p0, :cond_1

    .line 1143
    invoke-interface {p0}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 1140
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1141
    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 1

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    .line 248
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    :cond_0
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteCollections(Ljava/util/List;)V

    return-void
.end method

.method public static deleteCollections(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 261
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 262
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 263
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    .line 264
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 266
    :cond_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteCollections(Ljava/util/List;)V

    return-void
.end method

.method public static deleteCommentFromDb(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 4

    if-eqz p0, :cond_0

    .line 280
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    .line 282
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    .line 283
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteComment(J)I

    :cond_0
    return-void
.end method

.method public static deleteDeliverable(Ljava/util/List;ZLde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z",
            "Lde/telekom/epub/business/listener/BusinessServiceListener;",
            ")",
            "Lde/telekom/epub/business/BusinessCall;"
        }
    .end annotation

    .line 301
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Ljava/util/List;Z)V

    .line 302
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p0

    const/4 p1, 0x1

    .line 303
    invoke-virtual {p0, v0, p2, p1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 304
    invoke-virtual {p0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 305
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static deleteDictionaries(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;)V"
        }
    .end annotation

    .line 310
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 311
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 312
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 314
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    const-string v3, " from filesystem"

    if-eqz v2, :cond_1

    .line 315
    sget-object v2, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Successfully deleted dictionary "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 317
    :cond_1
    sget-object v2, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to delete dictionary "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 322
    :cond_2
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 324
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 326
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 327
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDictionaryId()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-nez v7, :cond_3

    .line 328
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDictionaryInfo(J)I

    goto :goto_1

    .line 330
    :cond_3
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "isLocal"

    const/4 v5, 0x0

    .line 331
    invoke-static {v5}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 332
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDictionaryInfo(JLandroid/content/ContentValues;)I

    goto :goto_1

    .line 335
    :cond_4
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 338
    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static deleteDogearsFromDb(Ljava/lang/String;J)V
    .locals 1

    .line 371
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 372
    invoke-virtual {v0, p0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDogears(Ljava/lang/String;J)I

    return-void
.end method

.method public static deleteEmptyCollections()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1151
    invoke-static {v0, v0, v1}, Lde/telekom/epub/business/DataFacade;->getCollections(ZZLde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object v0

    .line 1152
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanCollections;

    .line 1153
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverableCountOfCollection(J)I

    move-result v2

    if-nez v2, :cond_0

    .line 1156
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static deleteExtractPurchaseUrl(J)V
    .locals 1

    .line 382
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 383
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteExtractPurchaseUrl(J)I

    return-void
.end method

.method public static deletePendingReco(Ljava/lang/String;)V
    .locals 1

    .line 1349
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingDeliverableReco(Ljava/lang/String;)V

    return-void
.end method

.method public static doesBookmarkAlreadyExists(Ljava/lang/String;J)Z
    .locals 9

    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p0, v5, v0

    .line 195
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v5, p1

    .line 196
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    const-string v2, "bookmarkBrowser"

    const/4 v3, 0x0

    const-string/jumbo v4, "url=? AND _id!=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 198
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2

    .line 199
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-lez p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static getAllExtractDeliverableIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 392
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllExtractDeliverableIds()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static getApplicationUpdateInformation(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;
    .locals 2

    .line 409
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 410
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;Z)V

    const/4 p0, 0x1

    .line 412
    invoke-virtual {v0, v1, p1, p0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 413
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 414
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static getAuthor(J)Lde/telekom/epub/business/beans/BeanAuthor;
    .locals 4

    const/4 v0, 0x0

    const-wide/16 v1, -0x1

    cmp-long v3, p0, v1

    if-eqz v3, :cond_1

    .line 2255
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 2257
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v3

    const-string p0, "_id=?"

    .line 2258
    invoke-virtual {v1, v0, p0, v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthor([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 2259
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2260
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object p1

    move-object v0, p1

    .line 2262
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0
.end method

.method public static getAuthorsAll(Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 2244
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 2245
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllAuthors(Z)Landroid/database/Cursor;

    move-result-object p0

    .line 2246
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    .line 2247
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static getAuthorsByDeliverable(JJ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 428
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 429
    invoke-virtual {v0, p2, p3, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorsByDeliverableAndPublishingKey(JJ)Landroid/database/Cursor;

    move-result-object p0

    .line 430
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 431
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getBookmarksBrowser()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation

    .line 451
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 452
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectBookmarksBrowser()Landroid/database/Cursor;

    move-result-object v0

    .line 453
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->bookmarksBrowserFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 454
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public static getCollection(J)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 1

    .line 460
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 461
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 463
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 464
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 466
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 9

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v5, v1

    .line 479
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    const-string v2, "collections"

    const/4 v3, 0x0

    const-string v4, "collectionName like ?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 480
    invoke-virtual/range {v1 .. v8}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 483
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 485
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    .line 486
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-ne v3, v0, :cond_1

    goto :goto_0

    .line 492
    :cond_1
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v3

    if-nez v3, :cond_2

    :goto_0
    move-object v2, v1

    .line 496
    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 498
    :cond_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v2
.end method

.method public static getCollectionDownloadAbleContent(J)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 968
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 969
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getDownloadableDeliverablesInCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 970
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 971
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getCollectionFamily()Lde/telekom/epub/business/beans/BeanCollections;
    .locals 4

    const-string v0, "auto_family_collection"

    .line 2396
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    if-nez v1, :cond_0

    .line 2398
    new-instance v1, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    .line 2399
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    const-string v0, "collection"

    .line 2400
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    .line 2401
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanCollections;->setLastModified(J)V

    .line 2402
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->createCollection(Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanCollections;->setPrimaryKey(J)V

    :cond_0
    return-object v1
.end method

.method private static getCollectionItemsSynced(Landroid/database/sqlite/SQLiteDatabase;J)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollectionDeliverable;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/String;

    .line 1817
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v5, p2

    const/4 p1, 0x1

    const-string p2, "-1"

    aput-object p2, v5, p1

    const-string v2, "collectionDeliverables"

    const/4 v3, 0x0

    const-string v4, "fkeyCollectionId=? AND id!=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    .line 1819
    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1820
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 1821
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getCollectionUploadAbleContent(J)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 1016
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1017
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getUploadableDeliverablesInCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1018
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 1019
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getCollections(ZZLde/telekom/epub/utils/OrderBy;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lde/telekom/epub/utils/OrderBy;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 509
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 510
    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectCollectionsOverview(Lde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object v0

    .line 511
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 512
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 513
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 516
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v3, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanCollections;

    .line 517
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 519
    invoke-interface {v2, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-object v3, v4

    goto :goto_0

    .line 522
    :cond_1
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 524
    invoke-interface {v2, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-object v1, v4

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_0

    .line 527
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 528
    invoke-interface {v2, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 532
    :cond_3
    sget-object p1, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    if-ne p2, p1, :cond_4

    .line 533
    new-instance p1, Lde/telekom/epub/business/ComparatorCollection;

    invoke-direct {p1, p2}, Lde/telekom/epub/business/ComparatorCollection;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {v2, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_4
    const/4 p1, 0x0

    if-eqz v1, :cond_5

    .line 536
    invoke-interface {v2, p1, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_5
    if-nez p0, :cond_6

    if-eqz v3, :cond_6

    .line 539
    invoke-interface {v2, p1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_6
    return-object v2
.end method

.method public static getCommentByPrimaryKey(J)Lde/telekom/epub/business/beans/BeanComment;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 566
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v0, p1

    .line 567
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const-string v1, "_id = ?"

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectComments(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 569
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->commentListFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 570
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 571
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/beans/BeanComment;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 553
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 554
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const-string v1, "fkeyDeliverable = ? ORDER BY ?"

    .line 555
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectComments(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 556
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->commentListFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    .line 583
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 584
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverableWithPublishingType(J)Landroid/database/Cursor;

    move-result-object p0

    .line 586
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 587
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 589
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 605
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, "deliverableId =?"

    .line 606
    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 608
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 609
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 611
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v1, :cond_1

    .line 613
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_1
    return-object v1
.end method

.method public static getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 694
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, "contentPath=?"

    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 696
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 697
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 699
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private static getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;",
            "Lde/telekom/epub/utils/OrderBy;",
            "JIZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 717
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 718
    invoke-virtual {v0, p0, p1, p4, p5}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesByFilterType(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;IZ)Landroid/database/Cursor;

    move-result-object p0

    .line 719
    invoke-static {p0, p2, p3}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;J)Ljava/util/List;

    move-result-object p1

    .line 720
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverableBySkotiStableBookId(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 677
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string/jumbo v2, "skoti_stable_book_id =?"

    .line 678
    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 680
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 681
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 683
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v1, :cond_1

    .line 685
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_1
    return-object v1
.end method

.method public static getDeliverableByTransactionId(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 629
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string/jumbo v2, "transactionId =?"

    .line 630
    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 632
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 635
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v1, :cond_1

    .line 637
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_1
    return-object v1
.end method

.method public static getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 653
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string/jumbo v2, "uuid =?"

    .line 654
    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 656
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 657
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 659
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v1, :cond_1

    .line 661
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_1
    return-object v1
.end method

.method public static getDeliverableCountOfCollection(J)I
    .locals 1

    .line 727
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 728
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverableCountOfCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 729
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "countDeliverables"

    .line 730
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 732
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 735
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return p1
.end method

.method public static getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    .line 755
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 756
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    return-object p0
.end method

.method public static getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/utils/OrderBy;",
            "IZZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 891
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->getPkDeliverableOfLastReading(Z)J

    move-result-wide v6

    .line 893
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    .line 894
    invoke-static {p0, p0, v6, v7, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesSortedByAuthor(ZZJZ)Ljava/util/List;

    move-result-object p0

    .line 896
    sget-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->PRESS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    move-wide v2, v6

    move v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;

    move-result-object p1

    .line 899
    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 900
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    if-ne p0, v0, :cond_1

    .line 903
    sget-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->PRESS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    move-object v1, p0

    move-wide v2, v6

    move v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;

    move-result-object p0

    .line 905
    sget-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->BOOKS_AND_DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;

    move-result-object p1

    .line 908
    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    .line 910
    sget-object p3, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL_EXCEPT_SKOTI:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    goto :goto_0

    :cond_2
    sget-object p3, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    :goto_0
    move-object v0, p3

    move-object v1, p0

    move-wide v2, v6

    move v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;

    move-result-object p1

    .line 913
    sget-object p2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne p0, p2, :cond_3

    .line 914
    new-instance p0, Lde/telekom/epub/business/ComparatorDeliverable;

    sget-object p2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    invoke-direct {p0, p2}, Lde/telekom/epub/business/ComparatorDeliverable;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_3
    move-object p0, p1

    :goto_1
    return-object p0
.end method

.method public static getDeliverablesByAuthor(JILde/telekom/epub/utils/OrderBy;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lde/telekom/epub/utils/OrderBy;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-wide/16 v3, -0x2

    cmp-long v5, p0, v3

    if-nez v5, :cond_2

    if-ne p2, v1, :cond_0

    .line 819
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0, p3}, Lde/telekom/epub/persistence/db/DbHelper;->selectUploadableDocumentsWithoutAuthor(Lde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_0
    if-ne p2, v2, :cond_1

    const/4 v0, 0x1

    .line 822
    :cond_1
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0, v0, p3}, Lde/telekom/epub/persistence/db/DbHelper;->selectDocumentsWithoutAuthor(ZLde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_2
    if-ne p2, v1, :cond_3

    .line 826
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, p0, p1, p3}, Lde/telekom/epub/persistence/db/DbHelper;->selectUploadableAuthorDocuments(JLde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_3
    if-ne p2, v2, :cond_4

    const/4 v0, 0x1

    .line 829
    :cond_4
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, p0, p1, v0, p3}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesByAuthor(JZLde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    .line 832
    :goto_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 833
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverablesByAuthors(Ljava/util/List;ILde/telekom/epub/utils/OrderBy;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;I",
            "Lde/telekom/epub/utils/OrderBy;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 871
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectUploadableAuthorsDocuments(Ljava/util/List;Lde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 874
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p1, p0, v0, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesByAuthors(Ljava/util/List;ZLde/telekom/epub/utils/OrderBy;)Landroid/database/Cursor;

    move-result-object p0

    .line 876
    :goto_1
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 877
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ",
            "Lde/telekom/epub/utils/OrderBy;",
            "I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 943
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    move-wide v1, p0

    move v3, p2

    move-object v4, p3

    move v5, p4

    .line 944
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Landroid/database/Cursor;

    move-result-object p0

    .line 945
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 946
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 947
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq p3, p0, :cond_0

    sget-object p0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne p3, p0, :cond_1

    .line 948
    :cond_0
    new-instance p0, Lde/telekom/epub/business/ComparatorDeliverable;

    invoke-direct {p0, p3}, Lde/telekom/epub/business/ComparatorDeliverable;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1
    return-object p1
.end method

.method public static getDeliverablesForCollectionForSearch(JZLde/telekom/epub/utils/OrderBy;Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ",
            "Lde/telekom/epub/utils/OrderBy;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 1025
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v5, -0x1

    move-wide v1, p0

    move v3, p2

    move-object v4, p3

    .line 1026
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Landroid/database/Cursor;

    move-result-object p0

    .line 1027
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 1028
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 1029
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq p3, p0, :cond_0

    sget-object p0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne p3, p0, :cond_1

    .line 1030
    :cond_0
    new-instance p0, Lde/telekom/epub/business/ComparatorDeliverable;

    invoke-direct {p0, p3}, Lde/telekom/epub/business/ComparatorDeliverable;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1
    return-object p1
.end method

.method public static getDeliverablesForPublishing(JZ)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const-wide/16 v0, -0x1

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    .line 1038
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1040
    :cond_0
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->getPkDeliverableOfLastReading(Z)J

    move-result-wide v0

    .line 1041
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 1042
    invoke-virtual {p2, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesForPublishing(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1043
    invoke-static {p0, v0, v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;J)Ljava/util/List;

    move-result-object p1

    .line 1044
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverablesForPublishingInCollection(JJZZ)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJZZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const-wide/16 v0, -0x1

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    .line 1052
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1054
    :cond_0
    invoke-static {p5}, Lde/telekom/epub/business/DataFacade;->getPkDeliverableOfLastReading(Z)J

    move-result-wide v0

    .line 1055
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    move-wide v3, p0

    move-wide v5, p2

    move v7, p4

    .line 1056
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesForPublishingInCollection(JJZ)Landroid/database/Cursor;

    move-result-object p0

    .line 1058
    invoke-static {p0, v0, v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;J)Ljava/util/List;

    move-result-object p1

    .line 1059
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getDeliverablesInContentDirectory(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const-string v0, "/"

    .line 706
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 707
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "%"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    .line 708
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, "contentPathLIKE ?"

    invoke-virtual {p0, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 709
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    .line 710
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method private static getDeliverablesSortedByAuthor(ZZJZ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZJZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 1066
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1067
    invoke-virtual {v0, p0, p1, p4}, Lde/telekom/epub/persistence/db/DbHelper;->selectItemsSortedByAuthor(ZZZ)Landroid/database/Cursor;

    move-result-object p0

    .line 1068
    invoke-static {p0, p2, p3}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesAndAuthorsFromDirty(Landroid/database/Cursor;J)Ljava/util/List;

    move-result-object p1

    .line 1070
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 1071
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->removeGroupedEntries(Ljava/util/List;)V

    .line 1072
    new-instance p0, Lde/telekom/epub/business/ComparatorDeliverable;

    sget-object p2, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    invoke-direct {p0, p2}, Lde/telekom/epub/business/ComparatorDeliverable;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p1
.end method

.method public static getDictionaryConfiguration(J)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;
    .locals 1

    .line 1083
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDictionaryConfiguration(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1084
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->dictionaryConfigurationForm(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public static getDictionaryList(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 3

    .line 1090
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;-><init>()V

    .line 1091
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v1

    const/4 v2, 0x1

    .line 1092
    invoke-virtual {v1, v0, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1093
    invoke-virtual {v1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public static getDocumentSettingsPdf(J)Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;
    .locals 2

    .line 2171
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 2172
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDocumentsSettingsPdf(J)Landroid/database/Cursor;

    move-result-object v0

    .line 2173
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->documentSettingsPdfFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    move-result-object v1

    .line 2174
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 2175
    invoke-virtual {v1, p0, p1}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setfKeyDeliverable(J)V

    return-object v1
.end method

.method public static getDogearsByDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 1103
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1104
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "fkeyDeliverable=?"

    invoke-virtual {p1, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDogears([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 1105
    invoke-static {p0, p1}, Lde/telekom/epub/business/service/HelperCursorToBean;->dogearsListFrom(Landroid/content/Context;Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    .line 1106
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object p0
.end method

.method public static getDownloadableDeliverables()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 1116
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectDownloadableDeliverables()Landroid/database/Cursor;

    move-result-object v0

    .line 1117
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 1118
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public static getExtractPurchaseUrl(J)Ljava/lang/String;
    .locals 1

    .line 1182
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFamilyShareableDeliverablesFor(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    const-string v0, "isFamilyShareable=1"

    if-eqz p0, :cond_0

    .line 763
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " AND familyShareRelation NOT LIKE \'%:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":%\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 765
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 766
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 767
    :cond_1
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 768
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 770
    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharing;->isShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 771
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    .line 772
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 775
    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static getHomeScreenDeliverables(ZZ)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 788
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 789
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    if-nez v1, :cond_0

    const-wide/16 v2, -0x1

    goto :goto_0

    .line 794
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    .line 796
    :goto_0
    invoke-virtual {v0, v2, v3, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesForHomescreen(JZZ)Landroid/database/Cursor;

    move-result-object p0

    .line 797
    invoke-static {p0, v2, v3}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;J)Ljava/util/List;

    move-result-object p1

    .line 798
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v1, :cond_2

    .line 800
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 p0, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 801
    :goto_1
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrenReading(Z)V

    .line 802
    invoke-interface {p1, p0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_2
    return-object p1
.end method

.method public static getHomeScreenRecos(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    .line 1331
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "homescreen"

    .line 1332
    invoke-virtual {v0, p0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectContextRecommendations(ILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1333
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->recommendationsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getNumberOfAuthorDocuments(JI)I
    .locals 1

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 2269
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfUploadableAuthorDocuments(J)I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2272
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, p0, p1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfAuthorDocuments(JZ)I

    move-result p0

    return p0
.end method

.method public static getNumberOfAuthorsDocuments(Ljava/util/List;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;I)I"
        }
    .end annotation

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 2278
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p1, p0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfUploadableAuthorsDocuments(Ljava/util/List;)I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2281
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfAuthorsDocuments(Ljava/util/List;Z)I

    move-result p0

    return p0
.end method

.method public static getNumberOfDeliverables()I
    .locals 1

    .line 1200
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfDeliverables()I

    move-result v0

    return v0
.end method

.method public static getNumberOfDocumentsWithoutAuthor(I)I
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 2296
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfUploadableDocumentsWithoutAuthor()I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2299
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfDocumentsWithoutAuthor(Z)I

    move-result p0

    return p0
.end method

.method private static getNumberOfDocumentsWithoutAuthor(Z)I
    .locals 1

    .line 2291
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfDocumentsWithoutAuthorOfFinishedOrUnfinishedReadings(Z)I

    move-result p0

    return p0
.end method

.method public static getNumberOfDownloadableDeliverables()I
    .locals 1

    .line 1192
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfDownloadableDeliverables()I

    move-result v0

    return v0
.end method

.method public static getNumberOfUploadableDeliverables()I
    .locals 1

    .line 1209
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfUploadableDeliverables()I

    move-result v0

    return v0
.end method

.method public static getOfflineDictionaries()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    .line 1238
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v5, v1

    .line 1239
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    const-string v2, "dictionaryInfos"

    const/4 v3, 0x0

    const-string v4, "isLocal=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1241
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->dictionaryInfosFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static getOfflineEdata(J)Lde/telekom/epub/business/beans/BeanOfflineEdata;
    .locals 2

    .line 1247
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 1249
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v1, p1

    const/4 p0, 0x0

    const-string p1, "fkeyDeliverable=?"

    .line 1248
    invoke-virtual {v0, p0, p1, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectOfflineEdata([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1250
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->offlineEdataFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanOfflineEdata;

    move-result-object p0

    return-object p0
.end method

.method public static getOfflineEdataPrimaryKey(J)J
    .locals 4

    .line 1255
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const-string v1, "_id"

    .line 1256
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 1257
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v3, p1

    const-string p0, "fkeyDeliverable=?"

    .line 1256
    invoke-virtual {v0, v2, p0, v3}, Lde/telekom/epub/persistence/db/DbHelper;->selectOfflineEdata([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1259
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1260
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 1261
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    .line 1263
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-wide v0
.end method

.method private static getOldCollectionDeliverables(Lde/telekom/epub/business/beans/BeanCollections;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1740
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1741
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectCollectionDeliverablesFiltered()Landroid/database/Cursor;

    move-result-object v1

    .line 1742
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "collectionName"

    .line 1743
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v3, "fkeyDeliverableId"

    .line 1744
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 1746
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1747
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1748
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1750
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static getPkDeliverableOfLastReading(Z)J
    .locals 2

    .line 1269
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1270
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->selectPkDeliverableOfLastReading(Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getPkDeliverablesByCollection(J)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 741
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 742
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 743
    invoke-virtual {v1, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectPkDeliverablesByCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 744
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 746
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 747
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-nez p1, :cond_0

    .line 749
    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;
    .locals 1

    .line 1280
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1281
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectPublishingById(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1282
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1283
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->publishingFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1285
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getPublishingIdByPrimaryKey(J)Ljava/lang/String;
    .locals 9

    .line 1299
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const-string v8, "publishingId"

    .line 1300
    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v2

    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    .line 1302
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v4, p1

    const-string v1, "publishings"

    const-string v3, "_id=?"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 1303
    invoke-virtual/range {v0 .. v7}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1304
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1305
    invoke-interface {p0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 1307
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1310
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method private static getReceiverDeliverable(Lde/telekom/epub/business/models/familysharing/SharedItem;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 3

    .line 2435
    invoke-virtual {p0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getReceivers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 2436
    iget-object v1, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v2

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2437
    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getRecommendations(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    .line 1320
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1321
    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->selectRecommendations(I)Landroid/database/Cursor;

    move-result-object p0

    .line 1322
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->recommendationsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getRemoteString(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1366
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "SELECT * FROM "

    .line 1367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "remoteStrings"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " WHERE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v1, "stringKey"

    .line 1368
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->getStringValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "\' AND "

    .line 1369
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "languageCode"

    .line 1370
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "\';"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1371
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1373
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1

    const-string v1, ""

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "stringValue"

    .line 1374
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string p1, "\'"

    .line 1376
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1377
    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 1378
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1381
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public static getRemoteStringForCurrentLocale(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)Ljava/lang/String;
    .locals 5

    .line 1402
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    .line 1403
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getISO3Country()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1404
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1405
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1407
    :cond_0
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->getRemoteString(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1408
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1409
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    .line 1410
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->getRemoteString(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1412
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "en"

    const-string v3, ""

    invoke-static {v2, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1414
    invoke-static {v2, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    .line 1413
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->getRemoteString(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public static getResellerConfiguration(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 1427
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 1428
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v1

    const/4 v2, 0x1

    .line 1429
    invoke-virtual {v1, v0, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1430
    invoke-virtual {v1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1431
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static getResellersForDeliverable(J)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanHandshakeReseller;",
            ">;"
        }
    .end annotation

    .line 1436
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1437
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectResellersForDeliverableKey(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1438
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->handshakeResellersFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    .line 1439
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getShoppingMallRecos(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    .line 1343
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x1

    const-string/jumbo v2, "shopping_mall"

    .line 1344
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectContextRecommendations(ILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1345
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->recommendationsFromBook(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getSkotiDeliverables(Lde/telekom/epub/utils/OrderBy;IZ)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/utils/OrderBy;",
            "IZ)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 931
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->getPkDeliverableOfLastReading(Z)J

    move-result-wide v2

    .line 932
    sget-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->SKOTI_BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    move-object v1, p0

    move v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableByFilterOption(Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;Lde/telekom/epub/utils/OrderBy;JIZ)Ljava/util/List;

    move-result-object p1

    .line 934
    sget-object p2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne p0, p2, :cond_0

    .line 935
    new-instance p0, Lde/telekom/epub/business/ComparatorDeliverable;

    sget-object p2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    invoke-direct {p0, p2}, Lde/telekom/epub/business/ComparatorDeliverable;-><init>(Lde/telekom/epub/utils/OrderBy;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    return-object p1
.end method

.method public static getTocEntries(J)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 1454
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectToc(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1455
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string/jumbo p1, "toc"

    .line 1456
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    .line 1459
    :try_start_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object p1

    .line 1460
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1461
    new-instance p1, Ljava/io/ObjectInputStream;

    invoke-direct {p1, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1462
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;
    :try_end_0
    .catch Ljava/io/StreamCorruptedException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1463
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1464
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->close()V
    :try_end_1
    .catch Ljava/io/StreamCorruptedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1476
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    move-object v0, v2

    goto :goto_6

    :catch_0
    move-exception p1

    move-object v0, v2

    goto :goto_0

    :catch_1
    move-object v0, v2

    goto :goto_1

    :catch_2
    move-object v0, v2

    goto :goto_2

    :catch_3
    move-object v0, v2

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_5

    :catch_4
    move-exception p1

    .line 1472
    :goto_0
    :try_start_2
    sget-object v1, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Could not read TOC from database due to a IllegalStateException, this might happen if the size of the TOC is too big."

    invoke-static {v1, v2, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 1470
    :catch_5
    :goto_1
    sget-object p1, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not read TOC from database due to a ClassNotFoundException."

    invoke-static {p1, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1468
    :catch_6
    :goto_2
    sget-object p1, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not read TOC from database due to a IOException."

    invoke-static {p1, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1466
    :catch_7
    :goto_3
    sget-object p1, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not read TOC from database due to a StreamCorruptException."

    invoke-static {p1, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1476
    :goto_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_6

    :goto_5
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 1477
    throw p1

    .line 1480
    :cond_0
    :goto_6
    invoke-interface {p0}, Landroid/database/Cursor;->isClosed()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1481
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0
.end method

.method public static getUploadableDeliverables()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 1492
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectUploadableDeliverables()Landroid/database/Cursor;

    move-result-object v0

    .line 1493
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 1494
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public static hasAnyCollectionDownloadableContent()Z
    .locals 3

    .line 977
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 978
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectNumberOfDownloadableDeliverablesInAnyCollection()Landroid/database/Cursor;

    move-result-object v0

    .line 979
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 980
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x1

    .line 984
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return v2
.end method

.method public static hasAnyCollectionUploadableContent()Z
    .locals 3

    .line 990
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 991
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectNumberOfUploadableDeliverablesInAnyCollection()Landroid/database/Cursor;

    move-result-object v0

    .line 992
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 993
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x1

    .line 997
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return v2
.end method

.method public static hasAuthorDeliverablesOfFinishedOrUnfinishedReadings(JZ)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, -0x2

    cmp-long v4, p0, v2

    if-nez v4, :cond_1

    .line 845
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->getNumberOfDocumentsWithoutAuthor(Z)I

    move-result p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 847
    :cond_1
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v2, p0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfAuthorDocumentsFinishedOrUnfinished(JZ)I

    move-result p0

    if-lez p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public static hasAuthorDeliverablesOfFinishedReadings(Ljava/util/List;Z)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)Z"
        }
    .end annotation

    .line 858
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfAuthorsDocumentsFinishedOrUnfinished(Ljava/util/List;Z)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static hasCollectionDownloadAbleContent(J)Z
    .locals 1

    .line 955
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 956
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectNumberOfDownloadableDeliverablesInCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 957
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 958
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    if-lez p1, :cond_0

    const/4 v0, 0x1

    .line 962
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return v0
.end method

.method public static hasCollectionUploadAbleContent(J)Z
    .locals 1

    .line 1003
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1004
    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectNumberOfUploadableDeliverablesInCollection(J)Landroid/database/Cursor;

    move-result-object p0

    .line 1005
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1006
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    if-lez p1, :cond_0

    const/4 v0, 0x1

    .line 1010
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return v0
.end method

.method public static hasFinishedReadingItems()Z
    .locals 2

    .line 1216
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfFinishedOrUnfinishedReadingItems(Z)I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static hasFinishedReadingItemsInCollection(J)Z
    .locals 2

    .line 1227
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfFinishedOrUnfinishedReadingItemsInCollection(ZJ)I

    move-result p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static hasUnFinishedReadingItems()Z
    .locals 2

    .line 1223
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfFinishedOrUnfinishedReadingItems(Z)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static hasUnFinishedReadingItemsInCollection(J)Z
    .locals 2

    .line 1232
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getNumberOfFinishedOrUnfinishedReadingItemsInCollection(ZJ)I

    move-result p0

    if-lez p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static initializeApplication(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 1506
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandInitializeApplication;-><init>()V

    .line 1507
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v1

    const/4 v2, 0x1

    .line 1508
    invoke-virtual {v1, v0, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1509
    invoke-virtual {v1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1510
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static insertBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)J
    .locals 2

    .line 441
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Landroid/content/ContentValues;

    move-result-object p0

    .line 442
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insertBookmarkBrowser(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static insertNewCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)J
    .locals 2

    .line 1793
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "collectionName"

    .line 1794
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "category"

    const-string v1, "collection"

    .line 1795
    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1796
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "lastModified"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p1, "collections"

    const/4 p2, 0x0

    .line 1797
    invoke-virtual {p0, p1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static isDictionaryDownloadAvailable(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 1515
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDownloadDictionaries(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 1516
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1517
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return p1
.end method

.method static synthetic lambda$clearSkotiRoomDatabases$0(Lde/telekom/epub/persistence/db/RoomDbHelper;Ljava/lang/Integer;)Lio/reactivex/rxjava3/core/MaybeSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2459
    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;->clearTable()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$clearSkotiRoomDatabases$1(Ljava/lang/Integer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "room ->  reading journal & chapter info data were cleaned!"

    .line 2461
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static listContainsDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p0, :cond_1

    .line 2445
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 2446
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static markRecentBookInGroup(Ljava/util/List;II)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;II)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1537
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sub-int v1, p1, p2

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    move-wide v5, v2

    :goto_0
    if-ge v1, p1, :cond_2

    .line 1543
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1544
    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setNumberOfPublishingElements(I)V

    .line 1545
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v8

    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPurchaseDate()J

    move-result-wide v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    cmp-long v9, v5, v2

    if-nez v9, :cond_0

    goto :goto_1

    :cond_0
    cmp-long v9, v7, v5

    if-lez v9, :cond_1

    .line 1551
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    move v4, v1

    move-wide v5, v7

    goto :goto_2

    .line 1555
    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static markSyncedCollectionAsDeleted(Landroid/database/sqlite/SQLiteDatabase;J)V
    .locals 4

    .line 1785
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x1

    .line 1786
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "isDeleted"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    new-array v1, v1, [Ljava/lang/String;

    .line 1788
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "collections"

    const-string p2, "_id=?"

    .line 1789
    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public static recalculateCurrentPage(Ljava/lang/String;F)I
    .locals 10

    .line 2331
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_2

    .line 2332
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 2333
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v0, "pageCount"

    .line 2335
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v3, 0x1

    new-array v6, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p0, v6, v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v3, "deliverables"

    const-string/jumbo v5, "uuid=?"

    .line 2341
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 2342
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2343
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 2345
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    if-eq v0, v1, :cond_1

    int-to-float v0, v0

    mul-float p1, p1, v0

    .line 2350
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    move v1, p1

    .line 2353
    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_2
    return v1
.end method

.method private static recoverOldDeletedCollection(Lde/telekom/epub/business/beans/BeanCollections;)J
    .locals 5

    .line 1757
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollections;)Landroid/content/ContentValues;

    move-result-object v0

    const/4 v1, 0x0

    .line 1758
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isDeleted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1759
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastModified"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1760
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    .line 1761
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    return-wide v0
.end method

.method public static registerHardware(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 1571
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1572
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;-><init>()V

    const/4 v2, 0x1

    .line 1573
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1574
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1575
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static registerUser(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 1586
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1587
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetUserId;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;-><init>()V

    const/4 v2, 0x1

    .line 1588
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1589
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1590
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static removeDeliverablesFromCollection(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 1607
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 1608
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1609
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1611
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    .line 1612
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1613
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {v0, v2, v3, v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverableFromCollection(JJ)I

    goto :goto_0

    .line 1615
    :cond_0
    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverableCountOfCollection(J)I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 1616
    :goto_1
    invoke-virtual {v0, v2, v3, p0}, Lde/telekom/epub/persistence/db/DbHelper;->updateLastModifiedOfCollection(JZ)I

    .line 1617
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1619
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_2

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1620
    throw p0

    :cond_2
    :goto_2
    return-void
.end method

.method public static removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    const-string v0, "##+finished+##"

    .line 2192
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2194
    invoke-static {v0, p0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollection(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V

    .line 2195
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    .line 2196
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFinishedReading(Z)V

    .line 2197
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 2198
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "isFinishedReading"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2199
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static removeFamilySharedItemsMetadata()V
    .locals 1

    .line 2359
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->deleteFamilySharedItemsMetadata()V

    return-void
.end method

.method private static removeGroupedEntries(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 1638
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_3

    .line 1639
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1640
    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v6

    cmp-long v8, v2, v6

    if-nez v8, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    if-le v5, v0, :cond_2

    if-nez v1, :cond_1

    .line 1645
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1648
    :cond_1
    invoke-static {p0, v4, v5}, Lde/telekom/epub/business/DataFacade;->markRecentBookInGroup(Ljava/util/List;II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v5, 0x1

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    move-wide v2, v6

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_4

    .line 1654
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1655
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    :goto_2
    if-ltz v2, :cond_4

    .line 1656
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private static renameAlreadySyncedCollection(Landroid/database/sqlite/SQLiteDatabase;JLjava/lang/String;Ljava/util/List;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollectionDeliverable;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1695
    invoke-static/range {p0 .. p2}, Lde/telekom/epub/business/DataFacade;->markSyncedCollectionAsDeleted(Landroid/database/sqlite/SQLiteDatabase;J)V

    .line 1696
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long v5, v1, v3

    .line 1698
    invoke-static/range {p3 .. p3}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    .line 1699
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_0

    .line 1701
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1702
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->recoverOldDeletedCollection(Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v2

    .line 1703
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getOldCollectionDeliverables(Lde/telekom/epub/business/beans/BeanCollections;)Ljava/util/List;

    move-result-object v4

    move-wide/from16 v18, v2

    move-object v2, v4

    move-wide/from16 v3, v18

    goto :goto_0

    :cond_0
    move-object/from16 v3, p3

    .line 1705
    invoke-static {v0, v3, v5, v6}, Lde/telekom/epub/business/DataFacade;->insertNewCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)J

    move-result-wide v3

    :goto_0
    const-wide/16 v7, -0x1

    cmp-long v9, v3, v7

    if-eqz v9, :cond_3

    .line 1709
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    .line 1711
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getPrimaryKey()J

    move-result-wide v9

    .line 1712
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/String;

    const/4 v14, 0x0

    .line 1713
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v13, v14

    .line 1714
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "isDeleted"

    invoke-virtual {v11, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1715
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v14, "isDirty"

    invoke-virtual {v11, v14, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v9, "collectionDeliverables"

    const-string v15, "_id=?"

    .line 1716
    invoke-virtual {v0, v9, v11, v15, v13}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1720
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v11

    const-string v15, "fkeyCollectionId"

    if-nez v11, :cond_1

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyDeliverable()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1721
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "fkeyDeliverableId="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyDeliverable()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " AND "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1722
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "=1"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    .line 1724
    invoke-virtual {v0, v9, v10, v11}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1728
    :cond_1
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    .line 1729
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyDeliverable()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v11, "fkeyDeliverableId"

    invoke-virtual {v10, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1730
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1731
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v11, "modified"

    invoke-virtual {v10, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v8, 0x1

    .line 1732
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v10, v14, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v8, 0x0

    .line 1733
    invoke-virtual {v0, v9, v8, v10}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto/16 :goto_1

    :cond_2
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 1735
    invoke-static/range {v0 .. v6}, Lde/telekom/epub/business/DataFacade;->updateRenamedLocalCollectionDeliverables(Landroid/database/sqlite/SQLiteDatabase;JJJ)V

    :cond_3
    return-void
.end method

.method public static renameCollection(JLjava/lang/String;)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_2

    if-eqz p2, :cond_2

    .line 1668
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1671
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1672
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1674
    :try_start_0
    invoke-static {v0, p0, p1}, Lde/telekom/epub/business/DataFacade;->getCollectionItemsSynced(Landroid/database/sqlite/SQLiteDatabase;J)Ljava/util/List;

    move-result-object v1

    .line 1675
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1676
    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/DataFacade;->renameLocalCollection(JLjava/lang/String;)V

    goto :goto_0

    .line 1678
    :cond_1
    invoke-static {v0, p0, p1, p2, v1}, Lde/telekom/epub/business/DataFacade;->renameAlreadySyncedCollection(Landroid/database/sqlite/SQLiteDatabase;JLjava/lang/String;Ljava/util/List;)V

    .line 1680
    :goto_0
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1682
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1683
    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method private static renameLocalCollection(JLjava/lang/String;)V
    .locals 4

    .line 1806
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 1807
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "collectionName"

    .line 1808
    invoke-virtual {v2, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 1809
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v3, "isDeleted"

    invoke-virtual {v2, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1810
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "lastModified"

    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1811
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, v2, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    return-void
.end method

.method private static revertDeletedFlagForExistingDeliverableCollection(Landroid/database/sqlite/SQLiteDatabase;JJ)Z
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 172
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v0, p2

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    aput-object p1, v0, p3

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long/2addr v1, v3

    .line 174
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 175
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const-string v3, "isDeleted"

    invoke-virtual {p1, v3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 176
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const-string v3, "isDirty"

    invoke-virtual {p1, v3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 177
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    const-string v1, "modified"

    invoke-virtual {p1, v1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p4, "collectionDeliverables"

    const-string v1, "fkeyCollectionId=? AND fkeyDeliverableId=? AND isDeleted=1"

    .line 178
    invoke-virtual {p0, p4, p1, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p2, 0x1

    :cond_0
    return p2
.end method

.method public static saveDictionaryConfiguration(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)V
    .locals 2

    .line 1826
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1827
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->writeDictionaryConfiguration(Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 1828
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setPrimaryKey(J)V

    return-void
.end method

.method public static saveExtractPurchaseUrl(JLjava/lang/String;)V
    .locals 1

    .line 1841
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->insertExtractPurchaseUrl(JLjava/lang/String;)V

    return-void
.end method

.method public static searchMetaDataBy(Ljava/lang/String;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 2

    .line 1882
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1883
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSearchBy;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/business/commands/backend/CommandSearchBy;-><init>(Ljava/lang/String;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;)V

    const/4 p0, 0x1

    .line 1884
    invoke-virtual {v0, v1, p2, p0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1885
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1886
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static setFamilySharedItemsToCollection(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;)V"
        }
    .end annotation

    .line 2408
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getCollectionFamily()Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    .line 2409
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2410
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    .line 2411
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getCollectionFamily()Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    .line 2412
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    .line 2413
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 2414
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2416
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/models/familysharing/SharedItem;

    .line 2417
    invoke-virtual {v4}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getType()Lde/telekom/epub/business/models/familysharing/SharingType;

    move-result-object v5

    sget-object v6, Lde/telekom/epub/business/models/familysharing/SharingType;->Received:Lde/telekom/epub/business/models/familysharing/SharingType;

    if-ne v5, v6, :cond_0

    .line 2418
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getReceiverDeliverable(Lde/telekom/epub/business/models/familysharing/SharedItem;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2419
    invoke-static {v4, v1}, Lde/telekom/epub/business/DataFacade;->listContainsDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/util/List;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 2420
    new-instance v5, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v6

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v8

    invoke-direct {v5, v6, v7, v8, v9}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;-><init>(JJ)V

    const/4 v6, 0x0

    .line 2421
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setDirty(Z)V

    .line 2422
    invoke-static {v5}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollectionDeliverable;)Landroid/content/ContentValues;

    move-result-object v5

    .line 2423
    invoke-virtual {v2, v5}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableToCollection(Landroid/content/ContentValues;)J

    .line 2424
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2428
    :cond_1
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2430
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 2431
    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static storeDocumentsSettingsPdf(Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;)V
    .locals 6

    .line 2181
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;)Landroid/content/ContentValues;

    move-result-object v0

    .line 2182
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 2184
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    const-string v2, "documentSettingPdf"

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 2185
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setPrimaryKey(J)V

    goto :goto_0

    .line 2187
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0, v1, v2, v0}, Lde/telekom/epub/persistence/db/DbHelper;->updateDocumentSettingsPdf(JLandroid/content/ContentValues;)V

    :goto_0
    return-void
.end method

.method public static storeTocEntries(Ljava/util/List;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;J)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 1899
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1902
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1904
    :try_start_0
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1905
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 1906
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->close()V

    .line 1907
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 1908
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 1910
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "fkeyDeliverable"

    .line 1911
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo p1, "toc"

    .line 1912
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 1913
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertToc(Landroid/content/ContentValues;)J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1915
    :catch_0
    sget-object p0, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Could not save the TOC in database due to a IOException."

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static synchronizeAccountLessData(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 3

    .line 1921
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1924
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;-><init>()V

    .line 1925
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;->excludeAccountSpecificRequests()V

    const/4 v2, 0x1

    .line 1926
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1932
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public static synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 1

    const/4 v0, 0x1

    .line 1948
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    move-result-object p0

    return-object p0
.end method

.method public static synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;
    .locals 4

    .line 1975
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1978
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandUploadPendingAcsmFiles;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 1979
    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1981
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;

    invoke-direct {v1, v3}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;-><init>(Z)V

    .line 1982
    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1985
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;

    invoke-direct {v1, p1}, Lde/telekom/epub/business/commands/backend/CommandGetAllMetadata;-><init>(Z)V

    .line 1986
    invoke-virtual {v0, v1, p0, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1989
    new-instance p0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;

    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;-><init>()V

    .line 1990
    invoke-virtual {v0, p0, v2, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1993
    new-instance p0, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;

    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;-><init>()V

    .line 1994
    invoke-virtual {v0, p0, v2, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1997
    new-instance p0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;

    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;-><init>()V

    .line 1998
    invoke-virtual {v0, p0, v2, v3}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 2000
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 2003
    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->syncJournalData()V

    .line 2006
    invoke-static {}, Lde/telekom/epub/tracking/MetricsHelper;->sendMetrics()V

    .line 2008
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static synchronizeMetadataMinimal(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 1953
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 1954
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Z)V

    .line 1955
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 1956
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 1957
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static synchronizeOnWakeUpNotDeleteToken(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 2

    .line 2018
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 2019
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    const/4 p0, 0x1

    .line 2020
    invoke-virtual {v0, v1, p1, p0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 2021
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public static updateBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 4

    .line 2164
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Landroid/content/ContentValues;

    move-result-object v0

    const-string v1, "_id"

    .line 2165
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 2166
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateBookmarkBrowser(Landroid/content/ContentValues;J)V

    return-void
.end method

.method public static updateComment(Lde/telekom/epub/business/beans/BeanComment;)I
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2029
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->createContentValuesForBeanComment(Lde/telekom/epub/business/beans/BeanComment;)Landroid/content/ContentValues;

    move-result-object v0

    .line 2030
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 2031
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateComment(Landroid/content/ContentValues;J)I

    move-result p0

    return p0
.end method

.method public static updateDeliverableContentPath(JLjava/lang/String;)Z
    .locals 2

    .line 2036
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "contentPath"

    .line 2037
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2038
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static updateDeliverableShowEpub3Warning(JI)Z
    .locals 2

    .line 2043
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2044
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string/jumbo v1, "showEpub3Warning"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2045
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, v0, p0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static updateDictionariesCheck(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V
    .locals 1

    .line 2051
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V

    .line 2053
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p0

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 2054
    invoke-virtual {p0, v0, p1, p2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 2055
    invoke-virtual {p0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public static updateDogear(Lde/telekom/epub/business/beans/BeanDogear;)I
    .locals 5

    if-eqz p0, :cond_1

    .line 2066
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getPrimaryKey()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    .line 2069
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesForDogear(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/content/ContentValues;

    move-result-object v0

    .line 2070
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getPrimaryKey()J

    move-result-wide v1

    .line 2071
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    .line 2072
    invoke-virtual {p0, v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDogear(Landroid/content/ContentValues;J)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method public static updateFamilySharedItemsMetadata(Ljava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;)V"
        }
    .end annotation

    .line 2363
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/models/familysharing/SharedItem;

    .line 2364
    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 2365
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 2366
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 2367
    sget-object v4, Lde/telekom/epub/business/models/familysharing/SharingType;->Shared:Lde/telekom/epub/business/models/familysharing/SharingType;

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getType()Lde/telekom/epub/business/models/familysharing/SharingType;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    const-string v8, "%s=%s"

    const/4 v9, 0x0

    if-ne v4, v5, :cond_0

    const-string v4, ":"

    .line 2368
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2369
    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getReceivers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lde/telekom/epub/business/models/familysharing/MemberData;

    new-array v11, v7, [Ljava/lang/Object;

    .line 2370
    iget-object v12, v10, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    aput-object v12, v11, v9

    invoke-virtual {v10}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v11, v6

    invoke-static {v8, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2371
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    new-array v4, v7, [Ljava/lang/Object;

    .line 2374
    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v5

    iget-object v5, v5, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    aput-object v5, v4, v9

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v8, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2376
    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "familyShareRelation"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_3

    .line 2378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Presumably shared deliverable was not found in the Database!"

    .line 2379
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\tInventoryUuid: "

    .line 2380
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\tType: "

    .line 2381
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getType()Lde/telekom/epub/business/models/familysharing/SharingType;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/models/familysharing/SharingType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\tSharer id/name: "

    .line 2382
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v2

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    .line 2383
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v3

    iget-object v3, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2384
    invoke-virtual {v0}, Lde/telekom/epub/business/models/familysharing/SharedItem;->getReceivers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/models/familysharing/MemberData;

    const-string v4, "\n\tReceiver id/name: "

    .line 2385
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2386
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2388
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v9, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2390
    :cond_3
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method public static updateInfoForDownloadedDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 2087
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Landroid/content/ContentValues;

    move-result-object p1

    goto :goto_0

    .line 2089
    :cond_0
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    const/4 v0, 0x1

    .line 2090
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "isLocal"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2092
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/persistence/db/DbHelper;->updateDictionaryInfo(JLandroid/content/ContentValues;)I

    return-void
.end method

.method private static updateRenamedLocalCollectionDeliverables(Landroid/database/sqlite/SQLiteDatabase;JJJ)V
    .locals 9

    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/String;

    .line 1767
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v5, p2

    const-string p1, "-1"

    const/4 v0, 0x1

    aput-object p1, v5, v0

    const-string v2, "collectionDeliverables"

    const/4 v3, 0x0

    const-string v4, "fkeyCollectionId=? AND id=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    .line 1769
    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 1770
    invoke-static {p1}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 1771
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 1774
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    .line 1775
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getPrimaryKey()J

    move-result-wide v1

    .line 1776
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    new-array v4, v0, [Ljava/lang/String;

    .line 1777
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, p2

    .line 1778
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyCollectionId"

    invoke-virtual {v3, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1779
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "modified"

    invoke-virtual {v3, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "collectionDeliverables"

    const-string v2, "_id=?"

    .line 1780
    invoke-virtual {p0, v1, v3, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static updateTitleOfNotesDeliverable(Ljava/lang/String;)V
    .locals 12

    .line 2105
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v8

    const-string v9, "_id"

    const-string v10, "fkeyPublishing"

    .line 2106
    filled-new-array {v9, v10}, [Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x1

    new-array v4, v11, [Ljava/lang/String;

    .line 2108
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v4, v1

    const-string v1, "deliverables"

    const-string v3, "contentPath=?"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v8

    .line 2109
    invoke-virtual/range {v0 .. v7}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2111
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-ne v1, v11, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2112
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 2113
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v1, v5

    if-eqz v7, :cond_0

    .line 2115
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    const-string/jumbo v6, "title"

    .line 2116
    invoke-virtual {v5, v6, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2117
    invoke-virtual {v8, v5, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p0

    if-lez p0, :cond_0

    .line 2118
    invoke-virtual {v8, v5, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updatePublishing(Landroid/content/ContentValues;J)I

    .line 2122
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method public static useTimeFromServerAsSystemSetting()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 2132
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;-><init>()V

    .line 2133
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->executeCommand()Ljava/lang/Void;

    return-void
.end method

.method public static writeLocalizedRemoteString(Ljava/util/Locale;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)V
    .locals 3

    .line 2146
    sget-object v0, Lde/telekom/epub/business/DataFacade;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "writeLocalizedRemoteString("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2147
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2148
    invoke-virtual {p0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    .line 2149
    invoke-virtual {p0}, Ljava/util/Locale;->getISO3Country()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2150
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2153
    :cond_0
    new-instance p0, Landroid/content/ContentValues;

    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "languageCode"

    .line 2154
    invoke-virtual {p0, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2155
    invoke-virtual {p1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->getStringValue()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "stringKey"

    invoke-virtual {p0, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p1, "stringValue"

    .line 2156
    invoke-virtual {p0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2157
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const-string p2, "remoteStrings"

    invoke-virtual {p1, p2, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    :cond_1
    return-void
.end method
