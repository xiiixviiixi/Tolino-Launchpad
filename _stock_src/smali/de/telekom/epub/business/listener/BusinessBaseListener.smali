.class public interface abstract Lde/telekom/epub/business/listener/BusinessBaseListener;
.super Ljava/lang/Object;
.source "BusinessBaseListener.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResultType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onCallCanceled()V
.end method

.method public abstract onCallFailed(Ljava/lang/Throwable;)V
.end method

.method public abstract onCallFinished(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResultType;)V"
        }
    .end annotation
.end method
