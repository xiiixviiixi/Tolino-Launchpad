.class public interface abstract Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;
.super Ljava/lang/Object;
.source "IRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LcpDecryptionHandler"
.end annotation


# virtual methods
.method public abstract getDecryptedFile([BLjava/lang/String;)[B
.end method

.method public abstract getEncryptionKey(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;)V
.end method

.method public abstract isReady()Z
.end method
