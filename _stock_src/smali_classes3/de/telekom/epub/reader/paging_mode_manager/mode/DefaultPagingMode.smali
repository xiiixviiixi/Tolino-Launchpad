.class public Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;
.super Ljava/lang/Object;
.source "DefaultPagingMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;


# instance fields
.field private isRunning:Z

.field private lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->isRunning:Z

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    return-void
.end method

.method public getPriority()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 32
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->isRunning:Z

    return v0
.end method

.method public shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 2

    .line 37
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 38
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public shouldRunExclusive()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
    .locals 3

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->isRunning:Z

    .line 44
    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->lastReaderTouchEvent:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-virtual {v1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {v1, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 45
    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$1;

    invoke-direct {v1, p0, p2, p3}, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/reader/cache/CacheManager;->getNextImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 67
    :cond_0
    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;

    invoke-direct {v1, p0, p2, p3}, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/reader/cache/CacheManager;->getPreviousImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return v0
.end method

.method public terminate()V
    .locals 1

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->isRunning:Z

    return-void
.end method

.method public terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 1

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->isRunning:Z

    .line 100
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    return-void
.end method
