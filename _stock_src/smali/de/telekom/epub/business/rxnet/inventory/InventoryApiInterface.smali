.class public interface abstract Lde/telekom/epub/business/rxnet/inventory/InventoryApiInterface;
.super Ljava/lang/Object;
.source "InventoryApiInterface.java"


# virtual methods
.method public abstract getDownloadInfo(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Path;
            value = "uuid"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v1/inventory/{uuid}/downloadinfo"
    .end annotation
.end method

.method public abstract getInventory(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "fullResponse"
        .end annotation
    .end param
    .param p2    # Ljava/util/Map;
        .annotation runtime Lretrofit2/http/QueryMap;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "contentTypeFilter"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "sort"
        .end annotation
    .end param
    .param p5    # Ljava/util/List;
        .annotation runtime Lretrofit2/http/Query;
            value = "contentFormatFilter"
        .end annotation
    .end param
    .param p6    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "extendedDataType"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "v6/inventory"
    .end annotation
.end method

.method public abstract patchMetadata(Ljava/lang/String;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lio/reactivex/rxjava3/core/Flowable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "paths"
        .end annotation
    .end param
    .param p2    # Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ")",
            "Lio/reactivex/rxjava3/core/Flowable<",
            "Lretrofit2/Response<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/PATCH;
        value = "v3/reading-metadata"
    .end annotation
.end method
