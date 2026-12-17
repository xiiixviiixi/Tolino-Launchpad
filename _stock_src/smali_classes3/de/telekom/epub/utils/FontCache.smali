.class public Lde/telekom/epub/utils/FontCache;
.super Ljava/lang/Object;
.source "FontCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/FontCache$FontCacheListener;
    }
.end annotation


# static fields
.field private static fcache:Lde/telekom/epub/utils/FontCache;

.field private static fontCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/FontCache;->fontCache:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/utils/FontCache;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/utils/FontCache;->fcache:Lde/telekom/epub/utils/FontCache;

    if-nez v0, :cond_0

    .line 24
    new-instance v0, Lde/telekom/epub/utils/FontCache;

    invoke-direct {v0}, Lde/telekom/epub/utils/FontCache;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/FontCache;->fcache:Lde/telekom/epub/utils/FontCache;

    .line 26
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/FontCache;->fcache:Lde/telekom/epub/utils/FontCache;

    return-object v0
.end method


# virtual methods
.method public getFont(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/utils/FontCache$FontCacheListener;)V
    .locals 1

    .line 37
    sget-object v0, Lde/telekom/epub/utils/FontCache;->fontCache:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    .line 40
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 42
    invoke-interface {p3, p1}, Lde/telekom/epub/utils/FontCache$FontCacheListener;->onFontLoadingFailed(Ljava/lang/Throwable;)V

    .line 44
    :goto_0
    sget-object p1, Lde/telekom/epub/utils/FontCache;->fontCache:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    :cond_0
    invoke-interface {p3, v0}, Lde/telekom/epub/utils/FontCache$FontCacheListener;->onFontLoaded(Landroid/graphics/Typeface;)V

    return-void
.end method
