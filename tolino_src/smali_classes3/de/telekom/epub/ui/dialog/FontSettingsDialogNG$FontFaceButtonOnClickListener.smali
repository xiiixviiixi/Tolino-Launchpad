.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;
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
    name = "FontFaceButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    .line 136
    instance-of v0, p1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 137
    check-cast p1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 138
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 139
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 142
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 143
    invoke-static {p1}, Lde/telekom/epub/ui/types/FontType;->forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 146
    invoke-static {p1}, Lde/telekom/epub/ui/types/FontType;->refreshFontSizeArray(Lde/telekom/epub/ui/types/FontType;)V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$500(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 161
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v2

    invoke-interface {p1, v0, v2, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 164
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setUI()V

    return-void
.end method
