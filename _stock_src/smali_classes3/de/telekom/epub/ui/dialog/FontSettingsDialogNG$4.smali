.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

.field final synthetic val$resetListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;)V
    .locals 0

    .line 732
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->val$resetListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 735
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$3700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 736
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->val$resetListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;

    iget-object p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->onClick(Landroid/view/View;)V

    .line 738
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$3702(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Z)Z

    return-void
.end method
