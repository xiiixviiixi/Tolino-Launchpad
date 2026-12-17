.class Lde/telekom/epub/reader/cache/CacheManager$7;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;->getPreviousImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$7;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager$7;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 191
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$7;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/CacheManager;->access$102(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    .line 192
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$7;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 197
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$7;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void
.end method
