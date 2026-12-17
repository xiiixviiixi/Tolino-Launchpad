.class public Lde/telekom/epub/business/commands/backend/CommandGetAsterix;
.super Ljava/lang/Object;
.source "CommandGetAsterix.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private asterixId:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-wide p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->asterixId:J

    return-void
.end method

.method private createAndUpdateAutocollection(JLjava/lang/String;Ljava/lang/String;)V
    .locals 18

    .line 116
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 117
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "collectionName"

    move-object/from16 v3, p4

    .line 118
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "category"

    const-string v3, "autocollection"

    .line 119
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v4

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "lastModified"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v2, 0x0

    .line 121
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "isDeleted"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "isIntentionalEmpty"

    .line 122
    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 123
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "asterixId"

    invoke-virtual {v1, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    if-eqz p3, :cond_1

    .line 125
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p1

    .line 154
    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixCollectionById(J)J

    move-result-wide v2

    .line 155
    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    goto :goto_1

    :cond_1
    :goto_0
    move-wide/from16 v5, p1

    .line 127
    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->insertCollection(Landroid/content/ContentValues;)J

    move-result-wide v7

    const/4 v9, 0x1

    new-array v14, v9, [Ljava/lang/String;

    .line 130
    invoke-static/range {p1 .. p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v14, v2

    .line 131
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v11, "asterixDeliverable"

    const-string v13, "fkeyAsterixId=?"

    invoke-virtual/range {v10 .. v17}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 132
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_2
    const-string v5, "fkeyDeliverableId"

    .line 135
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const/4 v9, -0x1

    if-eq v6, v9, :cond_3

    .line 137
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 138
    invoke-virtual {v1}, Landroid/content/ContentValues;->clear()V

    .line 139
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v11, "fkeyCollectionId"

    invoke-virtual {v1, v11, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 140
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 141
    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "isDirty"

    .line 142
    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 143
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v11

    add-long/2addr v5, v11

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "modified"

    invoke-virtual {v1, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 145
    invoke-virtual {v0, v7, v8, v9, v10}, Lde/telekom/epub/persistence/db/DbHelper;->existsCollectionDeliverable(JJ)Z

    move-result v5

    if-nez v5, :cond_3

    .line 147
    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->insertDeliverableToCollection(Landroid/content/ContentValues;)J

    .line 150
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 152
    :cond_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :goto_1
    return-void
.end method

.method private executeBackendCall()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 67
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAsterixUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 68
    iget-wide v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->asterixId:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 69
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 70
    invoke-static {v1, v2, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v2

    .line 72
    invoke-static {v2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v2

    .line 73
    invoke-interface {v2, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 74
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 75
    invoke-virtual {v2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lretrofit2/Response;

    .line 78
    :try_start_0
    invoke-virtual {v2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 79
    invoke-virtual {v2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lokhttp3/ResponseBody;

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 82
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    move-object v3, v1

    .line 84
    :goto_0
    invoke-virtual {v2}, Lretrofit2/Response;->code()I

    move-result v4

    invoke-static {v4, v3, v0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v2}, Lretrofit2/Response;->code()I

    move-result v0

    const/16 v2, 0xcc

    if-eq v0, v2, :cond_1

    .line 88
    :try_start_1
    invoke-static {v3}, Lde/telekom/epub/business/parser/JsonParser;->parseAsterixInfo(Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 90
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    if-eqz v1, :cond_1

    .line 93
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->writeToDatabase(Landroid/content/ContentValues;)V

    :cond_1
    return-void
.end method

.method private writeToDatabase(Landroid/content/ContentValues;)V
    .locals 7

    .line 99
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "_id"

    .line 101
    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 102
    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixName(J)Ljava/lang/String;

    move-result-object v4

    .line 103
    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->updateAsterix(Landroid/content/ContentValues;)I

    move-result v5

    if-nez v5, :cond_0

    const/4 v5, 0x0

    const-string v6, "asterix"

    .line 105
    invoke-virtual {v1, v6, v5, p1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    :cond_0
    const-string v1, "name"

    .line 107
    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, v3, v4, p1}, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->createAndUpdateAutocollection(JLjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 109
    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixIds(Z)Ljava/util/List;

    move-result-object p1

    .line 110
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 111
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefAsterixTimestamp(J)V

    :cond_1
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 58
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 60
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->executeBackendCall()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 62
    :catch_0
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetAsterix;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cannot get asterix information"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
