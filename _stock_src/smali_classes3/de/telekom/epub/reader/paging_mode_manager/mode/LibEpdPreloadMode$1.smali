.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

.field final synthetic val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    iput-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 77
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "draw to fb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " and set to last pagination in fb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0, p2, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$100(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/model/Pagination;)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1}, Lde/telekom/epub/reader/model/Pagination;->getNewPaginationInstance(Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$202(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    .line 80
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$302(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 81
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;->pagingModeFinished()V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 2

    .line 86
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on noNewPage in preloadcallback"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    .line 88
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    new-instance v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;)V

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$400(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V

    return-void
.end method
