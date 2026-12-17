.class public interface abstract Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;
.super Ljava/lang/Object;
.source "RMEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/dom/rmsdk/RMEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RMDRMWorkflowListener"
.end annotation


# virtual methods
.method public abstract onWorkflowDocumentWritten(Ljava/lang/String;)V
.end method

.method public abstract onWorkflowDone(Ljava/lang/String;Z)V
.end method

.method public abstract onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V
.end method
