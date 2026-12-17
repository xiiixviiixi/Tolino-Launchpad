.class public Lde/telekom/epub/reader/renderingengine/rmsdk/RmsdkRenderingEngine;
.super Ljava/lang/Object;
.source "RmsdkRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    return-void
.end method

.method public enableDebugMode()V
    .locals 0

    return-void
.end method

.method public getChapterList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    return-void
.end method

.method public getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    return-void
.end method

.method public getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    return-void
.end method

.method public getPreviousPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    return-void
.end method

.method public getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hasExpireDate()Ljava/lang/Long;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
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

    .line 22
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "HandlingNotImplementedYetForThisEngine"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/Map;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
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

    .line 37
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "CantHandleSkotiContentException"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)V
    .locals 0

    .line 27
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "RustKoboDrmHandlingNotImplementedYetForThisEngine"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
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

    .line 32
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "RustLcpHandlingNotImplementedYetForThisEngine"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isFinishedInitialzing()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
    .locals 0

    return-void
.end method

.method public toggleDogear(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 97
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "DOGEAR_NOT_IMPLEMENTED"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
