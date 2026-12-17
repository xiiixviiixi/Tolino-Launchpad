.class public Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;
.super Landroid/app/Dialog;
.source "DialogInBookLightSettings.java"


# instance fields
.field private lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

.field private lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    const v0, 0x7f0f01ae

    .line 22
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v0, 0x7f0b0088

    .line 23
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->setContentView(I)V

    const v0, 0x7f080284

    .line 24
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 27
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 28
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x4000400

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 30
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x800035

    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    .line 32
    new-instance v1, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings$1;-><init>(Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;)V

    .line 38
    new-instance v2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    const/4 v3, 0x1

    invoke-direct {v2, p1, v0, v1, v3}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;-><init>(Landroid/content/Context;Landroid/view/View;Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;Z)V

    iput-object v2, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    .line 39
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->handleOrientation(I)V

    return-void
.end method


# virtual methods
.method public handleOrientation(I)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v0, :cond_0

    const/16 v1, 0x8

    if-eq p1, v1, :cond_1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showNightmodeLandscapeUI(Z)V

    goto :goto_0

    .line 74
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showNightmodeLandscapeUI(Z)V

    :goto_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 44
    invoke-super {p0}, Landroid/app/Dialog;->onAttachedToWindow()V

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->updateUI()V

    return-void
.end method

.method protected onStart()V
    .locals 4

    .line 50
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getLightHardwareButtonReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    .line 53
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.FL_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 58
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->lightHardwareButtonReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method
