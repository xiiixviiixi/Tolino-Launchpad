.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initLightOnOffSwitch()V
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

    .line 258
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 261
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightEnabled(Landroid/content/Context;Z)V

    .line 262
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V

    .line 265
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$500()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    .line 266
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 269
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$700()Z

    move-result p1

    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    .line 273
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$800(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V

    goto :goto_0

    .line 276
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$900(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result p1

    if-nez p1, :cond_2

    .line 277
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    const/4 p2, 0x1

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$800(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V

    :cond_2
    :goto_0
    return-void
.end method
