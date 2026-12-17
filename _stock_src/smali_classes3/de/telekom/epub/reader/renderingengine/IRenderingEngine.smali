.class public interface abstract Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.super Ljava/lang/Object;
.source "IRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnError;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;,
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;
    }
.end annotation


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract enableDebugMode()V
.end method

.method public abstract getChapterList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;
.end method

.method public abstract getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end method

.method public abstract getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end method

.method public abstract getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end method

.method public abstract getPreviousPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end method

.method public abstract getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
.end method

.method public abstract hasExpireDate()Ljava/lang/Long;
.end method

.method public abstract initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/model/EncryptionType;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation
.end method

.method public abstract initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/Map;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/model/EncryptionType;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation
.end method

.method public abstract initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)V
.end method

.method public abstract initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation
.end method

.method public abstract isFinishedInitialzing()Z
.end method

.method public abstract repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
.end method

.method public abstract toggleDogear(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end method
