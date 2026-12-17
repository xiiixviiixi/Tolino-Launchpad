.class public Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;
.super Ljava/lang/Object;
.source "CommandGetRecommendationsForPublishing.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final CACHE_SIZE_LOCAL:I = 0x32

.field private static final NUMBER_OF_REQUESTED_DELIVERABLE_RECOS:I = 0x4

.field private static final NUMBER_OF_REQUESTED_RECOMMENDATIONS:I = 0xc

.field private static final UNIQUE_IDENTIFIER:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;

    .line 53
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private clearOldEntries(Z)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "frontCoverUrl"

    .line 83
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 86
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v10

    const-string v3, "recommendation"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, v10

    .line 87
    invoke-virtual/range {v2 .. v9}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 88
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 89
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 90
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_0

    .line 91
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 95
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    if-eqz p1, :cond_1

    .line 97
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object p1

    .line 98
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 99
    invoke-virtual {p1, v2}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string p1, "recommendation"

    .line 102
    invoke-virtual {v10, p1}, Lde/telekom/epub/persistence/db/DbHelper;->clearTable(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getDeliverableJsonRecos(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 303
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getRecommendationUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const/4 v1, 0x4

    .line 305
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "count"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "context"

    const-string/jumbo v3, "shopping_mall"

    .line 306
    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string/jumbo v2, "type"

    const-string v3, "ebook"

    .line 307
    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "publicationId"

    .line 308
    invoke-virtual {v1, v2, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 309
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    .line 310
    invoke-static {p0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->getRecos(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;

    .line 311
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private getHomeScreenRecos()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 288
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getRecommendationUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 289
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "count"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "context"

    const-string v3, "homescreen"

    .line 290
    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string/jumbo v2, "type"

    const-string v3, "ebook"

    .line 291
    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 292
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->getRecos(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;

    .line 294
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 298
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static getRecos(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;>;"
        }
    .end annotation

    .line 315
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$ffNx_xfqrmtFdqHYIbt77pdHLd4;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$ffNx_xfqrmtFdqHYIbt77pdHLd4;-><init>(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$J0h_JSV-5Lamj6ypnmNwrw2occ4;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$J0h_JSV-5Lamj6ypnmNwrw2occ4;-><init>(Ljava/lang/String;)V

    .line 317
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static insertBookRecommendationsAndPreloadCovers(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    .line 208
    new-instance v0, Lde/telekom/epub/business/beans/BeanRecommendation;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;-><init>()V

    .line 209
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanRecommendation;->setPublishingId(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanRecommendation;->setTitle(Ljava/lang/String;)V

    .line 211
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanRecommendation;->setAuthor(Ljava/lang/String;)V

    .line 212
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->setCoverUrl(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 215
    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    .line 218
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanRecommendation;)Landroid/content/ContentValues;

    move-result-object p0

    const-string v0, "context"

    const-string/jumbo v1, "shopping_mall"

    .line 219
    invoke-virtual {p0, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "recosJson"

    .line 220
    invoke-virtual {p0, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string/jumbo v1, "timestampLastBoshResponse"

    invoke-virtual {p0, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 222
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->insertRecommendation(Landroid/content/ContentValues;)J

    .line 224
    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->parseRecosList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 225
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 226
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->preloadRecommendationCover(Lde/telekom/epub/business/beans/BeanRecommendation;)V

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method private insertNewRecommendationsAndPreloadCovers(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 188
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 189
    invoke-static {v0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    .line 190
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 192
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanRecommendation;)Landroid/content/ContentValues;

    move-result-object v1

    const-string v2, "context"

    const-string v3, "homescreen"

    .line 193
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/db/DbHelper;->insertRecommendation(Landroid/content/ContentValues;)J

    .line 195
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->preloadRecommendationCover(Lde/telekom/epub/business/beans/BeanRecommendation;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$getHomeScreenRecos$0(Lretrofit2/Response;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 295
    invoke-static {p0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p0

    .line 296
    invoke-static {p0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->parseRecosList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getRecos$1(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 316
    invoke-static {}, Lde/telekom/epub/business/rxnet/ApiClient;->buildRecommendationsV2Headers()Ljava/util/HashMap;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p1

    invoke-interface {p1, p0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getRecos$2(Ljava/lang/String;Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 317
    invoke-static {p1, p0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Lretrofit2/Response;Ljava/lang/String;)V

    return-void
.end method

.method public static parseRecosList(Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 321
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, [Lde/telekom/epub/business/beans/BeanRecommendation;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 323
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 324
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 327
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanRecommendation;

    int-to-long v5, v0

    add-long/2addr v5, v1

    .line 328
    invoke-virtual {v4, v5, v6}, Lde/telekom/epub/business/beans/BeanRecommendation;->setTimestampLastBoshResponse(J)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method private static preloadRecommendationCover(Lde/telekom/epub/business/beans/BeanRecommendation;)V
    .locals 5

    .line 232
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v0

    .line 233
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x0

    aput-object p0, v3, v4

    const-string p0, "preload new recommendation cover for: %s"

    invoke-virtual {v1, p0, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 235
    :try_start_0
    new-instance p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;-><init>(Ljava/lang/String;Z)V

    .line 236
    invoke-interface {p0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 238
    invoke-static {p0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private removeOldEntries(IILjava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;)V"
        }
    .end annotation

    rsub-int/lit8 p2, p2, 0x32

    sub-int/2addr p2, p1

    if-gez p2, :cond_0

    .line 267
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 268
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 270
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 271
    invoke-interface {p3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 272
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPrimaryKey()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->deleteRecommendation(J)V

    .line 273
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    .line 274
    sget-object v4, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    invoke-static {v4}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v0

    const-string v2, "cleanup old recommendation: %s"

    invoke-virtual {v4, v2, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateExistingRecommendations(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;)V"
        }
    .end annotation

    .line 247
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 249
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanRecommendation;)Landroid/content/ContentValues;

    move-result-object v1

    .line 250
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1}, Lde/telekom/epub/persistence/db/DbHelper;->updateRecommendation(JLandroid/content/ContentValues;)V

    .line 251
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "reuse existing recommendation coverUrl: %s"

    invoke-virtual {v1, v0, v2}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeToDatabase(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;)V"
        }
    .end annotation

    .line 136
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v1, -0x1

    .line 142
    :try_start_0
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getHomeScreenRecos(I)Ljava/util/List;

    move-result-object v1

    .line 143
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    .line 146
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 147
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 148
    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 150
    :cond_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 152
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 153
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 154
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 155
    invoke-interface {v1, v8}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 156
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPrimaryKey()J

    move-result-wide v8

    .line 157
    invoke-virtual {v7, v8, v9}, Lde/telekom/epub/business/beans/BeanRecommendation;->setPrimaryKey(J)V

    .line 158
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    if-nez v3, :cond_3

    .line 162
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 164
    :cond_3
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 168
    :cond_4
    invoke-direct {p0, v5}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->updateExistingRecommendations(Ljava/util/List;)V

    if-lez v6, :cond_5

    .line 171
    invoke-direct {p0, v6, v2, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->removeOldEntries(IILjava/util/List;)V

    :cond_5
    move-object p1, v3

    .line 176
    :cond_6
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->insertNewRecommendationsAndPreloadCovers(Ljava/util/List;)V

    .line 177
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 179
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 180
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 112
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 115
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->getHomeScreenRecos()Ljava/util/List;

    move-result-object v1

    const-string v2, "recommendations=%s"

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 116
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendHttpException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->writeToDatabase(Ljava/util/List;)V

    return-void

    :catch_0
    move-exception v1

    .line 118
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendHttpException;->getHttpErrorCode()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_0

    .line 119
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    const-string v2, "HTTP 404 on proxy recommendations interface."

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->clearOldEntries(Z)Ljava/util/List;

    return-void

    .line 124
    :cond_0
    throw v1
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 339
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-object v0
.end method
