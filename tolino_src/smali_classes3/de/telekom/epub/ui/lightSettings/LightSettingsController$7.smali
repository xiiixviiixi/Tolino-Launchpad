.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initExtendedBrightnessSwitch()V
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

    .line 311
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 314
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsBrightnessScalaExtended(Z)V

    .line 315
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;Z)V

    if-eqz p2, :cond_0

    .line 317
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$000(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 318
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1500(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 319
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1500(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
