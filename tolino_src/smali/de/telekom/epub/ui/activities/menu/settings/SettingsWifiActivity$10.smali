.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateStateOfContinueFtuButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 1024
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 1028
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 1034
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    .line 1035
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 1036
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->startScan()Z

    return-void
.end method
