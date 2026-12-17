.class public interface abstract Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnError;
.super Ljava/lang/Object;
.source "IRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnError"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnError$OnNewTry;
    }
.end annotation


# virtual methods
.method public abstract onConnectionIssue(Ljava/lang/Exception;)V
.end method

.method public abstract onDecryptionError()V
.end method

.method public abstract onDecryptionPassWrong(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnError$OnNewTry;)V
.end method

.method public abstract onError(Ljava/lang/Exception;)V
.end method

.method public abstract onIOError(Ljava/lang/Exception;)V
.end method

.method public abstract onPageRenderingFailed(Ljava/lang/Exception;)V
.end method

.method public abstract onRenderingEngeineCrash(Ljava/lang/Exception;)V
.end method
