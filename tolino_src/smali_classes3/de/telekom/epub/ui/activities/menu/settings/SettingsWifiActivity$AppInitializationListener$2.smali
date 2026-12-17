.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->val$fail:Ljava/lang/Throwable;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;->cancelListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
