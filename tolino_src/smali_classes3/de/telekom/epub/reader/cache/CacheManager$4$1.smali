.class Lde/telekom/epub/reader/cache/CacheManager$4$1;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager$4;->invalidated()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/CacheManager$4;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager$4;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$4$1;->this$1:Lde/telekom/epub/reader/cache/CacheManager$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "received img "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$4$1;->this$1:Lde/telekom/epub/reader/cache/CacheManager$4;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/CacheManager$4;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/CacheManager;->access$102(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    .line 109
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$4$1;->this$1:Lde/telekom/epub/reader/cache/CacheManager$4;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/CacheManager$4;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 114
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CacheManager"

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
