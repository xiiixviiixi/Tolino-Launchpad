.class public interface abstract Lde/telekom/epub/reader/paging_mode_manager/mode/IMode;
.super Ljava/lang/Object;
.source "IMode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;,
        Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;
    }
.end annotation


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract getPriority()I
.end method

.method public abstract isRunning()Z
.end method

.method public abstract shouldRun(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
.end method

.method public abstract shouldRunExclusive()Z
.end method

.method public abstract start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
.end method

.method public abstract terminate()V
.end method

.method public abstract terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
.end method
