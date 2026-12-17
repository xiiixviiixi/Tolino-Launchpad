.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->finishCaching(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

.field final synthetic val$onFinishedCleanup:Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
    .locals 0

    .line 365
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;->val$onFinishedCleanup:Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishedInterrupt()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "finishing cache (preloading) async !"

    .line 368
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 369
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->clear()V

    .line 370
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;->val$onFinishedCleanup:Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;

    invoke-interface {v0}, Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;->cleanupDone()V

    return-void
.end method
