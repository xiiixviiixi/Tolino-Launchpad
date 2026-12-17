.class public final Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;
.super Lde/telekom/epub/persistence/db/RoomDbHelper;
.source "RoomDbHelper_Impl.java"


# instance fields
.field private volatile _cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

.field private volatile _downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

.field private volatile _familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

.field private volatile _lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

.field private volatile _metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

.field private volatile _readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

.field private volatile _skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

.field private volatile _viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$602(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/sqlite/db/SupportSQLiteDatabase;
    .locals 0

    .line 42
    iput-object p1, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 0

    .line 42
    invoke-virtual {p0, p1}, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->internalInitInvalidationTracker(Landroidx/sqlite/db/SupportSQLiteDatabase;)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->mCallbacks:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public clearAllTables()V
    .locals 4

    const-string v0, "VACUUM"

    const-string v1, "PRAGMA wal_checkpoint(FULL)"

    .line 288
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->assertNotMainThread()V

    .line 289
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object v2

    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;

    move-result-object v2

    .line 291
    :try_start_0
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->beginTransaction()V

    const-string v3, "DELETE FROM `readerPersistenceCache`"

    .line 292
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `family_members`"

    .line 293
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `MetricData`"

    .line 294
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `ReadingTime`"

    .line 295
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `SkotiChapterData`"

    .line 296
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `ViewingConfig`"

    .line 297
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `LcpPassphrase`"

    .line 298
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v3, "DELETE FROM `DownloadInfo`"

    .line 299
    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 300
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->endTransaction()V

    .line 303
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 304
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_0

    .line 305
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_0
    return-void

    :catchall_0
    move-exception v3

    .line 302
    invoke-super {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->endTransaction()V

    .line 303
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 304
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_1

    .line 305
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 307
    :cond_1
    throw v3
.end method

.method protected createInvalidationTracker()Landroidx/room/InvalidationTracker;
    .locals 11

    .line 281
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 282
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 283
    new-instance v1, Landroidx/room/InvalidationTracker;

    const-string v3, "readerPersistenceCache"

    const-string v4, "family_members"

    const-string v5, "MetricData"

    const-string v6, "ReadingTime"

    const-string v7, "SkotiChapterData"

    const-string v8, "ViewingConfig"

    const-string v9, "LcpPassphrase"

    const-string v10, "DownloadInfo"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Landroidx/room/InvalidationTracker;-><init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V

    return-object v1
.end method

.method protected createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    .locals 4

    .line 61
    new-instance v0, Landroidx/room/RoomOpenHelper;

    new-instance v1, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl$1;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl$1;-><init>(Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;I)V

    const-string v2, "c971a01fc44a6588a093faf08b2e5e5d"

    const-string v3, "15fbb52c9e02abcacabf91b4df14b97f"

    invoke-direct {v0, p1, v1, v2, v3}, Landroidx/room/RoomOpenHelper;-><init>(Landroidx/room/DatabaseConfiguration;Landroidx/room/RoomOpenHelper$Delegate;Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;->builder(Landroid/content/Context;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;

    .line 272
    invoke-virtual {v1, v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->name(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    .line 273
    invoke-virtual {v1, v0}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->callback(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v0

    .line 274
    invoke-virtual {v0}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->build()Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;

    move-result-object v0

    .line 275
    iget-object p1, p1, Landroidx/room/DatabaseConfiguration;->sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;

    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;->create(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object p1

    return-object p1
.end method

.method public getCachePersistenceDao()Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;
    .locals 1

    .line 326
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    return-object v0

    .line 329
    :cond_0
    monitor-enter p0

    .line 330
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    if-nez v0, :cond_1

    .line 331
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    .line 333
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_cachePersistenceDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 334
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;
    .locals 1

    .line 424
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

    if-eqz v0, :cond_0

    .line 425
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

    return-object v0

    .line 427
    :cond_0
    monitor-enter p0

    .line 428
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

    if-nez v0, :cond_1

    .line 429
    new-instance v0, Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

    .line 431
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_downloadInfoDao:Lde/telekom/epub/persistence/db/DownloadInfoDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 432
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;
    .locals 1

    .line 340
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    if-eqz v0, :cond_0

    .line 341
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    return-object v0

    .line 343
    :cond_0
    monitor-enter p0

    .line 344
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    if-nez v0, :cond_1

    .line 345
    new-instance v0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    .line 347
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 348
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getLcpPassphraseDao()Lde/telekom/epub/reader/model/LcpPassphraseDao;
    .locals 1

    .line 410
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    if-eqz v0, :cond_0

    .line 411
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    return-object v0

    .line 413
    :cond_0
    monitor-enter p0

    .line 414
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    if-nez v0, :cond_1

    .line 415
    new-instance v0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    .line 417
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_lcpPassphraseDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 418
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getMetricDataDao()Lde/telekom/epub/tracking/MetricDataDao;
    .locals 1

    .line 354
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

    if-eqz v0, :cond_0

    .line 355
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

    return-object v0

    .line 357
    :cond_0
    monitor-enter p0

    .line 358
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

    if-nez v0, :cond_1

    .line 359
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/tracking/MetricDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

    .line 361
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_metricDataDao:Lde/telekom/epub/tracking/MetricDataDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 362
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;
    .locals 1

    .line 368
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    return-object v0

    .line 371
    :cond_0
    monitor-enter p0

    .line 372
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    if-nez v0, :cond_1

    .line 373
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    .line 375
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_readingTimeDao:Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 376
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected getRequiredTypeConverters()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;>;"
        }
    .end annotation

    .line 312
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 313
    const-class v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    invoke-static {}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    const-class v1, Lde/telekom/epub/familysharing/FamilyMembersDao;

    invoke-static {}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    const-class v1, Lde/telekom/epub/tracking/MetricDataDao;

    invoke-static {}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    const-class v1, Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    invoke-static {}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    const-class v1, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    invoke-static {}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    const-class v1, Lde/telekom/epub/reader/model/ViewingConfigDao;

    invoke-static {}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    const-class v1, Lde/telekom/epub/reader/model/LcpPassphraseDao;

    invoke-static {}, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    const-class v1, Lde/telekom/epub/persistence/db/DownloadInfoDao;

    invoke-static {}, Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;
    .locals 1

    .line 382
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    return-object v0

    .line 385
    :cond_0
    monitor-enter p0

    .line 386
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    if-nez v0, :cond_1

    .line 387
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    .line 389
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_skotiChapterDataDao:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 390
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getViewingConfigDao()Lde/telekom/epub/reader/model/ViewingConfigDao;
    .locals 1

    .line 396
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;

    return-object v0

    .line 399
    :cond_0
    monitor-enter p0

    .line 400
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;

    if-nez v0, :cond_1

    .line 401
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;

    .line 403
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper_Impl;->_viewingConfigDao:Lde/telekom/epub/reader/model/ViewingConfigDao;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 404
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
