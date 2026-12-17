.class public Lde/telekom/epub/business/parser/JsonBuilder;
.super Ljava/lang/Object;
.source "JsonBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/parser/JsonBuilder$Content;,
        Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;,
        Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBookmarkJsonPatches()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;"
        }
    .end annotation

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 187
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectBookmarksFiltered()Landroid/database/Cursor;

    move-result-object v1

    .line 188
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "bookmarkRevision"

    .line 189
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string v3, "bookmarkId"

    .line 190
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "bookmarkPosition"

    .line 191
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "currentPage"

    .line 193
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "pageCount"

    .line 194
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "progress"

    .line 195
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "lastReadingDate"

    .line 196
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "uuid"

    .line 197
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    const-string v10, "deliverableId"

    .line 198
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 200
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v11

    if-nez v11, :cond_3

    .line 201
    new-instance v11, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    invoke-direct {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;-><init>()V

    .line 202
    new-instance v12, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    invoke-direct {v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;-><init>()V

    .line 205
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 206
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 207
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 209
    invoke-static/range {v16 .. v16}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v17

    move/from16 v18, v2

    if-eqz v17, :cond_0

    .line 210
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 211
    invoke-static/range {v16 .. v16}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v17

    goto :goto_1

    :cond_0
    move-object/from16 v17, v16

    const/16 v16, 0x0

    .line 213
    :goto_1
    invoke-static/range {v17 .. v17}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v16, v2, v11

    const-string v11, "Can\'t synchronize the following bookmark, deliverableId = %s, uuid was empty!"

    .line 214
    invoke-static {v11, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 215
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v18

    goto :goto_0

    .line 218
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v3

    const-string v3, "/publications/"

    .line 219
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/bookmark"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v13, :cond_2

    const-wide/16 v20, -0x1

    cmp-long v3, v14, v20

    if-eqz v3, :cond_2

    .line 221
    invoke-virtual {v12, v13}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    const-string v3, "replace"

    .line 222
    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    const-string v3, "/"

    .line 223
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 225
    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    const-string v3, "add"

    .line 226
    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    .line 228
    :goto_2
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setPosition(Ljava/lang/String;)V

    .line 229
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setProgress(Ljava/lang/Float;)V

    .line 231
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setCurrentPosition(Ljava/lang/String;)V

    .line 232
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setLastPosition(Ljava/lang/String;)V

    .line 233
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setModified(Ljava/lang/Long;)V

    .line 234
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setPath(Ljava/lang/String;)V

    .line 235
    invoke-virtual {v11, v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setValue(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V

    .line 236
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v18

    move/from16 v3, v19

    goto/16 :goto_0

    .line 240
    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method private static addCollectionJsonPatches()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;"
        }
    .end annotation

    .line 320
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 321
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectCollectionDeliverablesFiltered()Landroid/database/Cursor;

    move-result-object v1

    .line 322
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "revision"

    .line 323
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v3, "id"

    .line 324
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "isDeleted"

    .line 325
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "modified"

    .line 326
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "collectionName"

    .line 327
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "category"

    .line 328
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v8, "_id"

    .line 329
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    const-string v9, "uuid"

    .line 330
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    const-string v10, "deliverableId"

    .line 331
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 333
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v11

    if-nez v11, :cond_6

    .line 334
    new-instance v11, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    invoke-direct {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;-><init>()V

    .line 335
    new-instance v12, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    invoke-direct {v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;-><init>()V

    .line 337
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 338
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    move/from16 v16, v2

    .line 339
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/16 v17, 0x0

    move/from16 v18, v3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 340
    :goto_1
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 342
    invoke-static/range {v19 .. v19}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_1

    .line 343
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 344
    invoke-static/range {v19 .. v19}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v20

    goto :goto_2

    :cond_1
    move-object/from16 v20, v19

    const/16 v19, 0x0

    .line 346
    :goto_2
    invoke-static/range {v20 .. v20}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_2

    const/4 v3, 0x1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v19, v2, v17

    const-string v3, "Can\'t synchronize the following collection, deliverableId = %s, uuid was empty!"

    .line 347
    invoke-static {v3, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 348
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v16

    :goto_3
    move/from16 v3, v18

    goto :goto_0

    .line 352
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v4

    const-string v4, "/publications/"

    .line 353
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/tags"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v13, :cond_4

    const-wide/16 v19, -0x1

    cmp-long v4, v14, v19

    if-eqz v4, :cond_4

    .line 355
    invoke-virtual {v12, v13}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    if-eqz v2, :cond_3

    const-string v2, "remove"

    .line 357
    invoke-virtual {v11, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    goto :goto_4

    :cond_3
    const-string v2, "replace"

    .line 359
    invoke-virtual {v11, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    :goto_4
    const-string v2, "/"

    .line 361
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_4
    const-string v2, "add"

    .line 363
    invoke-virtual {v11, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 364
    invoke-virtual {v12, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    .line 365
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 366
    invoke-virtual {v12, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setTransientId(Ljava/lang/String;)V

    .line 368
    :goto_5
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 369
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 370
    invoke-virtual {v12, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setCategory(Ljava/lang/String;)V

    .line 371
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v12, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setModified(Ljava/lang/Long;)V

    .line 372
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setPath(Ljava/lang/String;)V

    const-string v3, "##+finished+##"

    .line 373
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v2, "collection_finished_readings_name"

    .line 374
    invoke-virtual {v12, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setName(Ljava/lang/String;)V

    goto :goto_6

    .line 376
    :cond_5
    invoke-virtual {v12, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setName(Ljava/lang/String;)V

    .line 378
    :goto_6
    invoke-virtual {v11, v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setValue(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V

    .line 379
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v16

    move/from16 v4, v17

    goto/16 :goto_3

    .line 384
    :cond_6
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method private static addCommentJsonPatches()Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;"
        }
    .end annotation

    .line 245
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 246
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectCommentsFiltered()Landroid/database/Cursor;

    move-result-object v1

    .line 247
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "rmsdkPosition"

    .line 248
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v3, "endPosition"

    .line 249
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "markerComment"

    .line 250
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "lastEdited"

    .line 251
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "markedBookText"

    .line 252
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "revision"

    .line 253
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v8, "id"

    .line 254
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    const-string v9, "uuid"

    .line 255
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    const-string v10, "deliverableId"

    .line 256
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    const-string v11, "deleted"

    .line 257
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    const-string v12, "_id"

    .line 258
    invoke-interface {v1, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 260
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v13

    if-nez v13, :cond_5

    .line 261
    new-instance v13, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    invoke-direct {v13}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;-><init>()V

    .line 262
    new-instance v14, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    invoke-direct {v14}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;-><init>()V

    .line 265
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    move/from16 v17, v7

    .line 266
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 267
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 269
    invoke-static/range {v18 .. v18}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v19

    move/from16 v20, v8

    if-eqz v19, :cond_0

    .line 270
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 271
    invoke-static/range {v18 .. v18}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v19

    goto :goto_1

    :cond_0
    move-object/from16 v19, v18

    const/16 v18, 0x0

    .line 273
    :goto_1
    invoke-static/range {v19 .. v19}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v21

    const/16 v22, 0x0

    const/4 v8, 0x1

    if-eqz v21, :cond_1

    new-array v6, v8, [Ljava/lang/Object;

    aput-object v18, v6, v22

    const-string v7, "Can\'t synchronize the following comment, deliverableId = %s, uuid was empty!"

    .line 274
    invoke-static {v7, v6}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 275
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v6, v16

    move/from16 v7, v17

    :goto_2
    move/from16 v8, v20

    goto :goto_0

    .line 279
    :cond_1
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    if-eqz v18, :cond_2

    const/16 v22, 0x1

    .line 281
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v9

    const-string v9, "/publications/"

    .line 282
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v19

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/comments"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v15, :cond_4

    const-wide/16 v23, -0x1

    cmp-long v9, v6, v23

    if-eqz v9, :cond_4

    .line 285
    invoke-virtual {v14, v15}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    if-eqz v22, :cond_3

    const-string v9, "remove"

    .line 287
    invoke-virtual {v13, v9}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const-string v9, "replace"

    .line 289
    invoke-virtual {v13, v9}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    :goto_3
    const-string v9, "/"

    .line 292
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_4
    const-string v6, "add"

    .line 294
    invoke-virtual {v13, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    const/4 v6, 0x0

    .line 295
    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    .line 297
    invoke-interface {v1, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 298
    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setTransientId(Ljava/lang/String;)V

    .line 300
    :goto_4
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setStartPosition(Ljava/lang/String;)V

    .line 301
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setEndPosition(Ljava/lang/String;)V

    .line 302
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setNote(Ljava/lang/String;)V

    .line 303
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v14, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setModified(Ljava/lang/Long;)V

    move/from16 v6, v16

    .line 304
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setText(Ljava/lang/String;)V

    .line 305
    invoke-virtual {v13, v14}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setValue(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V

    .line 306
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setPath(Ljava/lang/String;)V

    .line 307
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v7, v17

    move/from16 v9, v18

    goto/16 :goto_2

    .line 312
    :cond_5
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method private static addDogearJsonPatches()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;"
        }
    .end annotation

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 390
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDogearsFiltered()Landroid/database/Cursor;

    move-result-object v1

    .line 391
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "revision"

    .line 392
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v3, "id"

    .line 393
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "position"

    .line 394
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "name"

    .line 395
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "modified"

    .line 396
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "deleted"

    .line 397
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v8, "_id"

    .line 398
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    const-string v9, "uuid"

    .line 399
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    const-string v10, "deliverableId"

    .line 400
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 404
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v11

    if-nez v11, :cond_5

    .line 405
    new-instance v11, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    invoke-direct {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;-><init>()V

    .line 406
    new-instance v12, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    invoke-direct {v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;-><init>()V

    .line 409
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 410
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 411
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    move/from16 v17, v2

    const/16 v18, 0x0

    if-eqz v16, :cond_0

    const/16 v16, 0x1

    goto :goto_1

    :cond_0
    const/16 v16, 0x0

    .line 412
    :goto_1
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 414
    invoke-static/range {v19 .. v19}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_1

    .line 415
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 416
    invoke-static/range {v19 .. v19}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v20

    goto :goto_2

    :cond_1
    move-object/from16 v20, v19

    const/16 v19, 0x0

    .line 418
    :goto_2
    invoke-static/range {v20 .. v20}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v19, v2, v18

    const-string v11, "Can\'t synchronize the following dogear, deliverableId = %s, uuid was empty!"

    .line 419
    invoke-static {v11, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 420
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v17

    goto :goto_0

    .line 425
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v3

    const-string v3, "/publications/"

    .line 426
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/dogears"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v13, :cond_4

    const-wide/16 v19, -0x1

    cmp-long v3, v14, v19

    if-eqz v3, :cond_4

    .line 429
    invoke-virtual {v12, v13}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    if-eqz v16, :cond_3

    const-string v3, "remove"

    .line 431
    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const-string v3, "replace"

    .line 433
    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    :goto_3
    const-string v3, "/"

    .line 436
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_4
    const-string v3, "add"

    .line 438
    invoke-virtual {v11, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setOp(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 439
    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setRevision(Ljava/lang/String;)V

    .line 441
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 442
    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setTransientId(Ljava/lang/String;)V

    .line 444
    :goto_4
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setPosition(Ljava/lang/String;)V

    .line 445
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setName(Ljava/lang/String;)V

    .line 446
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v12, v3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setModified(Ljava/lang/Long;)V

    .line 447
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setPath(Ljava/lang/String;)V

    .line 448
    invoke-virtual {v11, v12}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->setValue(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V

    .line 449
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move/from16 v2, v17

    move/from16 v3, v18

    goto/16 :goto_0

    .line 454
    :cond_5
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static createDeleteDeliverablesRequestJsonString(Ljava/util/List;Z)Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;",
            ">;Z)",
            "Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 87
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    new-instance v0, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;

    invoke-direct {v0}, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;-><init>()V

    .line 91
    new-instance v1, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;

    invoke-direct {v1}, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;-><init>()V

    .line 92
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 93
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;

    .line 94
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getDeliverableId()Ljava/lang/String;

    move-result-object v4

    .line 95
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 96
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getTransactionId()Ljava/lang/String;

    move-result-object v5

    .line 97
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getUuid()Ljava/lang/String;

    move-result-object v3

    .line 98
    new-instance v6, Lde/telekom/epub/business/parser/JsonBuilder$Content;

    invoke-direct {v6}, Lde/telekom/epub/business/parser/JsonBuilder$Content;-><init>()V

    .line 99
    iput-object v4, v6, Lde/telekom/epub/business/parser/JsonBuilder$Content;->deliverableId:Ljava/lang/String;

    .line 100
    iput-object v5, v6, Lde/telekom/epub/business/parser/JsonBuilder$Content;->transactionId:Ljava/lang/String;

    .line 101
    iput-object v3, v6, Lde/telekom/epub/business/parser/JsonBuilder$Content;->uuid:Ljava/lang/String;

    .line 102
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 106
    :cond_2
    iput-object v2, v1, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;->content:Ljava/util/List;

    .line 107
    iput-boolean p1, v1, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;->deleteAll:Z

    .line 108
    iput-object v1, v0, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;->contentDeleteRequest:Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;

    return-object v0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createInitAppRequestJsonString()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 53
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 54
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hardware_id"

    .line 55
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    invoke-static {}, Lde/telekom/epub/application/Globals;->getHardwareType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hardware_type"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 58
    invoke-static {}, Lde/telekom/epub/application/Globals;->getClientTypeOSName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "client_type"

    .line 60
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "hardware_name"

    const-string v2, ""

    .line 61
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "initAppRequest"

    .line 63
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static createRevisionJsonObject(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;
    .locals 2

    .line 172
    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method public static createSplittedSynchronizationJson(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ">;"
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 162
    invoke-static {p0}, Lde/telekom/epub/business/parser/JsonBuilder;->createRevisionJsonObject(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    move-result-object p0

    .line 163
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->getJsonArrayPatches()Ljava/util/List;

    move-result-object v1

    .line 164
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    .line 165
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->setPatches(Ljava/util/List;)V

    .line 166
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static createSynchronizationJson(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;
    .locals 3

    .line 151
    invoke-static {p0}, Lde/telekom/epub/business/parser/JsonBuilder;->createRevisionJsonObject(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    move-result-object p0

    .line 152
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->getJsonArrayPatches()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->setPatches(Ljava/util/List;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 153
    invoke-virtual {p0}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "json to server = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static getJsonArrayPatches()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;"
        }
    .end annotation

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 177
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->addBookmarkJsonPatches()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 178
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->addCommentJsonPatches()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 179
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->addDogearJsonPatches()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 180
    invoke-static {}, Lde/telekom/epub/business/parser/JsonBuilder;->addCollectionJsonPatches()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method
