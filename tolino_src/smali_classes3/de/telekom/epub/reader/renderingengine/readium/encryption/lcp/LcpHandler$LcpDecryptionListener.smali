.class public interface abstract Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;
.super Ljava/lang/Object;
.source "LcpHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LcpDecryptionListener"
.end annotation


# virtual methods
.method public abstract onDecryptionFailed()V
.end method

.method public abstract onDecryptionSuccessfulyFinished()V
.end method

.method public abstract onStatusCancelled()V
.end method

.method public abstract onStatusInactive()V
.end method

.method public abstract onStatusReturned()V
.end method

.method public abstract onStatusRevoked()V
.end method
