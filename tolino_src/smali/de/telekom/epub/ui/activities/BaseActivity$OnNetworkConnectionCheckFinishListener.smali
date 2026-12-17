.class public interface abstract Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;
.super Ljava/lang/Object;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnNetworkConnectionCheckFinishListener"
.end annotation


# virtual methods
.method public abstract hasNetworkConnection()V
.end method

.method public abstract onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end method
