.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;
.super Ljava/lang/Thread;
.source "SettingsWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->onPostExecute(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 276
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
