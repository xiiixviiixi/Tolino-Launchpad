.class final Lde/telekom/epub/ui/manga/MangaUi;
.super Ljava/lang/Object;
.source "MangaUi.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 23
    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static prepare(Landroid/widget/TextView;FZI)V
    .registers 5

    .line 31
    if-nez p0, :cond_3

    return-void

    .line 32
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 33
    if-eqz p2, :cond_c

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_e

    :cond_c
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_e
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 34
    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 35
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 36
    return-void
.end method

.method static px(Landroid/content/Context;F)I
    .registers 2

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 16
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

    .line 17
    :catchall_d
    move-exception p0

    .line 18
    const/4 p0, 0x0

    return p0
.end method

.method static setEnabledLook(Landroid/view/View;Z)V
    .registers 3

    .line 39
    if-nez p0, :cond_3

    return-void

    .line 40
    :cond_3
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 41
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 42
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    .line 43
    check-cast p0, Landroid/widget/TextView;

    if-eqz p1, :cond_14

    const/high16 p1, -0x1000000

    goto :goto_17

    :cond_14
    const p1, -0xbbbbbc

    :goto_17
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    :cond_1a
    return-void
.end method
