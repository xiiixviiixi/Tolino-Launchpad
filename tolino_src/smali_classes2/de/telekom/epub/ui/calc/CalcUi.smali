.class final Lde/telekom/epub/ui/calc/CalcUi;
.super Ljava/lang/Object;
.source "CalcUi.java"


# static fields
.field private static final RES_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/calc/CalcUi;->RES_CACHE:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applyCrispText(Landroid/view/View;)V
    .registers 3

    .line 49
    if-nez p0, :cond_3

    return-void

    .line 50
    :cond_3
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 51
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 52
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 54
    :cond_12
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_29

    .line 55
    check-cast p0, Landroid/view/ViewGroup;

    .line 56
    nop

    :goto_19
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_29

    .line 57
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcUi;->applyCrispText(Landroid/view/View;)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 60
    :cond_29
    return-void
.end method

.method static bind(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 3

    .line 64
    if-nez p0, :cond_3

    return-void

    .line 65
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 66
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 67
    if-eqz p1, :cond_14

    .line 68
    new-instance v0, Lde/telekom/epub/ui/calc/CalcUi$1;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/calc/CalcUi$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    :cond_14
    new-instance p1, Lde/telekom/epub/ui/calc/CalcUi$2;

    invoke-direct {p1}, Lde/telekom/epub/ui/calc/CalcUi$2;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 92
    return-void
.end method

.method static bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V
    .registers 5

    .line 96
    if-nez p0, :cond_3

    return-void

    .line 97
    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 98
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 99
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "calc_icon_pressed_bg"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 100
    if-eqz p1, :cond_20

    .line 101
    new-instance v1, Lde/telekom/epub/ui/calc/CalcUi$3;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/calc/CalcUi$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    :cond_20
    new-instance p1, Lde/telekom/epub/ui/calc/CalcUi$4;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/calc/CalcUi$4;-><init>(Landroid/widget/ImageView;I)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 130
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 44
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static fitText(Landroid/widget/TextView;Landroid/view/View;FF)V
    .registers 10

    .line 154
    if-eqz p0, :cond_ae

    if-nez p1, :cond_6

    goto/16 :goto_ae

    .line 155
    :cond_6
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 156
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    sub-int/2addr v1, p1

    .line 157
    if-gtz v1, :cond_33

    .line 158
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 159
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcUi;->dp(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr p1, v1

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcUi;->dp(Landroid/content/Context;F)I

    move-result v1

    sub-int v1, p1, v1

    .line 161
    :cond_33
    if-gtz v1, :cond_36

    return-void

    .line 162
    :cond_36
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 163
    mul-float p2, p2, p1

    .line 164
    mul-float p3, p3, p1

    .line 165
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

    .line 166
    :goto_55
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    .line 167
    nop

    .line 168
    const/4 v2, 0x0

    invoke-virtual {p0, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 169
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 170
    int-to-float v1, v1

    cmpl-float v4, v3, v1

    if-lez v4, :cond_ad

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_ad

    .line 171
    mul-float p2, p2, v1

    div-float/2addr p2, v3

    .line 172
    cmpg-float v3, p2, p3

    if-gez v3, :cond_74

    move p2, p3

    .line 173
    :cond_74
    invoke-virtual {p0, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 174
    cmpl-float v3, p2, p3

    if-lez v3, :cond_ad

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v3, v3, v1

    if-lez v3, :cond_ad

    .line 176
    nop

    .line 177
    nop

    .line 178
    const/4 v3, 0x0

    :goto_86
    const/16 v4, 0xc

    if-ge v3, v4, :cond_a9

    sub-float v4, p2, p3

    const/high16 v5, 0x3e800000    # 0.25f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_a9

    .line 179
    add-float v4, p3, p2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v4, v4, v5

    .line 180
    invoke-virtual {p0, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 181
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    cmpl-float v5, v5, v1

    if-lez v5, :cond_a5

    .line 182
    move p2, v4

    goto :goto_a6

    .line 184
    :cond_a5
    move p3, v4

    .line 178
    :goto_a6
    add-int/lit8 v3, v3, 0x1

    goto :goto_86

    .line 187
    :cond_a9
    nop

    .line 188
    invoke-virtual {p0, v2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 191
    :cond_ad
    return-void

    .line 154
    :cond_ae
    :goto_ae
    return-void
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 39
    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 144
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 145
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 146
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
    .registers 6

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 22
    sget-object v1, Lde/telekom/epub/ui/calc/CalcUi;->RES_CACHE:Ljava/util/HashMap;

    monitor-enter v1

    .line 23
    :try_start_1a
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 24
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v1

    return p0

    .line 25
    :cond_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_1a .. :try_end_29} :catchall_48

    .line 26
    nop

    .line 28
    :try_start_2a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_36
    .catchall {:try_start_2a .. :try_end_36} :catchall_37

    .line 31
    goto :goto_39

    .line 29
    :catchall_37
    move-exception p0

    .line 30
    const/4 p0, 0x0

    .line 32
    :goto_39
    sget-object p1, Lde/telekom/epub/ui/calc/CalcUi;->RES_CACHE:Ljava/util/HashMap;

    monitor-enter p1

    .line 33
    :try_start_3c
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    monitor-exit p1

    .line 35
    return p0

    .line 34
    :catchall_45
    move-exception p0

    monitor-exit p1
    :try_end_47
    .catchall {:try_start_3c .. :try_end_47} :catchall_45

    throw p0

    .line 25
    :catchall_48
    move-exception p0

    :try_start_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    throw p0
.end method

.method static setIconPressed(Landroid/widget/ImageView;IZ)V
    .registers 4

    .line 133
    if-nez p0, :cond_3

    return-void

    .line 134
    :cond_3
    if-eqz p2, :cond_11

    .line 135
    const/4 p2, -0x1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p2, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 136
    if-eqz p1, :cond_18

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_18

    .line 138
    :cond_11
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 139
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 141
    :cond_18
    :goto_18
    return-void
.end method
