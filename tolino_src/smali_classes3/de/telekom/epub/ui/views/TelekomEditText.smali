.class public Lde/telekom/epub/ui/views/TelekomEditText;
.super Landroid/widget/EditText;
.source "TelekomEditText.java"


# instance fields
.field private telekomTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 29
    sget-object p1, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomEditText;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomEditText;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomEditText;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 65
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 67
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object p2

    .line 70
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/TelekomEditText;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 72
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 3

    .line 83
    invoke-static {}, Lde/telekom/epub/utils/FontCache;->getInstance()Lde/telekom/epub/utils/FontCache;

    move-result-object p1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/views/TelekomEditText$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/TelekomEditText$1;-><init>(Lde/telekom/epub/ui/views/TelekomEditText;)V

    const-string v2, "fonts/bariol-regular.ttf"

    invoke-virtual {p1, v0, v2, v1}, Lde/telekom/epub/utils/FontCache;->getFont(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/utils/FontCache$FontCacheListener;)V

    return-void
.end method

.method public setTextStyle(I)V
    .locals 1

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomEditText;->telekomTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/TelekomEditText;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method
