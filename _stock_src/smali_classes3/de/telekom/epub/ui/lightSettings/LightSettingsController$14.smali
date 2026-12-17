.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initNightModeTouch()V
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

    .line 465
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 469
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$2100(Lde/telekom/epub/ui/lightSettings/LightSettingsController;Z)V

    .line 470
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setNightModeEnabled(Z)V

    .line 471
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$2200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomRadioButton;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 472
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$2300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 473
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$2400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    :cond_0
    return-void
.end method
