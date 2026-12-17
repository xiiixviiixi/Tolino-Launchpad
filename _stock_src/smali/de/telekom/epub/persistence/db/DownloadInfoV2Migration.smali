.class public Lde/telekom/epub/persistence/db/DownloadInfoV2Migration;
.super Ljava/lang/Object;
.source "DownloadInfoV2Migration.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static start(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 17

    const-string v0, "_id"

    const-string v1, "downloadInfos"

    :try_start_0
    const-string v2, "DownloadInfoV2Migration -> start"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 16
    invoke-static {v2, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 17
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    .line 20
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    invoke-static {v4, v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->dBTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v0, "DownloadInfoV2Migration -> table was already removed. Stop."

    new-array v1, v3, [Ljava/lang/Object;

    .line 22
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    const-string v4, "SELECT %s FROM %s"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v0, v6, v3

    const-string v7, "deliverables"

    const/4 v8, 0x1

    aput-object v7, v6, v8

    .line 26
    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 27
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v4, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 30
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    .line 32
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v9

    if-nez v9, :cond_2

    .line 33
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 34
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 35
    invoke-static {v9, v10}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/business/beans/BeanDownloadInfo;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 38
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    const-string v13, "INSERT INTO DownloadInfo (`primaryKey`, `deliverableId`, `contentUrl`, `location`, `encryptionKey`, `initializationVector`) VALUES (%d, %d, \'%s\', \'%s\', \'%s\', \'%s\')"

    const/4 v14, 0x6

    new-array v14, v14, [Ljava/lang/Object;

    .line 41
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getPrimaryKey()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v14, v3

    .line 42
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getFKeyDeliverable()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v14, v8

    .line 43
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getContentUrl()Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v5

    const/4 v15, 0x3

    .line 44
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getLocation()Ljava/lang/String;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x4

    .line 45
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getCf1()Ljava/lang/String;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x5

    .line 46
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->getCf2()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v14, v15

    .line 38
    invoke-static {v12, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v12, p0

    .line 47
    invoke-interface {v12, v11}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    const-string v11, "DownloadInfoV2Migration -> added beanDownloadInfo for primaryKey = %s"

    new-array v13, v8, [Ljava/lang/Object;

    .line 49
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v13, v3

    invoke-static {v11, v13}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    move-object/from16 v12, p0

    .line 51
    :goto_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 54
    :cond_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    const-string v0, "DownloadInfoV2Migration -> beanDownloadInfoList.size() -> %s"

    new-array v4, v8, [Ljava/lang/Object;

    .line 55
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v0, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v7, :cond_3

    if-eqz v6, :cond_3

    return-void

    .line 62
    :cond_3
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v4, "DROP TABLE %s"

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v1, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->close()V

    const-string v0, "DownloadInfoV2Migration -> finished with success!"

    new-array v1, v3, [Ljava/lang/Object;

    .line 65
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 67
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method
