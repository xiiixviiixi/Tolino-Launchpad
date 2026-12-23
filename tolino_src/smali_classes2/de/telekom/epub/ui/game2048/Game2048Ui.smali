.class final Lde/telekom/epub/ui/game2048/Game2048Ui;
.super Ljava/lang/Object;
.source "Game2048Ui.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 12
    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->inside(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/widget/ImageView;IZ)V
    .registers 3

    .line 12
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->setIconPressed(Landroid/widget/ImageView;IZ)V

    return-void
.end method

.method static applyCrispText(Landroid/view/View;)V
    .registers 3

    .line 34
    if-nez p0, :cond_3

    return-void

    .line 35
    :cond_3
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 36
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 38
    :cond_12
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_29

    .line 39
    check-cast p0, Landroid/view/ViewGroup;

    .line 40
    nop

    :goto_19
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_29

    .line 41
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/game2048/Game2048Ui;->applyCrispText(Landroid/view/View;)V

    .line 40
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 44
    :cond_29
    return-void
.end method

.method static bind(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 3

    .line 48
    if-nez p0, :cond_3

    return-void

    .line 49
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 50
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 51
    if-eqz p1, :cond_14

    .line 52
    new-instance v0, Lde/telekom/epub/ui/game2048/Game2048Ui$1;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    :cond_14
    new-instance p1, Lde/telekom/epub/ui/game2048/Game2048Ui$2;

    invoke-direct {p1}, Lde/telekom/epub/ui/game2048/Game2048Ui$2;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 74
    return-void
.end method

.method static bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V
    .registers 5

    .line 78
    if-nez p0, :cond_3

    return-void

    .line 79
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 80
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 81
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "game2048_icon_pressed_bg"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 82
    if-eqz p1, :cond_20

    .line 83
    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Ui$3;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    :cond_20
    new-instance p1, Lde/telekom/epub/ui/game2048/Game2048Ui$4;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Ui$4;-><init>(Landroid/widget/ImageView;I)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 110
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 29
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 24
    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/game2048/Game2048Ui;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 126
    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-ltz v2, :cond_25

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_25

    const/4 p0, 0x1

    goto :goto_26

    :cond_25
    const/4 p0, 0x0

    :goto_26
    return p0
.end method

.method static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 17
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 18
    :catchall_d
    move-exception p0

    .line 19
    const/4 p0, 0x0

    return p0
.end method

.method private static setIconPressed(Landroid/widget/ImageView;IZ)V
    .registers 4

    .line 113
    if-nez p0, :cond_3

    return-void

    .line 114
    :cond_3
    if-eqz p2, :cond_11

    .line 115
    const/4 p2, -0x1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p2, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 116
    if-eqz p1, :cond_18

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_18

    .line 118
    :cond_11
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 119
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 121
    :cond_18
    :goto_18
    return-void
.end method
