.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 115
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    iget-object v0, v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$manager:Lde/telekom/epub/reader/cache/CacheManager;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$1;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    iget-object v1, v1, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$preload:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/CacheManager;->getNextImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method
