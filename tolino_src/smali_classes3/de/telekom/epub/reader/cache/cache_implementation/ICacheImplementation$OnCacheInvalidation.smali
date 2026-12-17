.class public interface abstract Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;
.super Ljava/lang/Object;
.source "ICacheImplementation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCacheInvalidation"
.end annotation


# virtual methods
.method public abstract failed(Ljava/lang/Exception;)V
.end method

.method public abstract invalidated()V
.end method

.method public abstract success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end method
