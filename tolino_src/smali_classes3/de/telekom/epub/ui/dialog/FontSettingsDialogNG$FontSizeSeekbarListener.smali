.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontSizeSeekbarListener"
.end annotation


# instance fields
.field progress:I

.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    return-void
.end method

.method private changeFontSize()V
    .locals 3

    .line 119
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getFontSizeCategoryFromElementsPosition(I)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 121
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v1

    .line 122
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 124
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public decreaseFontSize()V
    .locals 2

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/widget/SeekBar;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 106
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->changeFontSize()V

    :cond_0
    return-void
.end method

.method public increaseFontSize()V
    .locals 2

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/widget/SeekBar;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 114
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->changeFontSize()V

    :cond_0
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 89
    iput p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->progress:I

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;->changeFontSize()V

    return-void
.end method
