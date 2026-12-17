.class public Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
.super Ljava/lang/Object;
.source "CacheEntry.java"


# instance fields
.field private final pageInformation:Lde/telekom/epub/reader/model/Pagination;

.field private final renderedPage:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->pageInformation:Lde/telekom/epub/reader/model/Pagination;

    .line 14
    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->renderedPage:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public getPageInformation()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 18
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->pageInformation:Lde/telekom/epub/reader/model/Pagination;

    return-object v0
.end method

.method public getRenderedPage()Landroid/graphics/Bitmap;
    .locals 1

    .line 22
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->renderedPage:Landroid/graphics/Bitmap;

    return-object v0
.end method
