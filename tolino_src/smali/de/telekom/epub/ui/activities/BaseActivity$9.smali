.class Lde/telekom/epub/ui/activities/BaseActivity$9;
.super Ljava/lang/Thread;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field noRuns:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;

.field final synthetic val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

.field final synthetic val$isOnlyBoshConnectionNeeded:Z

.field final synthetic val$loginToCaptivePortal:Z

.field final synthetic val$loginToHotspot:Z

.field final synthetic val$showProgress:Z

.field final synthetic val$useHotspot:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V
    .locals 0

    .line 1801
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$loginToCaptivePortal:Z

    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$showProgress:Z

    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$useHotspot:Z

    iput-boolean p5, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$loginToHotspot:Z

    iput-boolean p6, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$isOnlyBoshConnectionNeeded:Z

    iput-object p7, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1808
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1809
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "start Thread of tryConnectWifiAndCheckNetworkConnectionAsync"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1811
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$loginToCaptivePortal:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isWalledGardenConnection()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1812
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$showProgress:Z

    if-eqz v0, :cond_1

    .line 1813
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 1815
    :cond_1
    new-instance v0, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "android.intent.action.VIEW"

    .line 1816
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "http://www.google.com/#captivePortal"

    .line 1817
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1818
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 1820
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->access$1302(Lde/telekom/epub/ui/activities/BaseActivity;Z)Z

    .line 1821
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isWalledGardenConnection()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->noRuns:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->noRuns:I

    const/16 v2, 0xb4

    if-ge v0, v2, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 1822
    invoke-static {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->access$1300(Lde/telekom/epub/ui/activities/BaseActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1823
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "noRuns="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->noRuns:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v2, 0x3e8

    .line 1825
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1827
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 1832
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$useHotspot:Z

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/BaseActivity$9;->val$loginToHotspot:Z

    new-instance v4, Lde/telekom/epub/ui/activities/BaseActivity$9$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/BaseActivity$9$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$9;)V

    invoke-virtual {v0, v2, v3, v1, v4}, Lde/telekom/epub/ui/activities/BaseActivity;->connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method
