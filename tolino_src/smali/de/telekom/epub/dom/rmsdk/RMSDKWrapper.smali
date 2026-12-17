.class public Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;
.super Ljava/lang/Object;
.source "RMSDKWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/dom/rmsdk/RMSDKWrapper$HitTestFlags;
    }
.end annotation


# static fields
.field public static final LOG_LEVEL_ERROR:I = 0x1

.field public static final LOG_LEVEL_NONE:I = 0x0

.field public static final LOG_LEVEL_VERBOSE:I = 0x4

.field public static final LOG_LEVEL_WARNING:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;

.field public static fontParent:Ljava/lang/String;

.field private static instance:Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;


# instance fields
.field private final info_ptr:I

.field private isLoading:Z

.field private rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 75
    const-class v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 76
    sput-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->instance:Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    .line 83
    sput-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->fontParent:Ljava/lang/String;

    :try_start_0
    const-string v0, "adobe"

    .line 89
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 92
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    if-ltz v1, :cond_0

    .line 93
    sget-object v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "System.loadLibrary(\"adobe\")"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->info_ptr:I

    .line 116
    iput-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isLoading:Z

    .line 120
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 121
    sget-object v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "*******************INIT RMSDKWrapper (JAVA SIDE)*************************"

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    if-ne v1, v2, :cond_1

    const/4 v0, 0x4

    .line 126
    invoke-virtual {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLogLevel(I)V

    goto :goto_0

    .line 127
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    if-ltz v1, :cond_2

    const/4 v0, 0x1

    .line 128
    invoke-virtual {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLogLevel(I)V

    goto :goto_0

    .line 130
    :cond_2
    invoke-virtual {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLogLevel(I)V

    .line 134
    :goto_0
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    invoke-direct {v0}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    .line 137
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->initHost(Lde/telekom/epub/dom/rmsdk/RMEventHandler;Ljava/lang/String;)V

    const-string v0, "file:///"

    .line 140
    invoke-virtual {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontParent(Ljava/lang/String;)V

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setDictParent(Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;
    .locals 2

    const-class v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    monitor-enter v0

    .line 104
    :try_start_0
    sget-object v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->instance:Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    if-nez v1, :cond_0

    .line 105
    new-instance v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    invoke-direct {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;-><init>()V

    sput-object v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->instance:Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    .line 108
    :cond_0
    sget-object v1, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->instance:Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public synchronized native activateApp(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public synchronized native addHighlight(IJJ)I
.end method

.method public synchronized native changeHighlight(IJJLjava/lang/String;)I
.end method

.method public declared-synchronized checkForLinkAndReturnPageNumber(Lde/telekom/epub/ui/drawable/PageDrawable;II)D
    .locals 5

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 202
    :try_start_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentPage()D

    move-result-wide v0

    .line 205
    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->getPageNumber()D

    move-result-wide v2

    .line 206
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 208
    invoke-virtual {p1, p2, p3}, Lde/telekom/epub/ui/drawable/PageDrawable;->convertCoords(II)Landroid/graphics/Point;

    move-result-object p1

    .line 210
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p2, p3, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->handleClick(II)Z

    .line 211
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentPage()D

    move-result-wide p1

    .line 213
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p3

    invoke-virtual {p3, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 215
    invoke-static {v2, v3, p1, p2}, Lde/telekom/epub/utils/MathUtils;->equals(DD)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_0

    .line 216
    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_0
    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    .line 219
    monitor-exit p0

    return-wide p1
.end method

.method public synchronized native closeDocument()V
.end method

.method public synchronized native deactivateApp()V
.end method

.method public synchronized native disablePagingModeFlowPages()V
.end method

.method public synchronized native enablePagingModeFlowPages()V
.end method

.method public synchronized native findText(Ljava/lang/String;J)[J
.end method

.method public synchronized native findTextBetween(Ljava/lang/String;JJ)[J
.end method

.method public synchronized native freeBitmap(Ljava/nio/ByteBuffer;)V
.end method

.method public synchronized native fulfill(Ljava/lang/String;)Z
.end method

.method public synchronized native getActivationUsernames()[Ljava/lang/String;
.end method

.method public synchronized native getAuthor()Ljava/lang/String;
.end method

.method public synchronized native getBboxOfLocations(JJZLandroid/graphics/RectF;)Z
.end method

.method public synchronized native getCompleteText()Ljava/lang/String;
.end method

.method public synchronized native getCoordinatesOfLocations(JJZLandroid/graphics/RectF;)Z
.end method

.method public synchronized native getCreationDate()Ljava/lang/String;
.end method

.method public synchronized native getCurrentHeight()D
.end method

.method public synchronized native getCurrentLocation()J
.end method

.method public synchronized native getCurrentPage()D
.end method

.method public synchronized native getCurrentWidth()D
.end method

.method public synchronized native getDeviceFingerPrint()Ljava/lang/String;
.end method

.method public synchronized native getEndOfDocument()J
.end method

.method public synchronized native getExpirationDate()J
.end method

.method public synchronized native getExternalLinkCount()I
.end method

.method public synchronized native getExternalLinkTarget(DD)Ljava/lang/String;
.end method

.method public synchronized native getLanguage()Ljava/lang/String;
.end method

.method public synchronized native getLinkCount()I
.end method

.method public synchronized native getLinkTargetLocation(DD)J
.end method

.method public synchronized native getLoanID()Ljava/lang/String;
.end method

.method public synchronized native getLocationFromBookmark(Ljava/lang/String;)J
.end method

.method public synchronized native getLocationFromPagePosition(D)J
.end method

.method public synchronized native getLogLevel()I
.end method

.method public synchronized native getMiddleOfLocations(JJZLandroid/graphics/PointF;)Z
.end method

.method public synchronized native getPageCount()D
.end method

.method public declared-synchronized getPageDimension(D)Lde/telekom/epub/dom/PageDimension;
    .locals 8

    monitor-enter p0

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_1

    .line 436
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ltz v0, :cond_0

    .line 437
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "::getPageDimension(page="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, ") DISCARDING INVALID PAGE"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 p1, 0x0

    .line 439
    monitor-exit p0

    return-object p1

    .line 442
    :cond_1
    :try_start_1
    new-instance v7, Lde/telekom/epub/dom/PageDimension;

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    move-object v0, v7

    move-wide v1, p1

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/dom/PageDimension;-><init>(DDD)V

    .line 443
    invoke-virtual {p0, p1, p2, v7}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->nativeGetPageDimension(DLde/telekom/epub/dom/PageDimension;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 444
    monitor-exit p0

    return-object v7

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getRMEventHandler()Lde/telekom/epub/dom/rmsdk/RMEventHandler;
    .locals 1

    .line 461
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    return-object v0
.end method

.method public synchronized native getRangeInfo(JJ)J
.end method

.method public synchronized native getScreenBeginning()J
.end method

.method public synchronized native getScreenEnd()J
.end method

.method public synchronized native getScreenLocations()[J
.end method

.method public synchronized native getScreenText()Ljava/lang/String;
.end method

.method public synchronized native getScreenTextBetweenPages(DD)Ljava/lang/String;
.end method

.method public synchronized native getText(JJ)Ljava/lang/String;
.end method

.method public synchronized native getTitle()Ljava/lang/String;
.end method

.method public synchronized native getToc()Lde/telekom/epub/dom/rmsdk/RMTocItem;
.end method

.method public synchronized native getVersion()Ljava/lang/String;
.end method

.method public declared-synchronized gotoLocation(Lde/telekom/epub/dom/interfaces/Location;)V
    .locals 2

    monitor-enter p0

    .line 519
    :try_start_0
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 520
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 521
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->nativeGotoLocation(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 523
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public synchronized native gotoPage(D)V
.end method

.method public synchronized native handleClick(II)Z
.end method

.method public synchronized native hitTest(DDI)J
.end method

.method public synchronized native initHost(Lde/telekom/epub/dom/rmsdk/RMEventHandler;Ljava/lang/String;)V
.end method

.method public synchronized native isAtBeginning()Z
.end method

.method public synchronized native isAtEnd()Z
.end method

.method public isLoading()Z
    .locals 1

    .line 545
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isLoading:Z

    return v0
.end method

.method public loadAdobeACSM(Ljava/lang/String;Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)Z
    .locals 1

    .line 557
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    invoke-virtual {v0, p2}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->addDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V

    .line 560
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->fulfill(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public loadAssetCTM()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 594
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 595
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ctm.csv"

    .line 601
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_CTM_CURVE:Ljava/io/File;

    .line 602
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 604
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v5, "cannot copy "

    const-string v6, " to: "

    const-string v7, "copying "

    if-nez v4, :cond_1

    .line 605
    :try_start_1
    sget-object v4, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    invoke-static {v3, v2}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 608
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 612
    :cond_1
    :goto_0
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 615
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x10

    if-ne v1, v2, :cond_4

    const-string v1, "ctm-limits.txt"

    .line 617
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_CTM_REDUCTION:Ljava/io/File;

    .line 618
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 620
    :try_start_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    .line 621
    sget-object v3, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    invoke-static {v0, v2}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 624
    :cond_2
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 628
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_2

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 629
    throw v1

    :catchall_1
    move-exception v0

    .line 612
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 613
    throw v0

    :cond_4
    :goto_2
    return-void
.end method

.method public loadAssetCss(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_CSSDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 574
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 575
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 576
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 579
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "css/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 581
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    .line 582
    :cond_0
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copying css to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    invoke-static {p1, v1}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 589
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    .line 585
    :cond_2
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "failed copying css files for adobe RMSDK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 589
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 590
    throw v0
.end method

.method public loadAssetFont(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ".png"

    .line 645
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 647
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fonts"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 648
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    .line 649
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 648
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 650
    :cond_1
    new-instance v1, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_FONTSDIR:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 652
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 655
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fonts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 657
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    .line 659
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copying font to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 660
    invoke-static {p1, v1}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 662
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "cannot copy font files for adobe RMSDK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 666
    :cond_3
    :goto_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 667
    throw v0
.end method

.method public loadAssetHyphenDict(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 680
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 681
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 682
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 684
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hyphenDicts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 686
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    .line 687
    :cond_0
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copying hyphenDict to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 688
    invoke-static {p1, v1}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 694
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    .line 690
    :cond_2
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "failed copying hypenDict files for adobe RMSDK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 694
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 695
    throw v0
.end method

.method public loadAssetsIfNecessary()V
    .locals 7

    const/4 v0, 0x1

    .line 703
    iput-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isLoading:Z

    .line 705
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 708
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 709
    sget-object v2, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "creating fonts dir and copying font assets..."

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    :cond_0
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_FONTSDIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    const-string v2, "fonts"

    .line 712
    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    const-string v6, "bariol"

    .line 714
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string/jumbo v6, "size_large.csv"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_HAS_ENLARGEMENT_MODE()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 715
    :cond_1
    invoke-virtual {p0, v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetFont(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v2

    .line 719
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 720
    sget-object v3, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "failed copying font assets"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 726
    :cond_3
    :try_start_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 727
    sget-object v2, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "copying ctm..."

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetCTM()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 731
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 732
    sget-object v3, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "failed copying ctm"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 738
    :cond_5
    :goto_1
    :try_start_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 739
    sget-object v2, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "copying hyphenation dictionaries..."

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    :cond_6
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    const-string v2, "hyphenDicts"

    .line 742
    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_7

    aget-object v4, v0, v3

    .line 743
    invoke-virtual {p0, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetHyphenDict(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    .line 746
    :try_start_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 747
    sget-object v2, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "failed copying hyphenDicts"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 750
    :cond_7
    iput-boolean v1, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isLoading:Z

    return-void

    :goto_3
    iput-boolean v1, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isLoading:Z

    .line 751
    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public synchronized native loanReturn(Ljava/lang/String;)Z
.end method

.method public loanReturn(Ljava/lang/String;Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)Z
    .locals 1

    .line 276
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->rmEventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    invoke-virtual {v0, p2}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->addDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V

    .line 277
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loanReturn(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public synchronized native nativeGetAllPageDimensions([Lde/telekom/epub/dom/PageDimension;)V
.end method

.method public synchronized native nativeGetPageDimension(DLde/telekom/epub/dom/PageDimension;)V
.end method

.method protected synchronized native nativeGotoLocation(J)V
.end method

.method public synchronized native nextScreen()V
.end method

.method public synchronized native openDocument(Ljava/lang/String;Z)Z
.end method

.method public synchronized native openDocumentWithKeyAndIV(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
.end method

.method public synchronized native openDocumentWithPassword(Ljava/lang/String;Ljava/lang/String;Z)Z
.end method

.method public synchronized native openKoboDocument(Ljava/lang/String;Ljava/util/Map;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation
.end method

.method public synchronized native previousScreen()V
.end method

.method public synchronized native removeHighlight(II)V
.end method

.method public synchronized native render(IIIIIZ)[I
.end method

.method public synchronized native renderDirectly(Ljava/nio/ByteBuffer;IIIIIZ)V
.end method

.method public synchronized native renderPage(DIIIIIZ)[I
.end method

.method public synchronized native renderPageDirectly(Ljava/nio/ByteBuffer;DIIIIIZ)V
.end method

.method public synchronized native renderTarget([IIIIIIZ)[I
.end method

.method public synchronized native resetZoom()V
.end method

.method public synchronized native selectWord(JILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public synchronized native selectWordWithoutImage(JILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public synchronized native setCssContent(Ljava/lang/String;)V
.end method

.method public synchronized native setDefaultFont()V
.end method

.method public synchronized native setDictParent(Ljava/lang/String;)V
.end method

.method public synchronized native setFontOverride(Ljava/lang/String;)V
.end method

.method public synchronized native setFontParent(Ljava/lang/String;)V
.end method

.method public setFontType(Lde/telekom/epub/ui/types/FontType;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 875
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    if-eq p1, v0, :cond_0

    .line 876
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    const-string v0, "-ua-default"

    invoke-virtual {p1, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontType(Ljava/lang/String;)V

    goto :goto_0

    .line 878
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontType(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public synchronized native setFontType(Ljava/lang/String;)V
.end method

.method synchronized native setFontsize(D)V
.end method

.method public declared-synchronized setFontsizeScaled(D)V
    .locals 2

    monitor-enter p0

    .line 870
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v0

    mul-double p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontsize(D)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 871
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public synchronized native setHighlightColor(IILjava/lang/String;)V
.end method

.method public synchronized native setLineHeight(D)V
.end method

.method public setLineHeight(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 5

    .line 890
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 891
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setLineHeight()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p1, :cond_5

    .line 893
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 894
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getLineHeightArray()[I

    move-result-object v0

    if-eqz v0, :cond_5

    .line 895
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 909
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v0

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    if-eqz v0, :cond_4

    .line 910
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 911
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getLineHeightArray()[I

    move-result-object p1

    const/4 v0, 0x2

    aget p1, p1, v0

    :goto_0
    int-to-double v3, p1

    goto :goto_1

    .line 912
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 913
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getLineHeightArray()[I

    move-result-object p1

    const/4 v0, 0x1

    aget p1, p1, v0

    goto :goto_0

    .line 914
    :cond_2
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 915
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getLineHeightArray()[I

    move-result-object p1

    const/4 v0, 0x0

    aget p1, p1, v0

    goto :goto_0

    .line 916
    :cond_3
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    :cond_4
    move-wide v3, v1

    .line 920
    :goto_1
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    div-double/2addr v3, v1

    invoke-virtual {p1, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLineHeight(D)V

    :cond_5
    return-void
.end method

.method public synchronized native setLogLevel(I)V
.end method

.method public synchronized native setMargins(DDDD)V
.end method

.method synchronized native setParams(DDZDDDDDZ)V
.end method

.method public setParamsScaled(DDZDDDDDZ)V
    .locals 17

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p10

    move-wide/from16 v12, p12

    move/from16 v16, p16

    .line 977
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v14

    mul-double v14, v14, p14

    .line 976
    invoke-virtual/range {v0 .. v16}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setParams(DDZDDDDDZ)V

    return-void
.end method

.method public synchronized native setSelectionColor(Ljava/lang/String;)V
.end method

.method public synchronized native setTextAlign(Ljava/lang/String;)V
.end method

.method public setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V
    .locals 1

    .line 988
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    if-eq p1, v0, :cond_0

    .line 989
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setTextAlign(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public synchronized native setViewport(DDZ)V
.end method

.method public synchronized native showPageNumbers(Z)V
.end method

.method public synchronized native updateSelection(JJILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public synchronized native updateSelectionWithoutImage(JJILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method
