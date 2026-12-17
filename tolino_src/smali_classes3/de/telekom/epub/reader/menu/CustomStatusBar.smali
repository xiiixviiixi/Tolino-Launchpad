.class public Lde/telekom/epub/reader/menu/CustomStatusBar;
.super Ljava/lang/Object;
.source "CustomStatusBar.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private sunIcon:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/menu/CustomStatusBar;)Landroid/content/Context;
    .locals 0

    .line 11
    iget-object p0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/menu/CustomStatusBar;Z)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/CustomStatusBar;->toggleLightIcon(Z)V

    return-void
.end method

.method private initTouch()V
    .locals 2

    .line 37
    iget-object v0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/reader/menu/CustomStatusBar$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/CustomStatusBar$1;-><init>(Lde/telekom/epub/reader/menu/CustomStatusBar;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private toggleLightIcon(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 49
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0700ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 51
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0700ab

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public init(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0801e1

    .line 25
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    .line 26
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 27
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 28
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result p1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/CustomStatusBar;->toggleLightIcon(Z)V

    .line 29
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    const/16 v0, 0xa

    invoke-static {p1, v0, v0, v0, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->initTouch()V

    goto :goto_0

    .line 32
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public update()V
    .locals 1

    .line 59
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->sunIcon:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lde/telekom/epub/reader/menu/CustomStatusBar;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->toggleLightIcon(Z)V

    :cond_0
    return-void
.end method
