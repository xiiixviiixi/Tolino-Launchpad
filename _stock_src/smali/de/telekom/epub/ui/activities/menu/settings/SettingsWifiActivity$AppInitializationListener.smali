.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppInitializationListener"
.end annotation


# instance fields
.field cancelListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->cancelListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 111
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
