.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initPublishersDefaultCheckbox()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 745
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 748
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$3702(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Z)Z

    .line 749
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    return-void
.end method
