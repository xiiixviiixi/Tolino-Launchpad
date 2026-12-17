.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$2;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initFontSizeOptions()V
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

    .line 647
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$2;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 651
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$2;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$3200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->decreaseFontSize()V

    return-void
.end method
