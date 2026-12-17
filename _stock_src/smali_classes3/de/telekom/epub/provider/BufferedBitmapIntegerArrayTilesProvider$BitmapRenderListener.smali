.class Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;
.super Ljava/lang/Object;
.source "BufferedBitmapIntegerArrayTilesProvider.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BitmapRenderListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

.field private final tile:Lde/telekom/epub/dom/Tile;


# direct methods
.method public constructor <init>(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Lde/telekom/epub/dom/Tile;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p2, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    return-void
.end method

.method private putResultToCache(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 63
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->access$000(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;)Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    move-result-object v0

    monitor-enter v0

    .line 64
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-static {v1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->access$000(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;)Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    new-instance v3, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;

    invoke-direct {v3, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;-><init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V

    .line 65
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method private removeFuture()V
    .locals 2

    .line 71
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-object v0, v0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->unstartedFutures:Ljava/util/HashMap;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 43
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->removeFuture()V

    .line 45
    instance-of v0, p1, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    .line 48
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->notifyFailedListener(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V
    .locals 3

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->removeFuture()V

    .line 55
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-object v0, v0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 56
    invoke-direct {p0, p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->putResultToCache(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->this$0:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->tile:Lde/telekom/epub/dom/Tile;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->notifyListener(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 25
    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;->onCallFinished(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    return-void
.end method
