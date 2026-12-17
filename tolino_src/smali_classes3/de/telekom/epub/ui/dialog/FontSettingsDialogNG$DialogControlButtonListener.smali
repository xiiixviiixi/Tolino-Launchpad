.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DialogControlButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V
    .locals 0

    .line 255
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 260
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2102(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 261
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const v0, 0x7f080342

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ViewSwitcher;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ViewSwitcher;->setDisplayedChild(I)V

    .line 262
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 264
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$602(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Ljava/lang/String;)Ljava/lang/String;

    .line 265
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->dismiss()V

    return-void
.end method
