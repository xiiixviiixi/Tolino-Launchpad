.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WlanFlightModeSwitchStateChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 301
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V
    .locals 0

    .line 301
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 4

    .line 305
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    .line 306
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    .line 307
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    xor-int/lit8 v2, p2, 0x1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;ZZ)V

    if-eq p2, v0, :cond_0

    .line 309
    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiActive(Z)V

    .line 310
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    new-array v0, v3, [Ljava/lang/Boolean;

    const/4 v1, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    if-eqz p2, :cond_0

    .line 312
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V

    :cond_0
    return-void
.end method
