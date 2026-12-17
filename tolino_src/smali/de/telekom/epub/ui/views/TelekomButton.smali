.class public Lde/telekom/epub/ui/views/TelekomButton;
.super Landroid/widget/Button;
.source "TelekomButton.java"


# instance fields
.field private onClickListener:Landroid/view/View$OnClickListener;

.field private telekomTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 38
    sget-object p1, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomButton;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomButton;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 70
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomButton;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 85
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 87
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object p2

    .line 90
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/TelekomButton;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 92
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public getOnClickListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomButton;->onClickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 99
    invoke-super {p0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/views/TelekomButton;->onClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 3

    .line 115
    invoke-static {}, Lde/telekom/epub/utils/FontCache;->getInstance()Lde/telekom/epub/utils/FontCache;

    move-result-object p1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomButton;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/views/TelekomButton$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/TelekomButton$1;-><init>(Lde/telekom/epub/ui/views/TelekomButton;)V

    const-string v2, "fonts/bariol-regular.ttf"

    invoke-virtual {p1, v0, v2, v1}, Lde/telekom/epub/utils/FontCache;->getFont(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/utils/FontCache$FontCacheListener;)V

    return-void
.end method

.method public setTextStyle(I)V
    .locals 1

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomButton;->telekomTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/TelekomButton;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method
