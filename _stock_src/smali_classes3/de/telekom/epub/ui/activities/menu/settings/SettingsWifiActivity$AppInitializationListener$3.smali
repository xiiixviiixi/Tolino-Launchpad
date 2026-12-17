.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 130
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    goto :goto_1

    .line 133
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method
