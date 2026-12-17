.class public Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;
.super Landroid/widget/ArrayAdapter;
.source "UserfontsListViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final context:Landroid/content/Context;

.field private fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private final values:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 1

    const v0, 0x7f0b0086

    .line 30
    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->context:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->values:[Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 42
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->context:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 43
    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v0, 0x7f0b0086

    const/4 v1, 0x0

    .line 44
    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f080283

    .line 45
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f080282

    .line 46
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/shamanland/fonticon/FontIconView;

    .line 47
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->values:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {p3, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object p3, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->values:[Ljava/lang/String;

    aget-object p1, p3, p1

    .line 51
    iget-object p3, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 52
    sget-object p3, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xiaobo UserfontsListViewAdapter displayName "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v2}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iget-object p3, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p3}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const-string p3, ""

    .line 56
    :goto_0
    invoke-virtual {p1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f0e02fa

    .line 57
    invoke-virtual {v0, p1}, Lcom/shamanland/fonticon/FontIconView;->setText(I)V

    goto :goto_1

    :cond_1
    const p1, 0x7f0e02f9

    .line 59
    invoke-virtual {v0, p1}, Lcom/shamanland/fonticon/FontIconView;->setText(I)V

    :goto_1
    return-object p2
.end method

.method public setFontSettings(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/UserfontsListViewAdapter;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-void
.end method
