.class Lde/telekom/epub/reader/cache/CacheManager$1;
.super Ljava/lang/Object;
.source "CacheManager.java"

# interfaces
.implements Lde/telekom/epub/application/EPubApplication$OnLowMemListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/CacheManager;-><init>(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/CacheManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/CacheManager;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager$1;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLowMem()V
    .locals 3

    .line 49
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager$1;->this$0:Lde/telekom/epub/reader/cache/CacheManager;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/CacheManager;->access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->changeCacheBounds(II)V

    return-void
.end method
