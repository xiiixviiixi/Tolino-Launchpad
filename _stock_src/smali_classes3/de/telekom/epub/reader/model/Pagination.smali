.class public Lde/telekom/epub/reader/model/Pagination;
.super Ljava/lang/Object;
.source "Pagination.java"


# instance fields
.field private cfi:Ljava/lang/String;

.field private currentPageNumber:I

.field private href:Ljava/lang/String;

.field private idRef:Ljava/lang/String;

.field private isLastPageOfBook:Z

.field private jsonCfi:Ljava/lang/String;

.field private pageIndex:I

.field private progress:F

.field private rmsdkCfi:Ljava/lang/String;

.field private viewPort:I

.field private wordCountEnd:I

.field private wordCountStart:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->pageIndex:I

    .line 23
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->currentPageNumber:I

    const/4 v1, 0x0

    .line 24
    iput v1, p0, Lde/telekom/epub/reader/model/Pagination;->viewPort:I

    .line 25
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountStart:I

    .line 26
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountEnd:I

    .line 27
    iput-boolean v1, p0, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook:Z

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->progress:F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/readium/sdk/android/Package;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->pageIndex:I

    .line 23
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->currentPageNumber:I

    const/4 v1, 0x0

    .line 24
    iput v1, p0, Lde/telekom/epub/reader/model/Pagination;->viewPort:I

    .line 25
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountStart:I

    .line 26
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountEnd:I

    .line 27
    iput-boolean v1, p0, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook:Z

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lde/telekom/epub/reader/model/Pagination;->progress:F

    if-eqz p1, :cond_0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/model/Pagination;->calculateFromCfi(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 59
    iput-object p2, p0, Lde/telekom/epub/reader/model/Pagination;->jsonCfi:Ljava/lang/String;

    .line 60
    invoke-direct {p0, p2}, Lde/telekom/epub/reader/model/Pagination;->calculateFromJsonCfi(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    .line 62
    iput-object p3, p0, Lde/telekom/epub/reader/model/Pagination;->rmsdkCfi:Ljava/lang/String;

    .line 64
    :try_start_0
    invoke-direct {p0, p3, p4}, Lde/telekom/epub/reader/model/Pagination;->calculateFromRmsdkCfi(Ljava/lang/String;Lorg/readium/sdk/android/Package;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 66
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private calculateFromCfi(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private calculateFromJsonCfi(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private calculateFromRmsdkCfi(Ljava/lang/String;Lorg/readium/sdk/android/Package;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 80
    invoke-static {p2, p1}, Lde/telekom/epub/dom/LocationFactory;->isRMSDKPosition(Lorg/readium/sdk/android/Package;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 81
    invoke-static {p2, p1, v0}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->jsonCfi:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static getFromCfi(Ljava/lang/String;)Lde/telekom/epub/reader/model/Pagination;
    .locals 2

    .line 98
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1, v1}, Lde/telekom/epub/reader/model/Pagination;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/readium/sdk/android/Package;)V

    return-object v0
.end method

.method public static getFromJsonCfi(Ljava/lang/String;)Lde/telekom/epub/reader/model/Pagination;
    .locals 2

    .line 102
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, v1, v1}, Lde/telekom/epub/reader/model/Pagination;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/readium/sdk/android/Package;)V

    return-object v0
.end method

.method public static getFromPageNumber(II)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFromRmsdkCfi(Ljava/lang/String;Lorg/readium/sdk/android/Package;)Lde/telekom/epub/reader/model/Pagination;
    .locals 2

    .line 106
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p0, p1}, Lde/telekom/epub/reader/model/Pagination;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/readium/sdk/android/Package;)V

    return-object v0
.end method

.method public static getNewPaginationInstance(Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;
    .locals 2

    .line 34
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/Pagination;-><init>()V

    .line 35
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    .line 36
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setCurrentPageNumber(I)V

    .line 37
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setCfi(Ljava/lang/String;)V

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getJsonCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setJsonCfi(Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setRmsdkCfi(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setHref(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setIdRef(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setIsLastPageOfBook(Z)V

    .line 43
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getPageIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setPageIndex(I)V

    .line 44
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setWordCountStart(I)V

    .line 45
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setWordCountEnd(I)V

    .line 46
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setIsLastPageOfBook(Z)V

    .line 47
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getProgress()F

    move-result p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/reader/model/Pagination;->setProgress(F)V

    return-object v0
.end method

.method public static hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result p0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method


# virtual methods
.method public getCfi()Ljava/lang/String;
    .locals 1

    .line 122
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->rmsdkCfi:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 126
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentPageNumber()I
    .locals 1

    .line 141
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->currentPageNumber:I

    return v0
.end method

.method public getHref()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->href:Ljava/lang/String;

    return-object v0
.end method

.method public getIdRef()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->idRef:Ljava/lang/String;

    return-object v0
.end method

.method public getJsonCfi()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->jsonCfi:Ljava/lang/String;

    return-object v0
.end method

.method public getPageIndex()I
    .locals 1

    .line 200
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->pageIndex:I

    return v0
.end method

.method public getProgress()F
    .locals 1

    .line 90
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->progress:F

    return v0
.end method

.method public getRmsdkCfi()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lde/telekom/epub/reader/model/Pagination;->rmsdkCfi:Ljava/lang/String;

    return-object v0
.end method

.method public getViewPort()I
    .locals 1

    .line 145
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->viewPort:I

    return v0
.end method

.method public getWordCountEnd()I
    .locals 1

    .line 212
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountEnd:I

    return v0
.end method

.method public getWordCountStart()I
    .locals 1

    .line 204
    iget v0, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountStart:I

    return v0
.end method

.method public isLastPageOfBook()Z
    .locals 1

    .line 192
    iget-boolean v0, p0, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook:Z

    return v0
.end method

.method public setCfi(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    return-void
.end method

.method public setCurrentPageNumber(I)V
    .locals 0

    .line 164
    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->currentPageNumber:I

    return-void
.end method

.method public setHref(Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->href:Ljava/lang/String;

    return-void
.end method

.method public setIdRef(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->idRef:Ljava/lang/String;

    return-void
.end method

.method public setIsLastPageOfBook(Z)V
    .locals 0

    .line 188
    iput-boolean p1, p0, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook:Z

    return-void
.end method

.method public setJsonCfi(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->jsonCfi:Ljava/lang/String;

    return-void
.end method

.method public setPageIndex(I)V
    .locals 0

    .line 196
    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->pageIndex:I

    return-void
.end method

.method public setProgress(F)V
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->progress:F

    return-void
.end method

.method public setRmsdkCfi(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lde/telekom/epub/reader/model/Pagination;->rmsdkCfi:Ljava/lang/String;

    return-void
.end method

.method public setViewPort(I)V
    .locals 0

    .line 168
    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->viewPort:I

    return-void
.end method

.method public setWordCountEnd(I)V
    .locals 0

    .line 216
    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountEnd:I

    return-void
.end method

.method public setWordCountStart(I)V
    .locals 0

    .line 208
    iput p1, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountStart:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n Pagination: "

    .line 222
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n currentPageNumber: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->currentPageNumber:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n viewPort:          "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->viewPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n cfi:               "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/model/Pagination;->cfi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n jsonCfi:           "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/model/Pagination;->jsonCfi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n rmsdkCfi:          "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/model/Pagination;->rmsdkCfi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n href:              "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/model/Pagination;->href:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n idRef:             "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/model/Pagination;->idRef:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n pageIndex:         "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->pageIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n isLastPageOfBook:  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n wordCountStart:    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountStart:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n wordCountEnd:      "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->wordCountEnd:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n progress:          "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/model/Pagination;->progress:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
