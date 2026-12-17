.class public Lde/telekom/epub/ui/views/TelekomTextView;
.super Landroid/widget/TextView;
.source "TelekomTextView.java"


# instance fields
.field private telekomTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 37
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setIncludeFontPadding(Z)V

    .line 38
    sget-object p1, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setIncludeFontPadding(Z)V

    .line 53
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 69
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/views/TelekomTextView;->setIncludeFontPadding(Z)V

    .line 70
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 84
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 86
    sget-object p2, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    .line 87
    invoke-virtual {p2}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getId()I

    move-result p2

    const/4 v0, 0x0

    .line 86
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object p2

    .line 89
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 91
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 3

    .line 102
    invoke-static {}, Lde/telekom/epub/utils/FontCache;->getInstance()Lde/telekom/epub/utils/FontCache;

    move-result-object p1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/views/TelekomTextView$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/TelekomTextView$1;-><init>(Lde/telekom/epub/ui/views/TelekomTextView;)V

    const-string v2, "fonts/bariol-regular.ttf"

    invoke-virtual {p1, v0, v2, v1}, Lde/telekom/epub/utils/FontCache;->getFont(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/utils/FontCache$FontCacheListener;)V

    return-void
.end method

.method public setTextStyle(I)V
    .locals 1

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomTextView;->telekomTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method
