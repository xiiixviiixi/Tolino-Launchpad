.class final Lde/telekom/epub/ui/calc/CalcUi;
.super Ljava/lang/Object;
.source "CalcUi.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applyCrispText(Landroid/view/View;)V
    .registers 3

    .line 36
    if-nez p0, :cond_3

    return-void

    .line 37
    :cond_3
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 38
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 39
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 41
    :cond_12
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_29

    .line 42
    check-cast p0, Landroid/view/ViewGroup;

    .line 43
    nop

    :goto_19
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_29

    .line 44
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcUi;->applyCrispText(Landroid/view/View;)V

    .line 43
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 47
    :cond_29
    return-void
.end method

.method static bind(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 3

    .line 51
    if-nez p0, :cond_3

    return-void

    .line 52
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 53
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 54
    if-eqz p1, :cond_14

    .line 55
    new-instance v0, Lde/telekom/epub/ui/calc/CalcUi$1;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/calc/CalcUi$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    :cond_14
    new-instance p1, Lde/telekom/epub/ui/calc/CalcUi$2;

    invoke-direct {p1}, Lde/telekom/epub/ui/calc/CalcUi$2;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 79
    return-void
.end method

.method static bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V
    .registers 5

    .line 83
    if-nez p0, :cond_3

    return-void

    .line 84
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 85
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 86
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "calc_icon_pressed_bg"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 87
    if-eqz p1, :cond_20

    .line 88
    new-instance v1, Lde/telekom/epub/ui/calc/CalcUi$3;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/calc/CalcUi$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    :cond_20
    new-instance p1, Lde/telekom/epub/ui/calc/CalcUi$4;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/calc/CalcUi$4;-><init>(Landroid/widget/ImageView;I)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 117
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 30
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 31
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static fitText(Landroid/widget/TextView;Landroid/view/View;FF)V
    .registers 9

    .line 141
    if-eqz p0, :cond_92

    if-nez p1, :cond_6

    goto/16 :goto_92

    .line 142
    :cond_6
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    sub-int/2addr v1, p1

    .line 144
    if-gtz v1, :cond_33

    .line 145
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 146
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcUi;->dp(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr p1, v1

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcUi;->dp(Landroid/content/Context;F)I

    move-result v1

    sub-int v1, p1, v1

    .line 148
    :cond_33
    if-gtz v1, :cond_36

    return-void

    .line 149
    :cond_36
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 150
    mul-float p2, p2, p1

    .line 151
    mul-float p3, p3, p1

    .line 152
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-nez p1, :cond_4d

    const-string p1, ""

    goto :goto_55

    :cond_4d
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 153
    :goto_55
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    .line 154
    nop

    .line 155
    const/4 v2, 0x0

    invoke-virtual {p0, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 156
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 157
    int-to-float v1, v1

    cmpl-float v4, v3, v1

    if-lez v4, :cond_91

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_91

    .line 158
    mul-float p2, p2, v1

    div-float/2addr p2, v3

    .line 159
    cmpg-float v3, p2, p3

    if-gez v3, :cond_74

    move p2, p3

    .line 160
    :cond_74
    invoke-virtual {p0, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 161
    const/4 v3, 0x0

    .line 162
    :goto_78
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v1

    if-lez v4, :cond_91

    cmpl-float v4, p2, p3

    if-lez v4, :cond_91

    const/16 v4, 0x1f4

    if-ge v3, v4, :cond_91

    .line 163
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr p2, v4

    .line 164
    invoke-virtual {p0, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 165
    add-int/lit8 v3, v3, 0x1

    goto :goto_78

    .line 168
    :cond_91
    return-void

    .line 141
    :cond_92
    :goto_92
    return-void
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 26
    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 131
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 132
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 133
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

    .line 19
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

    .line 20
    :catchall_d
    move-exception p0

    .line 21
    const/4 p0, 0x0

    return p0
.end method

.method static setIconPressed(Landroid/widget/ImageView;IZ)V
    .registers 4

    .line 120
    if-nez p0, :cond_3

    return-void

    .line 121
    :cond_3
    if-eqz p2, :cond_11

    .line 122
    const/4 p2, -0x1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p2, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 123
    if-eqz p1, :cond_18

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_18

    .line 125
    :cond_11
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 126
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 128
    :cond_18
    :goto_18
    return-void
.end method
