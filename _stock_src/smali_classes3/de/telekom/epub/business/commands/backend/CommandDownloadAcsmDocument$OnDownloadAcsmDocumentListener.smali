.class public interface abstract Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;
.super Ljava/lang/Object;
.source "CommandDownloadAcsmDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnDownloadAcsmDocumentListener"
.end annotation


# virtual methods
.method public abstract onDownloadAcsmDocumentFailed(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
.end method

.method public abstract onDownloadAcsmDocumentFinished(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
.end method

.method public abstract onDownloadAcsmProgress(Ljava/lang/String;DD)V
.end method
