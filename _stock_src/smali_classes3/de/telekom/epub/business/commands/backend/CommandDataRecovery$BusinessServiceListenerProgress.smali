.class public interface abstract Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;
.super Ljava/lang/Object;
.source "CommandDataRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandDataRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BusinessServiceListenerProgress"
.end annotation


# virtual methods
.method public abstract onCallFailed(Ljava/lang/Throwable;)V
.end method

.method public abstract onCallFinished()V
.end method

.method public abstract onCallNext(III)V
.end method

.method public abstract onCallStart(I)V
.end method
