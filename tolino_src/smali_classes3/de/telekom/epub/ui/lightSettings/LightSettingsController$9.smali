.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initAutoColorSwitch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 363
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsAutoColor(Z)V

    .line 364
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    xor-int/lit8 v0, p2, 0x1

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$800(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V

    if-eqz p2, :cond_0

    .line 367
    invoke-static {}, Lde/telekom/epub/utils/CTMUtil;->getAutoColorTemperature()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 369
    iget-object p2, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$800(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1700(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method
