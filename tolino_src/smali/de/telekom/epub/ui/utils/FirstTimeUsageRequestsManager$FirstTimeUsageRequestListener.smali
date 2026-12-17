.class public interface abstract Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FirstTimeUsageRequestListener"
.end annotation


# virtual methods
.method public abstract onFtuFailed(Ljava/lang/Throwable;)V
.end method

.method public abstract onFtuRequestsFinished()V
.end method

.method public abstract onMoreThanOneCountryOptionsAvailable()V
.end method

.method public abstract onMoreThanOneResellerOptionsAvailable()V
.end method
