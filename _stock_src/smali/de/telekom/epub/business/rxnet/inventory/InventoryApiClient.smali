.class public Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;
.super Lde/telekom/epub/business/rxnet/ApiClient;
.source "InventoryApiClient.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lde/telekom/epub/business/rxnet/ApiClient;-><init>()V

    return-void
.end method

.method public static fetchRemoteInventory(ZIIZ)Lio/reactivex/rxjava3/core/Observable;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZIIZ)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;",
            ">;>;"
        }
    .end annotation

    .line 22
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInventoryUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez p3, :cond_0

    const-string/jumbo p3, "true"

    move-object v3, p3

    move-object p3, v1

    goto :goto_1

    :cond_0
    if-lez p1, :cond_1

    move-object p3, v1

    goto :goto_0

    .line 33
    :cond_1
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getInventoryTimestamp()Ljava/lang/String;

    move-result-object p3

    :goto_0
    move-object v3, v1

    :goto_1
    if-eqz p0, :cond_2

    .line 36
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 37
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "page"

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "size"

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    move-object v4, v1

    .line 40
    invoke-static {}, Lde/telekom/epub/application/Globals;->getDocTypes()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const/4 p0, 0x1

    .line 41
    invoke-static {p3, p0}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV21Rx(Ljava/lang/String;Z)Ljava/util/HashMap;

    move-result-object p0

    invoke-static {v0, p0}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->buildBaseClientBaseUrl(Ljava/lang/String;Ljava/util/HashMap;)Lretrofit2/Retrofit;

    move-result-object p0

    const-class p1, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    .line 42
    invoke-virtual {p0, p1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    const-string v5, "EBOOK"

    const-string v6, "RECENT,DESC"

    const-string v8, "SKOOBE,KOBODRM,PREVIEW"

    .line 43
    invoke-interface/range {v2 .. v8}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;->getInventory(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getDownloadInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 55
    invoke-static {v0, v1, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListRx(Ljava/lang/String;ZZ)Ljava/util/HashMap;

    move-result-object v0

    .line 56
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDownloadInfoUrl()Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-static {v1, v0}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->buildBaseClientBaseUrl(Ljava/lang/String;Ljava/util/HashMap;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    .line 58
    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    .line 59
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;->getDownloadInfo(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static syncMetadata(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ")",
            "Lio/reactivex/rxjava3/core/Flowable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ">;>;"
        }
    .end annotation

    .line 47
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getSynchronizeUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 49
    invoke-static {v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListSyncV2Rx(Z)Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->buildBaseClientBaseUrl(Ljava/lang/String;Ljava/util/HashMap;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    .line 50
    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;

    const-string v1, "publications"

    .line 51
    invoke-interface {v0, v1, p0}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;->patchMetadata(Ljava/lang/String;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p0

    return-object p0
.end method
