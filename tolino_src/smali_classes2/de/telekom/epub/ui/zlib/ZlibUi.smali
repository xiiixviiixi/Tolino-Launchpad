.class final Lde/telekom/epub/ui/zlib/ZlibUi;
.super Ljava/lang/Object;
.source "ZlibUi.java"


# static fields
.field static final TAG:Ljava/lang/String; = "TOLINO_ZLIB"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method static fullRefresh(Landroid/view/View;Z)V
    .registers 10

    .line 55
    if-nez p0, :cond_3

    return-void

    .line 56
    :cond_3
    if-eqz p1, :cond_8

    const-string v0, "FULL_REFRESH"

    goto :goto_a

    :cond_8
    const-string v0, "GLR16_FULL"

    .line 57
    :goto_a
    if-eqz p1, :cond_f

    const/16 p1, 0x22

    goto :goto_11

    :cond_f
    const/16 p1, 0x27

    .line 59
    :goto_11
    :try_start_11
    invoke-static {v0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->modeValue(Ljava/lang/String;I)I

    move-result p1

    .line 60
    const-string v0, "de.telekom.epub.utils.ScreenHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 61
    const-string v1, "refreshPartial"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/view/View;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 62
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    aput-object p0, v1, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v7

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_47
    .catchall {:try_start_11 .. :try_end_47} :catchall_48

    .line 65
    goto :goto_61

    .line 63
    :catchall_48
    move-exception p0

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "eink refresh failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_ZLIB"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :goto_61
    return-void
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 30
    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static modeValue(Ljava/lang/String;I)I
    .registers 4

    .line 70
    :try_start_0
    const-string v0, "de.telekom.epub.utils.ScreenHelper$RefreshMode"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 72
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 73
    const-string v1, "intValue"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 74
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return p0

    .line 76
    :catchall_19
    move-exception p0

    .line 77
    return p1
.end method

.method static prepare(Landroid/widget/TextView;FZI)V
    .registers 5

    .line 38
    if-nez p0, :cond_3

    return-void

    .line 39
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 40
    if-eqz p2, :cond_c

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_e

    :cond_c
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_e
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 41
    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 42
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 43
    return-void
.end method

.method static px(Landroid/content/Context;F)I
    .registers 2

    .line 34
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

    .line 23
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

    .line 24
    :catchall_d
    move-exception p0

    .line 25
    const/4 p0, 0x0

    return p0
.end method

.method static setEnabledLook(Landroid/view/View;Z)V
    .registers 3

    .line 46
    if-nez p0, :cond_3

    return-void

    .line 47
    :cond_3
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 48
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 49
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    .line 50
    check-cast p0, Landroid/widget/TextView;

    if-eqz p1, :cond_14

    const/high16 p1, -0x1000000

    goto :goto_17

    :cond_14
    const p1, -0xbbbbbc

    :goto_17
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    :cond_1a
    return-void
.end method
