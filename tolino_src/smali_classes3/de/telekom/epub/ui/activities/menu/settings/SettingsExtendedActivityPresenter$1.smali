.class Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$1;
.super Ljava/lang/Object;
.source "SettingsExtendedActivityPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleVisualImpairedModeCheckedChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 234
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->switchFlightMode(ZLandroid/content/Context;)V

    return-void
.end method
