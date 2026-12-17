.class public Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;


# static fields
.field private static final MIN_DELAY_BETWEEN_LIBEPD_PRELOAD_SCREEN_POSTS:I = 0x1f4


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private isRunning:Z

.field private lastBitmapInFrameBuffer:Landroid/graphics/Bitmap;

.field private lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

.field private lastPaginationInFrameBuffer:Lde/telekom/epub/reader/model/Pagination;

.field private lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

.field private rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    .line 39
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    .line 40
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->drawToFramebuffer(Landroid/graphics/Bitmap;Lde/telekom/epub/reader/model/Pagination;)V

    return-void
.end method

.method static synthetic access$202(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastPaginationInFrameBuffer:Lde/telekom/epub/reader/model/Pagination;

    return-object p1
.end method

.method static synthetic access$302(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastBitmapInFrameBuffer:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V

    return-void
.end method

.method static synthetic access$502(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEvent;
    .locals 0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    return-object p1
.end method

.method static synthetic access$602(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    return p1
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Lde/telekom/epub/reader/cache/CacheManager;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    return-object p0
.end method

.method private drawToFramebuffer(Landroid/graphics/Bitmap;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 150
    iget-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    if-eqz p2, :cond_0

    .line 151
    invoke-interface {p2}, Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;->getCurrentRotation()I

    move-result p2

    invoke-static {p1, p2}, Lde/telekom/epub/utils/ScreenHelper;->makeBitmapFramebufferFriendly(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    :cond_0
    return-void
.end method

.method private terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V
    .locals 2

    .line 191
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    .line 194
    iget-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/reader/cache/CacheManager;->getPreviousImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 213
    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 214
    iget-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Lde/telekom/epub/reader/cache/CacheManager;->requestCacheBoundsChange(II)V

    .line 215
    iput-boolean v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    .line 216
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    :goto_0
    const/4 p1, 0x1

    .line 218
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 219
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 220
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_1
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 187
    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    return-void
.end method

.method public getPriority()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    return v0
.end method

.method public shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 9

    .line 60
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    return v1

    .line 64
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {v0, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 65
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {v2, v3}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 66
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventStartTime()J

    move-result-wide v3

    iget-object v5, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-virtual {v5}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventEndTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1f4

    const/4 v7, 0x1

    cmp-long v8, v3, v5

    if-lez v8, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 67
    :goto_0
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    if-eqz v0, :cond_3

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    .line 68
    iget-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    if-eqz p1, :cond_2

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    if-eqz p1, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public shouldRunExclusive()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
    .locals 8

    .line 73
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    .line 74
    new-instance v4, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;

    invoke-direct {v4, p0, p3, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    .line 97
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    const/4 v6, 0x1

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v6, v1}, Lde/telekom/epub/reader/cache/CacheManager;->requestCacheBoundsChange(II)V

    .line 99
    iput-boolean v6, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    .line 100
    new-instance v7, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V

    invoke-virtual {p1, v7}, Lde/telekom/epub/reader/cache/CacheManager;->getNextImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 133
    :cond_0
    iget-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->LOG_TAG:Ljava/lang/String;

    const-string v0, "post fb: mode was running"

    invoke-static {p3, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    sget-object p3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p3, p3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p3}, Lde/telekom/epub/utils/ScreenHelper;->postFB(I)Z

    .line 135
    iget-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "non fb draw: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastPaginationInFrameBuffer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastPaginationInFrameBuffer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mode was running"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastPaginationInFrameBuffer:Lde/telekom/epub/reader/model/Pagination;

    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastBitmapInFrameBuffer:Landroid/graphics/Bitmap;

    invoke-interface {p2, p3, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 137
    invoke-virtual {p1, v4}, Lde/telekom/epub/reader/cache/CacheManager;->getNextImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return v6
.end method

.method public terminate()V
    .locals 2

    .line 158
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->isRunning:Z

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->lastCacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/CacheManager;->getPreviousImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    const/4 v0, 0x1

    .line 174
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 175
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 176
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_0
    return-void
.end method

.method public terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 1

    const/4 v0, 0x1

    .line 182
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V

    return-void
.end method
