.class public interface abstract Lde/telekom/epub/business/commands/ServiceCommand;
.super Ljava/lang/Object;
.source "ServiceCommand.java"


# virtual methods
.method public abstract cleanupAndClose()V
.end method

.method public abstract execute()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation
.end method

.method public abstract getUniqueIdentifier()Ljava/lang/String;
.end method
