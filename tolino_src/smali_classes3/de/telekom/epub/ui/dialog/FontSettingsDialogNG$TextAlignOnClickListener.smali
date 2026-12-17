.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;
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
    name = "TextAlignOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V
    .locals 0

    .line 190
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    sget-object p1, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    goto :goto_0

    .line 198
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 199
    sget-object p1, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    goto :goto_0

    .line 200
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 201
    sget-object p1, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$500(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 206
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p1, v0, v1, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 208
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$1400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method
