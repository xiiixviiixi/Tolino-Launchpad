.class public interface abstract Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;
.super Ljava/lang/Object;
.source "PagingModeManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "JumpDone"
.end annotation


# virtual methods
.method public abstract onJumpFailed(Ljava/lang/Exception;)V
.end method

.method public abstract onJumpFinished(Lde/telekom/epub/reader/model/Pagination;)V
.end method
