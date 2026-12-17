.class public Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;
.super Ljava/lang/Object;
.source "CommandPutSyncAll.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private final REQUEST_RETRIES_MAX:I

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private isDeleteToken:Z

.field private requestRetryCounter:I

.field private syncOnWakeUp:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 70
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->REQUEST_RETRIES_MAX:I

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->requestRetryCounter:I

    const/4 v1, 0x0

    .line 73
    iput-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    .line 74
    iput-boolean v2, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->isDeleteToken:Z

    .line 75
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    .line 78
    iput-boolean v2, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->isDeleteToken:Z

    .line 79
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    .line 80
    iput-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
    .locals 2

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 70
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->REQUEST_RETRIES_MAX:I

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->requestRetryCounter:I

    const/4 v1, 0x0

    .line 73
    iput-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x1

    .line 74
    iput-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->isDeleteToken:Z

    .line 75
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    .line 90
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 91
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->isDeleteToken:Z

    .line 92
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    return-void
.end method

.method private addBookmarkForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 13

    const-string v0, "uuid"

    .line 388
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v10, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v10, v2

    .line 393
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v0, p1, v2

    .line 394
    invoke-virtual {p2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "addBookmark - Deliverable uuid = %s, bookmark: %s!"

    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v3, "deliverables"

    const-string v5, "uuid=?"

    move-object v2, p1

    move-object v6, v10

    .line 397
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 398
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "bookmarkPosition"

    .line 400
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_5

    .line 402
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "uuid=?"

    const-string v6, "deliverables"

    if-eqz v3, :cond_4

    .line 403
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v3, "lastReadingDate"

    .line 408
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v4, :cond_5

    .line 410
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 411
    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    const-string v3, "progress"

    cmp-long v9, v11, v7

    if-ltz v9, :cond_3

    const-string v1, "currentPage"

    .line 415
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2

    .line 417
    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->getAsFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-static {v0, v3}, Lde/telekom/epub/business/DataFacade;->recalculateCurrentPage(Ljava/lang/String;F)I

    move-result v0

    if-eq v0, v4, :cond_2

    .line 419
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 422
    :cond_2
    invoke-virtual {p1, v6, p2, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_1

    .line 425
    :cond_3
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "bookmarkId"

    .line 426
    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v7, "bookmarkRevision"

    .line 427
    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, v7, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "bookmark_dirty"

    invoke-virtual {v4, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 431
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->recalculateProgress(Ljava/lang/String;)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v4, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 432
    invoke-virtual {p1, v6, v4, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_1

    .line 405
    :cond_4
    :goto_0
    invoke-virtual {p1, v6, p2, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 438
    :cond_5
    :goto_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private addBookmarks(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 367
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    if-eqz p3, :cond_0

    .line 369
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addBookmarkForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_0
    const-string v1, "uuid"

    .line 371
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentPage"

    .line 372
    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, "progress"

    .line 373
    invoke-virtual {v0, v3}, Landroid/content/ContentValues;->getAsFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-static {v1, v3}, Lde/telekom/epub/business/DataFacade;->recalculateCurrentPage(Ljava/lang/String;F)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 375
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_1
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "deliverables"

    const-string v3, "uuid=?"

    .line 381
    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    return-void
.end method

.method private addCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 686
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "transientId"

    .line 687
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 688
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 690
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "uuid"

    .line 691
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "deliverableId"

    .line 692
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "collectionName"

    .line 693
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "category"

    .line 694
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "collectionDeliverables"

    const-string v3, "_id=?"

    .line 700
    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 702
    :cond_0
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertNewCollectionDeliverable(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private addCommentForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 11

    const-string v0, "transientId"

    .line 296
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v0, "deliverableId"

    .line 297
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "uuid"

    .line 298
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "rmsdkPosition"

    .line 299
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "endPosition"

    .line 300
    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    new-array v8, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v1, v8, v4

    const/4 v9, 0x1

    aput-object v0, v8, v9

    const/4 v5, 0x2

    aput-object v2, v8, v5

    const/4 v2, 0x3

    aput-object v3, v8, v2

    .line 310
    invoke-static {v1}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-static {v0}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "comment"

    const-string v10, " (uuid=? OR deliverableId=?) AND rmsdkPosition=? AND endPosition=?"

    move-object v0, p1

    move-object v3, v10

    move-object v4, v8

    .line 314
    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 315
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "markerComment"

    .line 317
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    .line 319
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 320
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "comment"

    if-nez v2, :cond_1

    if-nez v1, :cond_1

    .line 323
    invoke-virtual {p1, v4, p2, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    .line 325
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 327
    invoke-virtual {p1, v4, p2, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const-string v1, "lastEdited"

    .line 329
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_5

    .line 331
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 332
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v1, v5, v2

    if-ltz v1, :cond_3

    .line 334
    invoke-virtual {p1, v4, p2, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 336
    :cond_3
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "revision"

    .line 337
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "id"

    .line 338
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 339
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "dirty"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 340
    invoke-virtual {p1, v4, v1, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 347
    :cond_4
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertComment(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    .line 349
    :cond_5
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-void

    :cond_6
    :goto_1
    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    aput-object v0, v2, v9

    .line 311
    invoke-virtual {p2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v5

    const-string v0, "addComment - Deliverable uuid = %s, deliverableId = %s, comment: %s!"

    invoke-static {v0, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private addComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 274
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    if-eqz p3, :cond_0

    .line 276
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addCommentForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_0
    const-string v1, "transientId"

    .line 278
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 280
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "comment"

    const-string v3, "_id=?"

    .line 286
    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 288
    :cond_1
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertComment(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 1025
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1026
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 1028
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private addDogearForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 13

    const-string v0, "uuid"

    .line 482
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "deliverableId"

    .line 483
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "position"

    .line 485
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v12, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v12, v4

    const/4 v5, 0x1

    aput-object v1, v12, v5

    const/4 v6, 0x2

    aput-object v2, v12, v6

    .line 492
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v1}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v5, "dogear"

    const-string v0, " (uuid=? OR deliverableId=?) AND position=?"

    move-object v4, p1

    move-object v7, v0

    move-object v8, v12

    .line 496
    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 497
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "dogear"

    .line 498
    invoke-virtual {p1, v2, p2, v0, v12}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 500
    :cond_1
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertDogear(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    .line 502
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-void

    :cond_2
    :goto_1
    new-array p1, v3, [Ljava/lang/Object;

    aput-object v0, p1, v4

    aput-object v1, p1, v5

    .line 493
    invoke-virtual {p2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v6

    const-string p2, "addDogear - Deliverable uuid = %s, deliverableId = %s, dogear: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private addDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 455
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "transientId"

    .line 459
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 461
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "dogear"

    const-string v3, "_id=?"

    .line 467
    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 470
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addDogearForInitialSync(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    .line 472
    :cond_1
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertDogear(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private deleteCollectionIfNotIntendedEmpty(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 4

    if-eqz p2, :cond_1

    .line 839
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->isIntentionalEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 840
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    .line 841
    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->selectDeliverableCountOfCollection(Landroid/database/sqlite/SQLiteDatabase;J)Landroid/database/Cursor;

    move-result-object p2

    .line 842
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "countDeliverables"

    .line 843
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 845
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 848
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "collections"

    const-string v1, "_id=?"

    .line 850
    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 854
    :cond_0
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    :cond_1
    return-void
.end method

.method private deleteUnusedCollection(Landroid/database/sqlite/SQLiteDatabase;J)V
    .locals 2

    .line 826
    invoke-static {p2, p3}, Lde/telekom/epub/business/DataFacade;->getDeliverableCountOfCollection(J)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 827
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, v1

    const-string p2, "collections"

    const-string p3, "_id=? AND isIntentionalEmpty=0"

    .line 829
    invoke-virtual {p1, p2, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private executeBackendCall()V
    .locals 4

    .line 121
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 122
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getBookshelfRevision()Ljava/lang/String;

    move-result-object v2

    .line 123
    invoke-static {v2}, Lde/telekom/epub/business/parser/JsonBuilder;->createSynchronizationJson(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    move-result-object v2

    .line 124
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->performSyncOperations(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    .line 125
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$BjuqgEscUcJ-9t0CitqGwwGMoE8;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$BjuqgEscUcJ-9t0CitqGwwGMoE8;-><init>(J)V

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$NMn469sEJynEQB5pcPWTwY5iNMY;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$NMn469sEJynEQB5pcPWTwY5iNMY;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;)V

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$z4e4xt_GkF62TMvQ-Xy4w0vyzZA;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$z4e4xt_GkF62TMvQ-Xy4w0vyzZA;

    .line 126
    invoke-virtual {v2, v3, v0, v1}, Lio/reactivex/rxjava3/core/Flowable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method private handleSyncOp(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;)Lio/reactivex/rxjava3/core/Flowable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ")",
            "Lio/reactivex/rxjava3/core/Flowable<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ">;"
        }
    .end annotation

    .line 163
    invoke-static {p1}, Lio/reactivex/rxjava3/core/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$JWCiC5a7yBs90RGqYcjnwyf-ieU;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$JWCiC5a7yBs90RGqYcjnwyf-ieU;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;)V

    .line 164
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Flowable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    return-object p1
.end method

.method private handleSyncProblems(Ljava/lang/Throwable;)V
    .locals 3

    .line 149
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 151
    instance-of v2, p1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    if-nez v2, :cond_0

    instance-of v2, p1, Lde/telekom/epub/business/exceptions/BackendHttpException;

    if-nez v2, :cond_0

    instance-of p1, p1, Lde/telekom/epub/business/exceptions/BackendServerException;

    if-eqz p1, :cond_1

    .line 152
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->getJsonArrayPatches()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    new-instance v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$dx-VWTG0-ZCX8eF9VDOJZLF-aSE;

    invoke-direct {v2, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$dx-VWTG0-ZCX8eF9VDOJZLF-aSE;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;)V

    .line 153
    invoke-virtual {p1, v2}, Lio/reactivex/rxjava3/core/Flowable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    .line 154
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {p1, v2}, Lio/reactivex/rxjava3/core/Flowable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    new-instance v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$WAitEBZDf8F5GbYeRJOts7DjalQ;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$WAitEBZDf8F5GbYeRJOts7DjalQ;-><init>(J)V

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 155
    invoke-virtual {p1, v2, v0}, Lio/reactivex/rxjava3/core/Flowable;->blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V

    :cond_1
    return-void
.end method

.method private insertComment(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 7

    const-string v0, "deliverableId"

    .line 620
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 621
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v0

    const-string v2, "uuid"

    .line 622
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 623
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lde/telekom/epub/persistence/db/DbHelper;->getPkUuid(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    move-wide v0, v2

    :cond_0
    cmp-long v2, v0, v4

    if-eqz v2, :cond_1

    .line 626
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "fkeyDeliverable"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v0, 0x0

    const-string v1, "comment"

    .line 627
    invoke-virtual {p1, v1, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    :cond_1
    return-void
.end method

.method private insertDogear(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 7

    const-string v0, "deliverableId"

    .line 511
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 512
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v0

    const-string v2, "uuid"

    .line 513
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 514
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lde/telekom/epub/persistence/db/DbHelper;->getPkUuid(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    move-wide v0, v2

    :cond_0
    cmp-long v2, v0, v4

    if-eqz v2, :cond_1

    .line 517
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "fkeyDeliverable"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v0, 0x0

    const-string v1, "dogear"

    .line 518
    invoke-virtual {p1, v1, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    :cond_1
    return-void
.end method

.method private insertNewCollectionDeliverable(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V
    .locals 12

    const-string v0, "uuid"

    .line 898
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_0

    .line 899
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 900
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 901
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->getPkUuid(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    move-wide v0, v2

    :goto_0
    const-string v4, "deliverableId"

    .line 903
    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 904
    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 905
    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 906
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    invoke-virtual {v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_1

    :cond_1
    move-wide v4, v2

    :goto_1
    cmp-long v6, v0, v2

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    move-wide v0, v4

    :goto_2
    cmp-long v4, v0, v2

    if-eqz v4, :cond_5

    const-string v4, "collectionName"

    .line 910
    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 911
    invoke-static {v5}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v6

    const-string v7, "category"

    if-eqz v6, :cond_3

    .line 913
    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 915
    invoke-direct {p0, p1, p2, v6}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->updateCollectionIfNecessary(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v8

    goto :goto_3

    .line 917
    :cond_3
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 918
    invoke-virtual {v6, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 920
    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 922
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v10

    add-long/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v9, "lastModified"

    invoke-virtual {v6, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v8, "collections"

    const-string v9, "null"

    .line 923
    invoke-virtual {p1, v8, v9, v6}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v8

    :goto_3
    cmp-long v6, v8, v2

    if-eqz v6, :cond_5

    .line 926
    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 927
    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 929
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "fkeyCollectionId"

    invoke-virtual {p2, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 930
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "fkeyUuid"

    invoke-virtual {p2, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 931
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "fkeyDeliverableId"

    invoke-virtual {p2, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v2, 0x0

    const-string v3, "collectionDeliverables"

    .line 932
    invoke-virtual {p1, v3, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    const-string v2, "##+finished+##"

    .line 935
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 936
    invoke-virtual {p2}, Landroid/content/ContentValues;->clear()V

    const/4 v2, 0x1

    .line 937
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "isFinishedReading"

    invoke-virtual {p2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 939
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "deliverables"

    const-string v1, "_id=?"

    .line 941
    invoke-virtual {p1, v0, p2, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_5
    return-void
.end method

.method public static synthetic lambda$NMn469sEJynEQB5pcPWTwY5iNMY(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->handleSyncProblems(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$dx-VWTG0-ZCX8eF9VDOJZLF-aSE(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;)Lio/reactivex/rxjava3/core/Flowable;
    .locals 0

    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->handleSyncOp(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$executeBackendCall$0(JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 127
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getPatches()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v1, v0, [Ljava/lang/Object;

    .line 128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr v2, p0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v1, p1

    const-string p0, "benchmark -> all SyncOperations = %d sec"

    invoke-static {p0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p0, v0, [Ljava/lang/Object;

    .line 129
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getPatches()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p0, p1

    const-string p1, "#%d patches synced"

    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMetadataSyncFinished()Z

    move-result p0

    if-nez p0, :cond_1

    .line 132
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setMetadataSyncFinished(Z)V

    .line 133
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p0

    new-instance p1, Lde/telekom/epub/utils/RxBus$EventMetadataSynced;

    invoke-direct {p1}, Lde/telekom/epub/utils/RxBus$EventMetadataSynced;-><init>()V

    .line 134
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$executeBackendCall$1()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "reading-metadata items -> checked!"

    .line 137
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleSyncProblems$2(JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string p2, "Handle sync problems, sync response: %s"

    .line 156
    invoke-static {p2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p2, v0, [Ljava/lang/Object;

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, p2, v2

    const-string p0, "benchmark -> handleSyncProblems = %d sec"

    invoke-static {p0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$performSyncOperations$4(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/Boolean;)Lorg/reactivestreams/Publisher;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 177
    invoke-static {p0}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->syncMetadata(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$performSyncOperations$5(Lretrofit2/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 180
    invoke-virtual {p0}, Lretrofit2/Response;->raw()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    invoke-static {v0, p0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$performSyncOperations$6(Lretrofit2/Response;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    const/4 v0, 0x0

    const/16 v1, 0xcc

    if-eq p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "no sync changes on server"

    .line 185
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return p0
.end method

.method private markAllBookmarksDirty(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4

    .line 603
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x1

    .line 604
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bookmark_dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "deliverables"

    const-string v2, "bookmarkPosition IS NOT NULL"

    const/4 v3, 0x0

    .line 605
    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private markAllCommentsDirty(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 609
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x1

    .line 610
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "comment"

    const/4 v2, 0x0

    .line 611
    invoke-virtual {p1, v1, v0, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private markAllDogearsDirty(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 596
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x1

    .line 597
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "dogear"

    const/4 v2, 0x0

    .line 598
    invoke-virtual {p1, v1, v0, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private parseSync(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/String;)Lde/telekom/epub/business/parser/SyncInfoContentValues;
    .locals 2

    .line 223
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    invoke-static {v0, v1, p1, p2}, Lde/telekom/epub/business/parser/JsonParser;->parseSyncInfo(Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/String;)Lde/telekom/epub/business/parser/SyncInfoContentValues;

    move-result-object p1

    return-object p1
.end method

.method private performSyncOperations(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ")",
            "Lio/reactivex/rxjava3/core/Flowable<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ">;"
        }
    .end annotation

    .line 174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 175
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lio/reactivex/rxjava3/core/BackpressureStrategy;->BUFFER:Lio/reactivex/rxjava3/core/BackpressureStrategy;

    .line 176
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->toFlowable(Lio/reactivex/rxjava3/core/BackpressureStrategy;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$Zkn9EPkI-D4dPgfBB_LJrN8KeT8;

    invoke-direct {v3, p1}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$Zkn9EPkI-D4dPgfBB_LJrN8KeT8;-><init>(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V

    .line 177
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;

    .line 178
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;

    .line 182
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$RAx4QeZPM0tAG_GO34G_rka_tTM;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$RAx4QeZPM0tAG_GO34G_rka_tTM;

    .line 189
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;

    invoke-direct {v3, p0, v0, v1, p1}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V

    .line 190
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Flowable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$5scFiGHLro17eNOYUm1gf2XOOuQ;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$5scFiGHLro17eNOYUm1gf2XOOuQ;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;)V

    .line 205
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Flowable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    return-object p1
.end method

.method private recalculateProgress(Ljava/lang/String;)F
    .locals 11

    .line 985
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 986
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 987
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v0, "pageCount"

    const-string v10, "currentPage"

    .line 988
    filled-new-array {v0, v10}, [Ljava/lang/String;

    move-result-object v4

    const/4 v3, 0x1

    new-array v6, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v6, v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v3, "deliverables"

    const-string v5, "uuid=?"

    .line 995
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 996
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 999
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 1001
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 1003
    :goto_0
    invoke-interface {p1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v2, :cond_1

    .line 1005
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    goto :goto_1

    :cond_1
    const/4 v3, -0x1

    :goto_1
    if-eq v0, v2, :cond_2

    if-eq v3, v2, :cond_2

    int-to-float v2, v3

    int-to-float v0, v0

    div-float/2addr v2, v0

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    .line 1011
    :goto_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 1013
    :goto_3
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private removeBookmark(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 575
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "bookmarkId"

    .line 576
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 580
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "bookmarkRevision"

    .line 581
    invoke-virtual {v0, v4}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    const/4 v4, -0x1

    .line 582
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "bookmarkPosition"

    .line 583
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 584
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v5, "progress"

    invoke-virtual {v0, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 585
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v5, "pageCount"

    invoke-virtual {v0, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 586
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "currentPage"

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 587
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "lastReadingDate"

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 588
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "bookmark_dirty"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "deliverables"

    const-string v3, "bookmarkId=?"

    .line 589
    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v8, p1

    .line 708
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 709
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "collectionName"

    .line 710
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v1, "id"

    .line 711
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object v0, v13, v14

    const-string v0, "##+finished+##"

    .line 715
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v15, "fkeyUuid"

    const-string v7, "fkeyDeliverableId"

    .line 716
    filled-new-array {v15, v7}, [Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v16, 0x0

    const-string v1, "collectionDeliverables"

    const-string v3, "id=?"

    move-object/from16 v0, p1

    move-object v4, v13

    move-object v14, v7

    move-object/from16 v7, v16

    .line 720
    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 721
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 722
    invoke-interface {v0, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 723
    invoke-interface {v0, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    if-eq v2, v3, :cond_3

    :cond_1
    if-eq v1, v3, :cond_2

    .line 725
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    goto :goto_1

    :cond_2
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    :goto_1
    new-array v3, v12, [Ljava/lang/String;

    .line 727
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v3, v2

    .line 729
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 730
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v4, "isFinishedReading"

    invoke-virtual {v1, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v2, "deliverables"

    const-string v4, "_id=?"

    .line 731
    invoke-virtual {v8, v2, v1, v4, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_3
    if-eqz v0, :cond_4

    .line 737
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_2

    .line 735
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Parameter cursor is not allowed to be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_2
    const-string v0, "collectionDeliverables"

    const-string v1, "id=?"

    .line 739
    invoke-virtual {v8, v0, v1, v13}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 740
    invoke-interface {v9, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 743
    :cond_6
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 744
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    move-object/from16 v2, p0

    .line 745
    invoke-direct {v2, v8, v1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deleteCollectionIfNotIntendedEmpty(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_3

    :cond_7
    move-object/from16 v2, p0

    return-void
.end method

.method private removeComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 650
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "id"

    .line 651
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "comment"

    const-string v2, "id=?"

    .line 655
    invoke-virtual {p1, v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 543
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "id"

    .line 544
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "dogear"

    const-string v2, "id=?"

    .line 548
    invoke-virtual {p1, v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private replaceBookmark(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 556
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "uuid"

    .line 557
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentPage"

    .line 558
    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const-string v3, "progress"

    .line 559
    invoke-virtual {v0, v3}, Landroid/content/ContentValues;->getAsFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-static {v1, v3}, Lde/telekom/epub/business/DataFacade;->recalculateCurrentPage(Ljava/lang/String;F)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 561
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_0
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "deliverables"

    const-string v3, "uuid=?"

    .line 567
    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private replaceCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 758
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 759
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/content/ContentValues;

    const-string v1, "id"

    .line 760
    invoke-virtual {v12, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "id=?"

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v1, v15, v8

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x0

    const-string v2, "collectionDeliverables"

    move-object/from16 v1, p1

    move-object v4, v13

    move-object v5, v15

    move-object/from16 v8, v16

    .line 766
    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 767
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 768
    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionDeliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v3

    .line 770
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    if-nez v2, :cond_1

    .line 773
    invoke-direct {v0, v9, v12}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertNewCollectionDeliverable(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_1
    const-string v1, "uuid"

    .line 775
    invoke-virtual {v12, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "deliverableId"

    .line 776
    invoke-virtual {v12, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 777
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyCollection()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getCollection(J)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    const-string v2, "collectionName"

    .line 778
    invoke-virtual {v12, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "category"

    .line 779
    invoke-virtual {v12, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 780
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 781
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getCategory()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/2addr v3, v14

    if-nez v3, :cond_2

    .line 782
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_2
    if-eqz v6, :cond_3

    .line 784
    invoke-virtual {v1, v6}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    :cond_3
    const/4 v3, 0x0

    .line 786
    invoke-virtual {v1, v3}, Lde/telekom/epub/business/beans/BeanCollections;->setIsDeleted(Z)Z

    .line 787
    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollections;)Landroid/content/ContentValues;

    move-result-object v3

    .line 788
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v6

    invoke-virtual {v4, v3, v6, v7}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    goto :goto_2

    .line 791
    :cond_4
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 792
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    if-nez v1, :cond_5

    .line 795
    new-instance v1, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    .line 796
    invoke-virtual {v1, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    .line 797
    invoke-virtual {v1, v6}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    .line 798
    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanCollections;)Landroid/content/ContentValues;

    move-result-object v4

    const-string v6, "collections"

    .line 799
    invoke-virtual {v9, v6, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 800
    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setPrimaryKey(J)V

    :cond_5
    const-string v3, "fkeyCollectionId"

    .line 802
    invoke-virtual {v12, v3}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 803
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v12, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 805
    :cond_6
    :goto_2
    invoke-virtual {v12, v2}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 806
    invoke-virtual {v12, v5}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    const-string v1, "collectionDeliverables"

    .line 809
    invoke-virtual {v9, v1, v12, v13, v15}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_0

    .line 812
    :cond_7
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 813
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 814
    invoke-direct {v0, v9, v2, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deleteUnusedCollection(Landroid/database/sqlite/SQLiteDatabase;J)V

    goto :goto_3

    :cond_8
    return-void
.end method

.method private replaceComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 633
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "id"

    .line 634
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "comment"

    const-string v3, "id=?"

    .line 638
    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 642
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertComment(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private replaceDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 525
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    const-string v1, "id"

    .line 526
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "dogear"

    const-string v3, "id=?"

    .line 530
    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 534
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->insertDogear(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private selectDeliverableCountOfCollection(Landroid/database/sqlite/SQLiteDatabase;J)Landroid/database/Cursor;
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    .line 863
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, v1, p3

    .line 864
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SELECT COUNT(CD."

    .line 865
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_id"

    .line 866
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") AS "

    .line 867
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "countDeliverables"

    .line 868
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " FROM "

    .line 869
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "collectionDeliverables"

    .line 870
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " cd, "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "deliverables"

    .line 871
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " d WHERE cd."

    .line 872
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "fkeyCollectionId"

    .line 873
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "=?"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " AND (cd."

    .line 874
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "fkeyDeliverableId"

    .line 875
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = d."

    .line 876
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " OR cd."

    .line 878
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "fkeyUuid"

    .line 879
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 880
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") AND d."

    .line 882
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "hidden"

    .line 883
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " != 1"

    .line 884
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v0, v0, [Ljava/lang/Object;

    .line 885
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, p3

    const-string p3, "select collection to delete empty: %s"

    invoke-static {p3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 886
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method private startCommand()V
    .locals 1

    .line 115
    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->requestRetryCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->requestRetryCounter:I

    .line 116
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->executeBackendCall()V

    return-void
.end method

.method private updateCollectionIfNecessary(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;Lde/telekom/epub/business/beans/BeanCollections;)J
    .locals 8

    .line 954
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    const-string v2, "category"

    .line 956
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 957
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 959
    :goto_0
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->getCategory()Ljava/lang/String;

    move-result-object v3

    .line 960
    invoke-static {v3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-nez v3, :cond_1

    .line 961
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 962
    :cond_1
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    new-array v4, v4, [Ljava/lang/String;

    .line 964
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v4, v7

    if-eqz v3, :cond_2

    .line 966
    invoke-virtual {v5, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 968
    :cond_2
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 969
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "isDeleted"

    invoke-virtual {v5, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 971
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v2

    add-long/2addr p2, v2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "lastModified"

    invoke-virtual {v5, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p2, "collections"

    const-string p3, "_id=?"

    .line 972
    invoke-virtual {p1, p2, v5, p3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_4
    return-wide v0
.end method

.method private writeBookmarks(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V
    .locals 4

    .line 353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 354
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getAddBookmarks()Ljava/util/List;

    move-result-object v2

    .line 355
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getReplaceBookmarks()Ljava/util/List;

    move-result-object v3

    .line 356
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getRemoveBookmarks()Ljava/util/List;

    move-result-object p2

    .line 357
    invoke-direct {p0, p1, v2, p3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addBookmarks(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V

    .line 359
    invoke-direct {p0, p1, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->replaceBookmark(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 361
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->removeBookmark(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 362
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    const-string p2, "benchmark -> (bookmarks) = %d sec"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private writeCollections(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;)V
    .locals 4

    .line 661
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 662
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getAddCollections()Ljava/util/List;

    move-result-object v2

    .line 663
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getRemoveCollections()Ljava/util/List;

    move-result-object v3

    .line 664
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getReplaceCollections()Ljava/util/List;

    move-result-object p2

    if-eqz v2, :cond_0

    .line 666
    invoke-direct {p0, p1, v2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 669
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->replaceCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    :cond_1
    if-eqz v3, :cond_2

    .line 672
    invoke-direct {p0, p1, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->removeCollections(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    :cond_2
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    .line 674
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p1, p2

    const-string p2, "benchmark -> (collections) = %d sec"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private writeComments(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V
    .locals 4

    .line 262
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 263
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getAddComments()Ljava/util/List;

    move-result-object v2

    .line 264
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getReplaceComments()Ljava/util/List;

    move-result-object v3

    .line 265
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getRemoveComments()Ljava/util/List;

    move-result-object p2

    .line 266
    invoke-direct {p0, p1, v2, p3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V

    .line 267
    invoke-direct {p0, p1, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->replaceComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 268
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->removeComments(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 269
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    const-string p2, "benchmark -> (comments) = %d sec"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private writeDogears(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V
    .locals 4

    .line 443
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 444
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getAddDogears()Ljava/util/List;

    move-result-object v2

    .line 445
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getRemoveDogears()Ljava/util/List;

    move-result-object v3

    .line 446
    invoke-virtual {p2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->getReplaceDogears()Ljava/util/List;

    move-result-object p2

    .line 447
    invoke-direct {p0, p1, v2, p3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->addDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Z)V

    .line 448
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->replaceDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 449
    invoke-direct {p0, p1, v3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->removeDogears(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 450
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    const-string p2, "benchmark -> (dogears) = %d sec"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private writeToDatabase(Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V
    .locals 8

    .line 240
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 242
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    if-eqz p2, :cond_0

    .line 245
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 246
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->markAllDogearsDirty(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 247
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->markAllBookmarksDirty(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 248
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->markAllCommentsDirty(Landroid/database/sqlite/SQLiteDatabase;)V

    const-string v3, "benchmark -> (dirty) = %d sec"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 249
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {v3, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 251
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->writeDogears(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V

    .line 252
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->writeBookmarks(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V

    .line 253
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->writeComments(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V

    .line 254
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->writeCollections(Landroid/database/sqlite/SQLiteDatabase;Lde/telekom/epub/business/parser/SyncInfoContentValues;)V

    .line 255
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 257
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 258
    throw p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    .line 100
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->disposeAll()V

    return-void
.end method

.method public disposeAll()V
    .locals 1

    .line 1032
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1033
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public execute()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 111
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->startCommand()V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 1021
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$handleSyncOp$3$CommandPutSyncAll(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;)Lorg/reactivestreams/Publisher;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 165
    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getBookshelfRevision()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 166
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->setPatches(Ljava/util/List;)V

    .line 167
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->performSyncOperations(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 168
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Flowable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    .line 169
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Flowable;->onErrorComplete()Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$performSyncOperations$7$CommandPutSyncAll(JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lorg/reactivestreams/Publisher;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const-wide/16 v4, 0x3e8

    .line 192
    div-long v6, v0, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "benchmark -> (parseSync/download) = %d sec"

    invoke-static {v6, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 193
    invoke-virtual {p3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getRevision()Ljava/lang/String;

    move-result-object p3

    .line 194
    invoke-virtual {p4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getRevision()Ljava/lang/String;

    move-result-object v3

    .line 195
    invoke-direct {p0, p4, p3}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->parseSync(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/String;)Lde/telekom/epub/business/parser/SyncInfoContentValues;

    move-result-object v6

    new-array v8, v2, [Ljava/lang/Object;

    .line 196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, p1

    sub-long/2addr v9, v0

    div-long/2addr v9, v4

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v8, v7

    const-string p1, "benchmark -> (parseSync/parse) = %d sec"

    invoke-static {p1, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v6, :cond_1

    .line 198
    invoke-static {v3}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->setBookshelfRevision(Ljava/lang/String;)V

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 200
    :goto_0
    invoke-direct {p0, v6, v2}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->writeToDatabase(Lde/telekom/epub/business/parser/SyncInfoContentValues;Z)V

    new-array p1, v7, [Ljava/lang/Object;

    const-string p2, "Updated deliverable by metadata from sync with server"

    .line 201
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    :cond_1
    invoke-static {p4}, Lio/reactivex/rxjava3/core/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$performSyncOperations$8$CommandPutSyncAll(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lorg/reactivestreams/Publisher;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 208
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->syncOnWakeUp:Z

    if-nez v0, :cond_1

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getSyncAgain()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 210
    invoke-static {v0}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    .line 211
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v1, :cond_0

    .line 212
    invoke-static {v0}, Lde/telekom/epub/business/http/MergeConflictManager;->setConflictValid(Z)V

    .line 214
    :cond_0
    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->requestRetryCounter:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_1

    .line 215
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->startCommand()V

    .line 218
    :cond_1
    invoke-static {p1}, Lio/reactivex/rxjava3/core/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    return-object p1
.end method
