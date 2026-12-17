.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initBrightnessButtons()V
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

    .line 286
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 289
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$000(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 290
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$500()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 291
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 293
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1000()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-static {v1, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->access$1100(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method
