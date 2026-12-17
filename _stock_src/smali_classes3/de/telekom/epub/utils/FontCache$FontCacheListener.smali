.class public interface abstract Lde/telekom/epub/utils/FontCache$FontCacheListener;
.super Ljava/lang/Object;
.source "FontCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/FontCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FontCacheListener"
.end annotation


# virtual methods
.method public abstract onFontLoaded(Landroid/graphics/Typeface;)V
.end method

.method public abstract onFontLoadingFailed(Ljava/lang/Throwable;)V
.end method
