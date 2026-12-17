.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ReadiumJsInterface"
.end annotation


# static fields
.field public static final JS_INTERFACE_ID:Ljava/lang/String; = "LauncherUI"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private checkRunning:Z

.field private currentChapter:Ljava/lang/String;

.field private lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

.field private onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

.field private pageDirection:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

.field private startedCheck:J

.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 2

    .line 765
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 767
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    .line 772
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->pageDirection:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    const-wide/16 v0, -0x1

    .line 774
    iput-wide v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    const/4 p1, 0x0

    .line 775
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->checkRunning:Z

    const-string p1, ""

    .line 776
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->currentChapter:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 765
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    return-object p0
.end method

.method private handleCfi(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "contentCFI"

    const/4 v1, 0x0

    .line 977
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 978
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v3, "idref"

    .line 979
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->currentChapter:Ljava/lang/String;

    .line 980
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 981
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    move-object p1, v1

    .line 983
    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    const-string p2, "NaN"

    .line 986
    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_2

    :cond_0
    move-object p1, v1

    .line 989
    :goto_2
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onGetCFIForPage.handleCfi() -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p2, p1}, Lde/telekom/epub/reader/model/Pagination;->setCfi(Ljava/lang/String;)V

    .line 991
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lde/telekom/epub/dom/LocationFactory;->convertCfiToRMSDK(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/model/Pagination;->setRmsdkCfi(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAnnotationData(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 997
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "getBookmarkData"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getBookmarkData(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 969
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "getBookmarkData"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method handleCurrentPagesInfo(Ljava/lang/String;II)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 824
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->fromJson(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/PaginationInfo;

    move-result-object p1

    .line 825
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->getOpenPages()Ljava/util/List;

    move-result-object p1

    .line 826
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onPaginationChanged.handleCurrentPagesInfo().start"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 827
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    .line 828
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/launcher/model/Page;

    .line 829
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Page;->getIdref()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v1

    .line 830
    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v2

    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v3

    sub-int/2addr v2, v3

    .line 831
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v3

    .line 832
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result v4

    .line 835
    iget-object v5, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getHref()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/reader/model/Pagination;->setHref(Ljava/lang/String;)V

    .line 836
    iget-object v5, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/reader/model/Pagination;->setIdRef(Ljava/lang/String;)V

    .line 840
    iget-object v5, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v5}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v5

    invoke-virtual {v5}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v5

    .line 841
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    .line 842
    iget-object v8, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result p1

    if-ne v9, p1, :cond_0

    invoke-interface {v5, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v6, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v8, p1}, Lde/telekom/epub/reader/model/Pagination;->setIsLastPageOfBook(Z)V

    add-int/2addr v2, v7

    if-lez v3, :cond_5

    int-to-double v5, v2

    int-to-double v8, v4

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    .line 848
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v8, v10

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v8

    int-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p1, v2

    .line 851
    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v1

    add-int/2addr v1, p1

    sub-int/2addr v1, v7

    .line 853
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p1, v1}, Lde/telekom/epub/reader/model/Pagination;->setCurrentPageNumber(I)V

    if-ne p2, v1, :cond_3

    .line 856
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$13;->$SwitchMap$de$telekom$epub$reader$renderingengine$readium$ReadiumRenderingEngine$PageDirection:[I

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->pageDirection:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v7, :cond_2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    .line 865
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p1, p3}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    goto :goto_1

    .line 861
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    sub-int/2addr p3, v7

    invoke-virtual {p1, p3}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    goto :goto_1

    .line 858
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    add-int/2addr p3, v7

    invoke-virtual {p1, p3}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    goto :goto_1

    .line 869
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    .line 871
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onPaginationChanged.handleCurrentPagesInfo().done -> new pagenumber = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 874
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onPaginationChanged.handleCurrentPagesInfo().stop -> pagination.openPagesInfo was null"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public handleReadiumToBitmap()V
    .locals 12

    const/4 v0, 0x1

    .line 902
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->checkRunning:Z

    .line 903
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 904
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    .line 905
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "started checking bitmap at: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 908
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    const-wide/16 v4, 0xdac

    add-long/2addr v0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v6, " "

    const-string v7, "pageRenderd: "

    const/4 v8, 0x0

    const/4 v9, 0x0

    cmp-long v10, v0, v4

    if-lez v10, :cond_4

    .line 909
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 910
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-le v1, v4, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    :goto_0
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_3

    .line 912
    invoke-virtual {v0, v4, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5

    const/4 v10, -0x1

    if-eq v5, v10, :cond_2

    .line 913
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "finished checking bitmap at:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v4, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 914
    iput-wide v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    .line 915
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 916
    iput-object v8, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 917
    iput-boolean v9, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->checkRunning:Z

    .line 918
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->currentChapter:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lde/telekom/epub/utils/Benchmarker;->endPageTurn(IILjava/lang/String;)V

    .line 920
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-interface {v1, v2, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 925
    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 932
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "delta time passed, ignore check X_X, letz hope for the best"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    iput-wide v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->startedCheck:J

    .line 934
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 935
    iput-object v8, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 936
    iput-boolean v9, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->checkRunning:Z

    .line 937
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 938
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    :goto_2
    return-void
.end method

.method public onContentLoaded()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 949
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onContentLoaded"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onGetCFIForPage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_1

    const-string v0, "undefined"

    .line 881
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz p2, :cond_1

    .line 882
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 883
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onGetCFIForPage"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 884
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->handleCfi(Ljava/lang/String;Ljava/lang/String;)V

    .line 886
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2802(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Z)Z

    .line 887
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 888
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getPageCount()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {p1, p2, v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;->onContentOpened(Lde/telekom/epub/reader/model/Pagination;ILandroid/graphics/Bitmap;)V

    .line 889
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1302(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 892
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->checkRunning:Z

    if-nez p1, :cond_2

    .line 893
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->handleReadiumToBitmap()V

    goto :goto_0

    .line 897
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onGetCFIForPage: some cfi stuff was null.."

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onHighlightClicked(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1022
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onHighlightClicked"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onIsMediaOverlayAvailable(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 959
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onIsMediaOverlayAvailable"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onLinkClickEvent(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1012
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onLinkClickEvent"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onMediaOverlayStatusChanged(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 964
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onMediaOverlayStatusChanged"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onNormalClickEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1017
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onNormalClickEvent"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageLoaded()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 954
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onPageLoaded"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPaginationChanged(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 809
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 810
    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    .line 811
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 813
    :goto_0
    new-instance v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {v2}, Lde/telekom/epub/reader/model/Pagination;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    .line 815
    :try_start_0
    invoke-virtual {p0, p1, v1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->handleCurrentPagesInfo(Ljava/lang/String;II)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 817
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 819
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->getCFIForPage()V

    .line 820
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onPaginationChanged"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReaderInitialized()V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 790
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReaderInitialized"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 794
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/Crypto;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v4}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/Crypto;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;Ljava/lang/String;[B[B)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2402(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;)Ljava/lang/String;

    .line 795
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 797
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 799
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    .line 802
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v4

    invoke-static {v3, v4}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openBook(Lorg/readium/sdk/android/Package;Lorg/readium/sdk/android/launcher/model/ViewerSettings;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V

    return-void
.end method

.method public onSearchFinished(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1002
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onSearchFinished"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSearchProgress(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1007
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onSearchProgress"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSettingsApplied()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 944
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onSettingsApplied"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setLastPageDirection(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;)V
    .locals 0

    .line 785
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->pageDirection:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    return-void
.end method

.method public setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 781
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    return-void
.end method
