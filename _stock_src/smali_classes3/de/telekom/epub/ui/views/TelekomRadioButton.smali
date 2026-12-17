.class public Lde/telekom/epub/ui/views/TelekomRadioButton;
.super Landroid/widget/RadioButton;
.source "TelekomRadioButton.java"


# instance fields
.field private origText:Ljava/lang/String;

.field private telekomTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 32
    sget-object p1, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 56
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 61
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 63
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object v0

    .line 66
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 68
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 70
    invoke-static {p1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createRadiobuttonDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public getOrigText()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomRadioButton;->origText:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 112
    iput-object v0, p0, Lde/telekom/epub/ui/views/TelekomRadioButton;->origText:Ljava/lang/String;

    .line 114
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomRadioButton;->origText:Ljava/lang/String;

    return-object v0
.end method

.method public setOrigText(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lde/telekom/epub/ui/views/TelekomRadioButton;->origText:Ljava/lang/String;

    return-void
.end method

.method public setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 3

    .line 81
    invoke-static {}, Lde/telekom/epub/utils/FontCache;->getInstance()Lde/telekom/epub/utils/FontCache;

    move-result-object p1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/views/TelekomRadioButton$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/TelekomRadioButton$1;-><init>(Lde/telekom/epub/ui/views/TelekomRadioButton;)V

    const-string v2, "fonts/bariol-regular.ttf"

    invoke-virtual {p1, v0, v2, v1}, Lde/telekom/epub/utils/FontCache;->getFont(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/utils/FontCache$FontCacheListener;)V

    return-void
.end method

.method public setTextStyle(I)V
    .locals 1

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomRadioButton;->telekomTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method
