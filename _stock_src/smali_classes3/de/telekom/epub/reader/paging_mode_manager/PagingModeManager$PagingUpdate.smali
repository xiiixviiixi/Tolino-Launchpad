.class public interface abstract Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;
.super Ljava/lang/Object;
.source "PagingModeManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PagingUpdate"
.end annotation


# virtual methods
.method public abstract onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end method

.method public abstract onNoNewPage(Ljava/lang/Exception;)V
.end method
