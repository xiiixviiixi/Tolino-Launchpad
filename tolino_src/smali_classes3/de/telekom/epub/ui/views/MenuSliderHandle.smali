.class public Lde/telekom/epub/ui/views/MenuSliderHandle;
.super Landroid/widget/LinearLayout;
.source "MenuSliderHandle.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private indicatorImage:Landroid/widget/ImageView;

.field private menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

.field private menuIndicatorDrawableOpen:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    .line 83
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderHandle;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 111
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 112
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    .line 113
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderHandle;->getParameterFromXml(Landroid/util/AttributeSet;)V

    .line 114
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderHandle;->init()V

    return-void
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 2

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->MenuSliderHandle:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, -0x1

    .line 143
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_1

    .line 146
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderHandle;->setMenuIndicatorDrawableOpen(I)V

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_0

    .line 155
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderHandle;->setMenuIndicatorDrawableClose(I)V

    .line 159
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    .line 157
    :cond_0
    new-instance p1, Landroid/view/InflateException;

    const-string v0, "menu_indicator_drawable_closed must be specified in xml"

    invoke-direct {p1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 148
    :cond_1
    new-instance p1, Landroid/view/InflateException;

    const-string v0, "menu_indicator_drawable_open must be specified in xml"

    invoke-direct {p1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private init()V
    .locals 2

    .line 164
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->indicatorImage:Landroid/widget/ImageView;

    .line 165
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->indicatorImage:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderHandle;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getMenuIndicatorDrawableClose()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getMenuIndicatorDrawableOpen()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableOpen:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public setMenuIndicatorDrawableClose(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method

.method public setMenuIndicatorDrawableClose(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 178
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method

.method public setMenuIndicatorDrawableOpen(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableOpen:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method

.method public setMenuIndicatorDrawableOpen(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 204
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableOpen:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method

.method public toggleIndicator(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 230
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->indicatorImage:Landroid/widget/ImageView;

    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableOpen:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 232
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->indicatorImage:Landroid/widget/ImageView;

    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderHandle;->menuIndicatorDrawableClosed:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method
