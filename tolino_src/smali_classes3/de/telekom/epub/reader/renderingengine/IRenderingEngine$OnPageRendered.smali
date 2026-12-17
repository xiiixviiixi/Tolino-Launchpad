.class public interface abstract Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;
.super Ljava/lang/Object;
.source "IRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPageRendered"
.end annotation


# virtual methods
.method public abstract pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end method

.method public abstract renderingFailed(Ljava/lang/Exception;)V
.end method
