.class public Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;
.super Ljava/lang/Object;
.source "PagingModeManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;,
        Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;,
        Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;
    }
.end annotation


# static fields
.field public static final PRIORITY_HIGH:I = 0x3

.field public static final PRIORITY_LOW:I = 0x1

.field public static final PRIORITY_MEDIUM:I = 0x2


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private blockPaging:Z

.field private cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

.field private currentPage:Lde/telekom/epub/reader/model/Pagination;

.field private lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

.field private pagingFinished:Z

.field private pagingModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;",
            ">;"
        }
    .end annotation
.end field

.field private pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

.field private timeoutHandler:Landroid/os/Handler;

.field private timeoutResetRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    .line 60
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    .line 61
    iput-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 62
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    .line 63
    iput-object p4, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    .line 64
    invoke-direct {p0, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->initModes(Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->update(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    return-void
.end method

.method private filterEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 7

    .line 228
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/CacheManager;->isReady()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 231
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 232
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    return v2

    .line 235
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventStartTime()J

    move-result-wide v3

    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventEndTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0xc8

    cmp-long p1, v3, v5

    if-gez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private initModes(Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;)V
    .locals 2

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    .line 85
    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;

    invoke-direct {v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-direct {v1, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;-><init>(Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$2;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private initPageturnTimeout()V
    .locals 2

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->timeoutHandler:Landroid/os/Handler;

    .line 70
    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->timeoutResetRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private update(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
    .locals 6

    if-eqz p1, :cond_2

    .line 255
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 256
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 257
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    invoke-interface {v2, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 258
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 260
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->LOG_TAG:Ljava/lang/String;

    const-string v3, "paging just started \\_/"

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "started paging mode with prio: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    invoke-interface {v4}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->getPriority()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    iget-object v3, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    iget-object v4, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    new-instance v5, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;

    invoke-direct {v5, p0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V

    invoke-interface {v2, v3, v4, v5}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z

    .line 270
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    invoke-interface {v2}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->shouldRunExclusive()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 273
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    invoke-interface {v2, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    invoke-interface {v2}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 274
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public clearCacheForNextAction(Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 1

    .line 168
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/CacheManager;->clearCache(Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method public getCurrentPage()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 251
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/CacheManager;->getCurrentPage()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    return-object v0
.end method

.method public inform(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
    .locals 2

    .line 98
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->filterEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    if-nez v0, :cond_0

    .line 99
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->update(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    goto :goto_0

    .line 101
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inform() -> paging touch was skipped! pagingFinished = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", blockPaging = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public informViewerSettingsChange(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
    .locals 2

    const/4 v0, 0x1

    .line 207
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    .line 208
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/reader/cache/CacheManager;->onNewViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V

    return-void
.end method

.method public isReady()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onReadingFinished(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
    .locals 2

    .line 241
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/CacheManager;->getCurrentPage()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    const/4 v0, 0x0

    .line 242
    iput-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    .line 243
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    .line 244
    invoke-interface {v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->destroy()V

    goto :goto_0

    .line 247
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/CacheManager;->finish(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V

    return-void
.end method

.method public requestJumpToCfi(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "requestJumpToCfi %s"

    .line 202
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 203
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToCfi(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V

    return-void
.end method

.method public requestJumpToCfi(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v2, "requestJumpToCfi %s"

    .line 172
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 173
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    if-nez v0, :cond_0

    .line 174
    iput-boolean v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 175
    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;

    invoke-direct {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V

    new-instance p2, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$7;

    invoke-direct {p2, p0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$7;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V

    invoke-virtual {v0, p1, v1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z

    :cond_0
    return-void
.end method

.method public requestJumpToPage(I)V
    .locals 3

    .line 155
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->blockPaging:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 156
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 157
    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToPageMode;

    invoke-direct {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToPageMode;-><init>(I)V

    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->cacheManager:Lde/telekom/epub/reader/cache/CacheManager;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingUpdate:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    new-instance v2, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$5;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$5;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToPageMode;->start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z

    :cond_0
    return-void
.end method

.method public stopAllPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "stopAllPagingModes() called /\\"

    .line 107
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 109
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    .line 110
    invoke-interface {v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$3;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    invoke-interface {v1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 124
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 125
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    return-void
.end method

.method public stopPreloadingPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "stopPreloadingPagingModesAsync() called /\\"

    .line 129
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 130
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 131
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingModes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;

    .line 132
    invoke-interface {v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 134
    instance-of v2, v1, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    if-eqz v2, :cond_0

    .line 135
    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;-><init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    invoke-interface {v1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->pagingFinished:Z

    .line 151
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    return-void
.end method
