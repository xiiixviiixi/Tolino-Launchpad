.class public Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;
.super Ljava/lang/Object;
.source "JumpToCfiMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;


# instance fields
.field private cfi:Ljava/lang/String;

.field private isRunning:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->isRunning:Z

    .line 16
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->cfi:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    return-void
.end method

.method public getPriority()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->isRunning:Z

    return v0
.end method

.method public shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public shouldRunExclusive()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
    .locals 3

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->isRunning:Z

    .line 42
    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->cfi:Ljava/lang/String;

    new-instance v2, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode$1;

    invoke-direct {v2, p0, p2, p3}, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/reader/cache/CacheManager;->getPage(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return v0
.end method

.method public terminate()V
    .locals 1

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->isRunning:Z

    return-void
.end method

.method public terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 0

    .line 65
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    const/4 p1, 0x0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/JumpToCfiMode;->isRunning:Z

    return-void
.end method
