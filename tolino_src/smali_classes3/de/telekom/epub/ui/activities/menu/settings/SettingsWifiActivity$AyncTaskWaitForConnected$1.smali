.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;
.super Ljava/lang/Thread;
.source "SettingsWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->onPostExecute(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 196
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isWalledGardenConnection()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 197
    sput-boolean v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isDuringWalledGardenLogin:Z

    .line 198
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const-class v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.action.VIEW"

    .line 199
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "http://www.google.com/#captivePortal"

    .line 200
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 201
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
