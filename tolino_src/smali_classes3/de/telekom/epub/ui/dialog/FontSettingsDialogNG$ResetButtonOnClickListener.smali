.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;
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
    name = "ResetButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V
    .locals 0

    .line 235
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 239
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 240
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 241
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 242
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    .line 243
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    goto :goto_0

    .line 245
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 246
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 247
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 250
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p1, v0, v1, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 251
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setUI()V

    return-void
.end method
