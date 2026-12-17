.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->onResume()V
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

    .line 1180
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1183
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method
