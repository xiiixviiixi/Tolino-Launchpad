.class public interface abstract Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
.super Ljava/lang/Object;
.source "IRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnInitComplete"
.end annotation


# virtual methods
.method public abstract onContentOpened(Lde/telekom/epub/reader/model/Pagination;ILandroid/graphics/Bitmap;)V
.end method

.method public abstract onFailedContentOpening(Ljava/lang/String;)V
.end method

.method public abstract onRequestContentDeletion(Ljava/lang/String;)V
.end method
