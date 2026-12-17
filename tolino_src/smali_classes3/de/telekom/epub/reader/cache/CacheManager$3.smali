.class Lde/telekom/epub/reader/cache/CacheManager$3;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;->initCache(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;

.field final synthetic val$renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

.field final synthetic val$showLastCached:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->val$renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iput-object p3, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->val$showLastCached:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewCacheItemFromSdCard(ILde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 86
    iget-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/CacheManager;->access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    move-result-object p1

    if-nez p1, :cond_0

    .line 87
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 88
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->val$renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-direct {v1, v2, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;-><init>(Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Ljava/util/List;Lde/telekom/epub/reader/model/Pagination;)V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/CacheManager;->access$002(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    .line 90
    iget-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->val$showLastCached:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {p1, p2, p3}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$3;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/CacheManager;->access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method
