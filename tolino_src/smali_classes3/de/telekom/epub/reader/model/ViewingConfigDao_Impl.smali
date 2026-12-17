.class public final Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;
.super Ljava/lang/Object;
.source "ViewingConfigDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/reader/model/ViewingConfigDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __deletionAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfViewingConfig:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfViewingConfig_1:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final __updateAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 34
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$1;-><init>(Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__insertionAdapterOfViewingConfig:Landroidx/room/EntityInsertionAdapter;

    .line 68
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$2;-><init>(Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__insertionAdapterOfViewingConfig_1:Landroidx/room/EntityInsertionAdapter;

    .line 102
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$3;-><init>(Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__deletionAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 113
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$4;-><init>(Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__updateAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;

    return-void
.end method

.method public static getRequiredConverters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 403
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public delete(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 177
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 179
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__deletionAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    .line 180
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 183
    throw p1
.end method

.method public getAll()Ljava/util/List;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "SELECT * FROM ViewingConfig"

    const/4 v2, 0x0

    .line 201
    invoke-static {v0, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v3

    .line 202
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 203
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    invoke-static {v0, v3, v2, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v0, "id"

    .line 205
    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v5, "book_id"

    .line 206
    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "text_align"

    .line 207
    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "font_type"

    .line 208
    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "font_size"

    .line 209
    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "line_height"

    .line 210
    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "font_weight"

    .line 211
    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "letter_space"

    .line 212
    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "word_space"

    .line 213
    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "column_gap"

    .line 214
    invoke-static {v2, v13}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "orientation"

    .line 215
    invoke-static {v2, v14}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "page_margin"

    .line 216
    invoke-static {v2, v15}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    .line 217
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 218
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 221
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v18, 0x0

    goto :goto_1

    .line 224
    :cond_0
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v18, v1

    .line 227
    :goto_1
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v19, 0x0

    goto :goto_2

    .line 230
    :cond_1
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v19, v1

    .line 233
    :goto_2
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getFloat(I)F

    move-result v20

    .line 235
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getFloat(I)F

    move-result v21

    .line 237
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 239
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    .line 241
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    .line 243
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 245
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    .line 247
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    .line 248
    new-instance v1, Lde/telekom/epub/reader/model/ViewingConfig;

    move-object/from16 v17, v1

    invoke-direct/range {v17 .. v27}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V

    move/from16 v17, v6

    .line 249
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    iput v6, v1, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    .line 250
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x0

    .line 251
    iput-object v6, v1, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    .line 253
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    .line 255
    :goto_3
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move/from16 v6, v17

    goto :goto_0

    .line 259
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 260
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v4

    :catchall_0
    move-exception v0

    .line 259
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 260
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 261
    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public getDefault()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 27

    move-object/from16 v1, p0

    const-string v0, "SELECT * FROM ViewingConfig WHERE book_id IS NULL"

    const/4 v2, 0x0

    .line 339
    invoke-static {v0, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v3

    .line 340
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 341
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    invoke-static {v0, v3, v2, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v0, "id"

    .line 343
    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v5, "book_id"

    .line 344
    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "text_align"

    .line 345
    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "font_type"

    .line 346
    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "font_size"

    .line 347
    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "line_height"

    .line 348
    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "font_weight"

    .line 349
    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "letter_space"

    .line 350
    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "word_space"

    .line 351
    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "column_gap"

    .line 352
    invoke-static {v2, v13}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "orientation"

    .line 353
    invoke-static {v2, v14}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "page_margin"

    .line 354
    invoke-static {v2, v15}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    .line 356
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v16

    if-eqz v16, :cond_3

    .line 358
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    if-eqz v16, :cond_0

    move-object/from16 v17, v4

    goto :goto_0

    .line 361
    :cond_0
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v6

    .line 364
    :goto_0
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_1

    move-object/from16 v18, v4

    goto :goto_1

    .line 367
    :cond_1
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v18, v6

    .line 370
    :goto_1
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getFloat(I)F

    move-result v19

    .line 372
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getFloat(I)F

    move-result v20

    .line 374
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    .line 376
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 378
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    .line 380
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    .line 382
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    .line 384
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 385
    new-instance v6, Lde/telekom/epub/reader/model/ViewingConfig;

    move-object/from16 v16, v6

    invoke-direct/range {v16 .. v26}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V

    .line 386
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v6, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    .line 387
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 388
    iput-object v4, v6, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    goto :goto_2

    .line 390
    :cond_2
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v6, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    move-object v4, v6

    .line 397
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 398
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v4

    :catchall_0
    move-exception v0

    .line 397
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 398
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 399
    throw v0
.end method

.method public getForBook(Ljava/lang/Integer;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 27

    move-object/from16 v1, p0

    const-string v0, "SELECT * FROM ViewingConfig WHERE book_id = ?"

    const/4 v2, 0x1

    .line 267
    invoke-static {v0, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v3

    if-nez p1, :cond_0

    .line 270
    invoke-virtual {v3, v2}, Landroidx/room/RoomSQLiteQuery;->bindNull(I)V

    goto :goto_0

    .line 272
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v3, v2, v4, v5}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 274
    :goto_0
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 275
    iget-object v0, v1, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v2, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v0, "id"

    .line 277
    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v5, "book_id"

    .line 278
    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "text_align"

    .line 279
    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "font_type"

    .line 280
    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "font_size"

    .line 281
    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "line_height"

    .line 282
    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "font_weight"

    .line 283
    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "letter_space"

    .line 284
    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "word_space"

    .line 285
    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "column_gap"

    .line 286
    invoke-static {v2, v13}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "orientation"

    .line 287
    invoke-static {v2, v14}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "page_margin"

    .line 288
    invoke-static {v2, v15}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    .line 290
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v16

    if-eqz v16, :cond_4

    .line 292
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    if-eqz v16, :cond_1

    move-object/from16 v17, v4

    goto :goto_1

    .line 295
    :cond_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v6

    .line 298
    :goto_1
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object/from16 v18, v4

    goto :goto_2

    .line 301
    :cond_2
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v18, v6

    .line 304
    :goto_2
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getFloat(I)F

    move-result v19

    .line 306
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getFloat(I)F

    move-result v20

    .line 308
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    .line 310
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 312
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    .line 314
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    .line 316
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    .line 318
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 319
    new-instance v6, Lde/telekom/epub/reader/model/ViewingConfig;

    move-object/from16 v16, v6

    invoke-direct/range {v16 .. v26}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V

    .line 320
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v6, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    .line 321
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 322
    iput-object v4, v6, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    goto :goto_3

    .line 324
    :cond_3
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v6, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    move-object v4, v6

    .line 331
    :cond_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 332
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v4

    :catchall_0
    move-exception v0

    .line 331
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 332
    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 333
    throw v0
.end method

.method public insert(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 152
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 153
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 155
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__insertionAdapterOfViewingConfig:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 156
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 159
    throw p1
.end method

.method public insertOrReplace(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 165
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 167
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__insertionAdapterOfViewingConfig_1:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 168
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 171
    throw p1
.end method

.method public update(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 189
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 191
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__updateAdapterOfViewingConfig:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    .line 192
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    iget-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 195
    throw p1
.end method
