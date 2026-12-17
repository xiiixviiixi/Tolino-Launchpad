.class Lde/telekom/epub/reader/cache/CacheManager$4;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;->getPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

.field final synthetic val$pageNumber:I


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$4;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    iput p2, p0, Lde/telekom/epub/reader/cache/CacheManager$4;->val$pageNumber:I

    iput-object p3, p0, Lde/telekom/epub/reader/cache/CacheManager$4;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Exception;)V
    .locals 0

    .line 126
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public invalidated()V
    .locals 3

    .line 103
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$4;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/CacheManager;->access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/reader/cache/CacheManager$4;->val$pageNumber:I

    new-instance v2, Lde/telekom/epub/reader/cache/CacheManager$4$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/cache/CacheManager$4$1;-><init>(Lde/telekom/epub/reader/cache/CacheManager$4;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->getCachedPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method public success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method
