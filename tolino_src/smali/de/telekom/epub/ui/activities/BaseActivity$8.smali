.class Lde/telekom/epub/ui/activities/BaseActivity$8;
.super Ljava/lang/Thread;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->tryConnectWifi(ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;

.field final synthetic val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

.field final synthetic val$loginToHotspot:Z

.field final synthetic val$useHotspot:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V
    .locals 0

    .line 1681
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$useHotspot:Z

    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$loginToHotspot:Z

    iput-object p4, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1686
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1687
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$useHotspot:Z

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$loginToHotspot:Z

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/BaseActivity$8$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$8;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/BaseActivity;->connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1723
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1724
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$useHotspot:Z

    if-nez v1, :cond_1

    .line 1725
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 1726
    new-instance v0, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;-><init>()V

    .line 1728
    :cond_1
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$loginToHotspot:Z

    if-eqz v1, :cond_2

    .line 1729
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/hotspot/HotSpot;->login()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1730
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 1731
    new-instance v0, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    .line 1736
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/BaseActivity$8$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity$8$2;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$8;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
