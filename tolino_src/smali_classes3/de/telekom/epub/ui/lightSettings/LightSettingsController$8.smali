.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initBrightnessSeekbar()V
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

    .line 337
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 340
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p3, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I

    move-result p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightBrightness(Landroid/content/Context;I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 345
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$500()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 346
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 348
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$000(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
