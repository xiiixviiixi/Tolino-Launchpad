.class Lde/telekom/epub/reader/cache/CacheManager$2;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;->onNewViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$2;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Exception;)V
    .locals 0

    .line 73
    iget-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;->failed()V

    return-void
.end method

.method public invalidated()V
    .locals 0

    return-void
.end method

.method public success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$2;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/CacheManager;->access$102(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    .line 68
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;->done(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method
