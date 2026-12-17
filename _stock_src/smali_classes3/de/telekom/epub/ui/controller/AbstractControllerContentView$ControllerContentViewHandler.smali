.class public interface abstract Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;
.super Ljava/lang/Object;
.source "AbstractControllerContentView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/controller/AbstractControllerContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ControllerContentViewHandler"
.end annotation


# virtual methods
.method public abstract getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;
.end method

.method public abstract setActiveCallBean(Lde/telekom/epub/business/BusinessCall;)V
.end method

.method public abstract showExceptionDialog(Ljava/lang/Throwable;)V
.end method

.method public abstract updateContentList()V
.end method
