.class Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;
.super Ljava/lang/Object;
.source "CoverImageProvider.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/provider/CoverImageProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CoverImageListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final cacheKey:Ljava/lang/String;

.field private final imageLoader:Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

.field final synthetic this$0:Lde/telekom/epub/provider/CoverImageProvider;


# direct methods
.method public constructor <init>(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p2, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->imageLoader:Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 48
    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onCallFailed() for uri: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$000(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 50
    instance-of v0, p1, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$100(Lde/telekom/epub/provider/CoverImageProvider;)Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 53
    :cond_0
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 54
    iget-object p1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->imageLoader:Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

    if-eqz p1, :cond_1

    .line 55
    invoke-interface {p1}, Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;->onImageLoadingFailed()V

    :cond_1
    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 61
    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onCallFinished() for uri: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$000(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 65
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$200(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$200(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 67
    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v1}, Lde/telekom/epub/provider/CoverImageProvider;->access$000(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v1}, Lde/telekom/epub/provider/CoverImageProvider;->access$300(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

    .line 69
    iget-object v3, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v3}, Lde/telekom/epub/provider/CoverImageProvider;->access$400(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 70
    new-instance v4, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;

    iget-object v5, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v4, v5, v0, v1}, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;-><init>(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;)V

    invoke-static {v4, v3}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    :cond_0
    if-eqz p1, :cond_1

    .line 74
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->this$0:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {v0}, Lde/telekom/epub/provider/CoverImageProvider;->access$100(Lde/telekom/epub/provider/CoverImageProvider;)Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->cacheKey:Ljava/lang/String;

    new-instance v2, Lde/telekom/epub/provider/cache/BitmapCacheValue;

    invoke-direct {v2, p1}, Lde/telekom/epub/provider/cache/BitmapCacheValue;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/provider/cache/BitmapCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V

    .line 75
    iget-object p1, p0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->imageLoader:Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

    if-eqz p1, :cond_2

    .line 76
    invoke-interface {p1}, Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;->onImageLoaded()V

    goto :goto_0

    :cond_1
    new-array p1, v2, [Ljava/lang/Object;

    const-string v0, "received image was null - ignore do not try again"

    .line 79
    invoke-static {v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 31
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
