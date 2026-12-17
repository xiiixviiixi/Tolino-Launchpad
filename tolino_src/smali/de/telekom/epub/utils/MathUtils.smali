.class public final Lde/telekom/epub/utils/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertDpToPixel(FLandroid/content/Context;)F
    .locals 1

    .line 126
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 128
    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p1, v0

    mul-float p0, p0, p1

    return p0
.end method

.method public static equals(DD)Z
    .locals 6

    const-wide v4, 0x3f1a36e2eb1c432dL    # 1.0E-4

    move-wide v0, p0

    move-wide v2, p2

    .line 26
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/utils/MathUtils;->equals(DDD)Z

    move-result p0

    return p0
.end method

.method public static equals(DDD)Z
    .locals 0

    sub-double/2addr p0, p2

    .line 42
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    cmpg-double p2, p0, p4

    if-gez p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static equals(FF)Z
    .locals 1

    const v0, 0x38d1b717    # 1.0E-4f

    .line 57
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/MathUtils;->equals(FFF)Z

    move-result p0

    return p0
.end method

.method public static equals(FFF)Z
    .locals 0

    sub-float/2addr p0, p1

    .line 73
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p2

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static funcLinear(FFF)F
    .locals 0

    sub-float/2addr p2, p1

    mul-float p2, p2, p0

    add-float/2addr p1, p2

    return p1
.end method

.method public static greaterEquals(DDD)Z
    .locals 0

    .line 105
    invoke-static/range {p0 .. p5}, Lde/telekom/epub/utils/MathUtils;->equals(DDD)Z

    move-result p4

    if-nez p4, :cond_1

    cmpl-double p4, p0, p2

    if-lez p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static lessEquals(DDD)Z
    .locals 0

    .line 121
    invoke-static/range {p0 .. p5}, Lde/telekom/epub/utils/MathUtils;->equals(DDD)Z

    move-result p4

    if-nez p4, :cond_1

    cmpg-double p4, p0, p2

    if-gez p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
