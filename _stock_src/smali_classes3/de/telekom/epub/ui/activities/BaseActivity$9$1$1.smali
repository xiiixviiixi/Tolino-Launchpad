.class Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$9$1;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$9$1;)V
    .locals 0

    .line 1836
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1841
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$isOnlyBoshConnectionNeeded:Z

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-boolean v4, v4, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$showProgress:Z

    invoke-direct {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Void;

    const/4 v2, 0x0

    .line 1843
    check-cast v2, Ljava/lang/Void;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1845
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 1846
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1845
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastFailedWifiConnection(J)V

    .line 1847
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiConnected(Z)V

    return-void
.end method
