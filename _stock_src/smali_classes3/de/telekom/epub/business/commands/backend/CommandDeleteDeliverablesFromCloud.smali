.class public Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;
.super Ljava/lang/Object;
.source "CommandDeleteDeliverablesFromCloud.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final MAX_DELETE_COUNT:I = 0x14

.field private static final MAX_RETRIES:I = 0x3

.field private static final RETRY_TIME_DELTA:J = 0x36ee80L

.field private static final THROTTLE_MILLIS:J = 0x1388L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private executeBackendCall(Ljava/util/List;)Lretrofit2/Response;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/JsonBuilder$Content;",
            ">;)",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 101
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 102
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDeleteDeliverablesUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    .line 104
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v2, ""

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/parser/JsonBuilder$Content;

    .line 105
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 106
    invoke-virtual {v3}, Lde/telekom/epub/business/parser/JsonBuilder$Content;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v4, ","

    .line 107
    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Lde/telekom/epub/business/parser/JsonBuilder$Content;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string p1, "uuid"

    .line 109
    invoke-virtual {v1, p1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 110
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 111
    invoke-static {v1, v0}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 112
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 113
    invoke-interface {v0, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->delete(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 114
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 115
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lretrofit2/Response;

    return-object p1
.end method

.method private updatePendingDeliverableDeletionsStatus(Lretrofit2/Response;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 130
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "updatePendingDeliverableDeletionsStatus -> server-resp http-%d, make local operations"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_5

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v1

    const/16 v2, 0xcf

    if-ne v1, v2, :cond_1

    goto :goto_2

    .line 135
    :cond_1
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    const/16 v1, 0x1f4

    if-ge p1, v1, :cond_6

    .line 136
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v4, 0x36ee80

    sub-long v4, v1, v4

    .line 138
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;

    .line 139
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getRetryCounter()I

    move-result v6

    const/4 v7, 0x3

    if-lt v6, v7, :cond_3

    .line 142
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getPrimaryKey()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deletePendingDeliverableDeletion(J)V

    return-void

    .line 145
    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getLastUploadAttemptTimestamp()J

    move-result-wide v7

    sub-long/2addr v7, v4

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gez v11, :cond_4

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_2

    .line 148
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    add-int/lit8 v6, v6, 0x1

    .line 149
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "retryCounter"

    invoke-virtual {v7, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 150
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v8, "lastDeletionAttemptTimestamp"

    invoke-virtual {v7, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 151
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v6

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->getPrimaryKey()J

    move-result-wide v8

    invoke-virtual {v6, v8, v9, v7}, Lde/telekom/epub/persistence/db/DbHelper;->updatePendingDeliverableDeletion(JLandroid/content/ContentValues;)V

    goto :goto_0

    .line 134
    :cond_5
    :goto_2
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const-string p2, "pendingDeliverableDeletion"

    invoke-virtual {p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->clearTable(Ljava/lang/String;)V

    :cond_6
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 56
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getLastThrottleMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v4, 0x1388

    cmp-long v6, v0, v4

    if-lez v6, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 60
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllPendingDeliverableDeletions()Ljava/util/List;

    move-result-object v1

    .line 61
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "delete -> start!"

    .line 66
    invoke-static {v4, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->refreshLastThrottleMillis()V

    const/4 v0, 0x0

    .line 71
    :try_start_0
    invoke-static {v1, v2}, Lde/telekom/epub/business/parser/JsonBuilder;->createDeleteDeliverablesRequestJsonString(Ljava/util/List;Z)Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;

    move-result-object v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_2

    .line 77
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;->getContentDelete()Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 78
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;->getContentDelete()Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;->getContentList()Ljava/util/List;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 81
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 82
    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    const/16 v2, 0x14

    .line 83
    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->buffer(I)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 84
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;-><init>(Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;Ljava/util/List;)V

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 85
    invoke-virtual {v0, v2, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_3
    return-void

    :catch_0
    move-exception v0

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "Error occurred on building json string to delete deliverables in the cloud."

    .line 73
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4
    :goto_1
    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "delete -> skip!"

    .line 62
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 50
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$execute$0$CommandDeleteDeliverablesFromCloud(Ljava/util/List;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 86
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "delete -> %d items"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 88
    :try_start_0
    invoke-direct {p0, p2}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;->executeBackendCall(Ljava/util/List;)Lretrofit2/Response;

    move-result-object v0

    .line 89
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;->updatePendingDeliverableDeletionsStatus(Lretrofit2/Response;Ljava/util/List;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 91
    :catch_0
    new-instance v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 92
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 93
    invoke-direct {p0, p2}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;->executeBackendCall(Ljava/util/List;)Lretrofit2/Response;

    move-result-object p2

    .line 94
    invoke-direct {p0, p2, p1}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;->updatePendingDeliverableDeletionsStatus(Lretrofit2/Response;Ljava/util/List;)V

    :goto_0
    return-void
.end method
