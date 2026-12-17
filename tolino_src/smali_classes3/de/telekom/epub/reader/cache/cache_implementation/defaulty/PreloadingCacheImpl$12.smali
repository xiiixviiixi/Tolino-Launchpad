.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

.field final synthetic val$vc:Lde/telekom/epub/reader/model/ViewingConfig;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    iput-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishedInterrupt()V
    .locals 3

    .line 312
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->clear()V

    .line 313
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$500(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method
