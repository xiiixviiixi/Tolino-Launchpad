.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;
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

.field final synthetic val$manager:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$preload:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    iput-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$manager:Lde/telekom/epub/reader/cache/CacheManager;

    iput-object p4, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$preload:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    iput-object p5, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 5

    .line 103
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "non fb draw: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "mode was not running"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    .line 105
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 106
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enable2StepssuspendWithoutCancer(Landroid/content/Context;)V

    .line 107
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    .line 108
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "draw to fb: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0, p2, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$100(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/model/Pagination;)V

    .line 110
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "post fb: mode was not running"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p1, p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->postFB(I)Z

    .line 112
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;)V

    const-wide/16 v0, 0xa

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 2

    .line 122
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on noNewPage in start of function"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    new-instance v1, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;-><init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;Ljava/lang/Exception;)V

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$400(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V

    return-void
.end method
