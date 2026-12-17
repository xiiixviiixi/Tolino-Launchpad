.class public Lde/telekom/epub/provider/CoverImageProvider;
.super Ljava/lang/Object;
.source "CoverImageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BitmapType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final ACTIVE_REQUEST_CAPACITY:I = 0x14

.field private static final CACHE_KEY_EXTENSION:Ljava/lang/String; = "_CoverImage"


# instance fields
.field private final activeRequests:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

.field private final cacheKeyQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final coverImageProviderQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;",
            ">;"
        }
    .end annotation
.end field

.field private final enhancedUrlQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    .line 26
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    .line 27
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    .line 28
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->coverImageProviderQueue:Ljava/util/LinkedList;

    .line 29
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->enhancedUrlQueue:Ljava/util/LinkedList;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/Set;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/provider/CoverImageProvider;)Lde/telekom/epub/provider/cache/BitmapCache;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/provider/CoverImageProvider;->coverImageProviderQueue:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/provider/CoverImageProvider;)Ljava/util/LinkedList;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/provider/CoverImageProvider;->enhancedUrlQueue:Ljava/util/LinkedList;

    return-object p0
.end method


# virtual methods
.method public getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 91
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v1

    .line 92
    invoke-virtual {v1, p1}, Lde/telekom/epub/persistence/BitmapManager;->hasBitmap(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    .line 95
    :try_start_0
    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v3

    .line 98
    :try_start_1
    invoke-static {v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 99
    iget-object v3, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v3}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 100
    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    .line 104
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_1
    return-object v0
.end method

.method public getFromBitmapManager(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 120
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v7

    .line 121
    invoke-virtual {v7, p1}, Lde/telekom/epub/persistence/BitmapManager;->hasBitmap(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v8, 0x0

    const/4 v9, -0x1

    if-ne p2, v9, :cond_1

    if-ne p3, v9, :cond_1

    .line 125
    :try_start_0
    invoke-virtual {v7, p1, v8}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 127
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v1

    .line 130
    :try_start_1
    invoke-static {v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 131
    iget-object v1, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    if-ne p2, v9, :cond_2

    if-ne p3, v9, :cond_2

    .line 133
    invoke-virtual {v7, p1, v8}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 135
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    .line 139
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_3
    return-object v0
.end method

.method public getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    .locals 1

    if-eqz p1, :cond_2

    if-eqz p7, :cond_0

    .line 224
    invoke-static {p1, p2}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p1

    .line 228
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p7, "x"

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p7, "_CoverImage"

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 229
    iget-object p7, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {p7, p2}, Lde/telekom/epub/provider/cache/BitmapCache;->get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;

    move-result-object p7

    if-nez p7, :cond_1

    .line 230
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p7, 0x1

    new-array p7, p7, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p7, v0

    const-string v0, "getImage()2 for uri: %s"

    .line 231
    invoke-static {v0, p7}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 232
    invoke-virtual {p0, p1, p4, p5, p6}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p7

    if-nez p7, :cond_3

    .line 234
    iget-object v0, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 235
    new-instance v0, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;

    invoke-direct {v0, p0, p2, p3}, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;-><init>(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;)V

    invoke-static {v0, p1, p4, p5, p6}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lde/telekom/epub/business/CommandCallBean;

    goto :goto_0

    :cond_1
    if-eqz p7, :cond_2

    .line 239
    invoke-virtual {p7}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object p7, p1

    check-cast p7, Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_2
    const/4 p7, 0x0

    :cond_3
    :goto_0
    return-object p7
.end method

.method public getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 157
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/provider/CoverImageProvider;->getImageScaled(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;ZII)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public getImageScaled(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;ZII)Landroid/graphics/Bitmap;
    .locals 3

    if-eqz p1, :cond_7

    if-eqz p4, :cond_0

    .line 165
    invoke-static {p1, p2}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p1

    .line 169
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "_CoverImage"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 170
    iget-object p4, p0, Lde/telekom/epub/provider/CoverImageProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {p4, p2}, Lde/telekom/epub/provider/cache/BitmapCache;->get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;

    move-result-object p4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p4, :cond_6

    .line 171
    iget-object v2, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    invoke-interface {v2, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    new-array p4, v0, [Ljava/lang/Object;

    aput-object p2, p4, v1

    const-string v2, "Cover/Reco getImage()1 for uri: %s"

    .line 173
    invoke-static {v2, p4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p4, -0x1

    if-ne p5, p4, :cond_1

    if-ne p6, p4, :cond_1

    .line 176
    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p4

    goto :goto_0

    .line 178
    :cond_1
    sget-object p4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, p1, p5, p6, p4}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p4

    :goto_0
    if-nez p4, :cond_4

    new-array p5, v1, [Ljava/lang/Object;

    const-string p6, "Cover/Reco bitmap not in cache"

    .line 182
    invoke-static {p6, p5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 184
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    invoke-interface {p5}, Ljava/util/Set;->size()I

    move-result p5

    const/4 p6, 0x7

    if-ge p5, p6, :cond_2

    .line 185
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->activeRequests:Ljava/util/Set;

    invoke-interface {p5, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 186
    new-instance p5, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;

    invoke-direct {p5, p0, p2, p3}, Lde/telekom/epub/provider/CoverImageProvider$CoverImageListener;-><init>(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;)V

    invoke-static {p5, p1}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    goto :goto_1

    .line 190
    :cond_2
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    invoke-virtual {p5, p2}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_4

    .line 192
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    invoke-virtual {p5}, Ljava/util/LinkedList;->size()I

    move-result p5

    const/4 p6, 0x6

    if-lt p5, p6, :cond_3

    .line 193
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    invoke-virtual {p5}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 194
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->coverImageProviderQueue:Ljava/util/LinkedList;

    invoke-virtual {p5}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 195
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->enhancedUrlQueue:Ljava/util/LinkedList;

    invoke-virtual {p5}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 198
    :cond_3
    iget-object p5, p0, Lde/telekom/epub/provider/CoverImageProvider;->cacheKeyQueue:Ljava/util/LinkedList;

    invoke-virtual {p5, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object p2, p0, Lde/telekom/epub/provider/CoverImageProvider;->coverImageProviderQueue:Ljava/util/LinkedList;

    invoke-virtual {p2, p3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 200
    iget-object p2, p0, Lde/telekom/epub/provider/CoverImageProvider;->enhancedUrlQueue:Ljava/util/LinkedList;

    invoke-virtual {p2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    if-eqz p4, :cond_5

    new-array p1, v0, [Ljava/lang/Object;

    .line 205
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p2

    div-int/lit16 p2, p2, 0x3e8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "Cover/Reco bitmap is in cache1, size is: %s kb"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "Cover/Reco bitmap is null "

    .line 207
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_6
    if-eqz p4, :cond_7

    .line 210
    invoke-virtual {p4}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object p4, p1

    check-cast p4, Landroid/graphics/Bitmap;

    new-array p1, v0, [Ljava/lang/Object;

    .line 211
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p2

    div-int/lit16 p2, p2, 0x3e8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "Cover/Reco bitmap is in cache, size is: %s kb"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_7
    const/4 p4, 0x0

    :goto_2
    return-object p4
.end method
