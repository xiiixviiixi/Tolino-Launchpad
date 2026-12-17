.class Lde/telekom/epub/reader/cache/CacheManager$5;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;->getPage(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$cfi:Ljava/lang/String;

.field final synthetic val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->val$cfi:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Exception;)V
    .locals 0

    .line 161
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public invalidated()V
    .locals 3

    .line 135
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/Pagination;-><init>()V

    .line 136
    iget-object v1, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->val$cfi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setCfi(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->val$cfi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setRmsdkCfi(Ljava/lang/String;)V

    .line 138
    iget-object v1, p0, Lde/telekom/epub/reader/cache/CacheManager$5;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/CacheManager;->access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/cache/CacheManager$5$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/cache/CacheManager$5$1;-><init>(Lde/telekom/epub/reader/cache/CacheManager$5;)V

    invoke-interface {v1, v0, v2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->getCachedPage(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method public success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method
