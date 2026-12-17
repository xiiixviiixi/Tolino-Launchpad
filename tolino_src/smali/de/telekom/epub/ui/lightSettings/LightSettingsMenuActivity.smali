.class public Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;
.super Landroid/app/Activity;
.source "LightSettingsMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;
    }
.end annotation


# instance fields
.field private lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

.field private lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

.field private screenRefreshReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    # Legacy fullscreen: no title bar + FLAG_FULLSCREEN before super
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z
    const/16 v1, 0x400
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0023

    .line 27
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->setContentView(I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    const p1, 0x7f080072

    .line 28
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 29
    new-instance v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$1;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;)V

    .line 35
    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v0, v2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;-><init>(Landroid/content/Context;Landroid/view/View;Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;Z)V

    iput-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 40
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    # Keep legacy fullscreen after returning from other apps
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x400
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->updateUI()V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 46
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getLightHardwareButtonReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    .line 49
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.FL_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 52
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "de.telekom.epub.action.OVERLAY_ATTACHED"

    .line 53
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.action.OVERLAY_DETACHED"

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.EINK_REFRESH"

    .line 55
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 56
    new-instance v1, Lde/telekom/epub/epd/ScreenRefreshReceiver;

    invoke-direct {v1, p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;-><init>(Landroid/app/Activity;)V

    iput-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    .line 57
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 62
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 67
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 68
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1
    return-void
.end method
