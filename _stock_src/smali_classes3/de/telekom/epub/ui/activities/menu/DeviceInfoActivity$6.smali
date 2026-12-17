.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initUpdateButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 568
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$1302(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Z)Z

    .line 569
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v2

    .line 570
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;

    const/4 p1, 0x0

    invoke-direct {v4, v0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;)V

    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
