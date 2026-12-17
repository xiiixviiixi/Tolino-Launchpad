.class public interface abstract Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;
.super Ljava/lang/Object;
.source "RMEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/dom/rmsdk/RMEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RMRenderEventListener"
.end annotation


# virtual methods
.method public abstract onErrorOccured(I)V
.end method

.method public abstract onInternalNavigation()V
.end method

.method public abstract onMouseLocationInfo(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;)V
.end method

.method public abstract onNavigateToUrl(Ljava/lang/String;)V
.end method

.method public abstract onRequestRepaint()V
.end method

.method public abstract setNotify(Z)V
.end method

.method public abstract setOnRightSide(Z)V
.end method
