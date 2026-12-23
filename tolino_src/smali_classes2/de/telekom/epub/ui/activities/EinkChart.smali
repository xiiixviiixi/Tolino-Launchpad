.class public Lde/telekom/epub/ui/activities/EinkChart;
.super Landroid/view/View;
.source "EinkChart.java"


# static fields
.field private static final DAYS:[Ljava/lang/String;


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private values:[I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 12
    const-string v0, "M"

    const-string v1, "T"

    const-string v2, "W"

    const-string v3, "T"

    const-string v4, "F"

    const-string v5, "S"

    const-string v6, "S"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/EinkChart;->DAYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 13
    const/4 p1, 0x7

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EinkChart;->values:[I

    .line 14
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    .line 18
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 31
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/EinkChart;->getWidth()I

    move-result v8

    .line 32
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/EinkChart;->getHeight()I

    move-result v9

    .line 33
    if-lez v8, :cond_fa

    if-gtz v9, :cond_12

    goto/16 :goto_fa

    .line 34
    :cond_12
    const/4 v1, -0x1

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 35
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/EinkChart;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 36
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v1, v1, v2

    float-to-int v10, v1

    .line 37
    nop

    .line 38
    sub-int v1, v9, v10

    const/4 v11, 0x2

    add-int/lit8 v12, v1, -0x2

    .line 39
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 41
    const/4 v2, 0x0

    int-to-float v13, v12

    int-to-float v4, v8

    add-int/lit8 v1, v12, 0x1

    int-to-float v5, v1

    iget-object v6, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 43
    nop

    .line 44
    const/4 v15, 0x1

    const/4 v1, 0x0

    const/4 v6, 0x1

    :goto_4b
    const/4 v5, 0x7

    if-ge v1, v5, :cond_58

    .line 45
    iget-object v2, v0, Lde/telekom/epub/ui/activities/EinkChart;->values:[I

    aget v2, v2, v1

    if-le v2, v6, :cond_55

    move v6, v2

    .line 44
    :cond_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_4b

    .line 47
    :cond_58
    div-int/lit8 v1, v8, 0x28

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 48
    mul-int/lit8 v1, v16, 0x8

    sub-int/2addr v8, v1

    div-int/2addr v8, v5

    .line 49
    if-ge v8, v15, :cond_65

    const/4 v8, 0x1

    .line 50
    :cond_65
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    int-to-float v2, v10

    const v3, 0x3f59999a    # 0.85f

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 51
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 53
    const/4 v10, 0x0

    :goto_78
    if-ge v10, v5, :cond_f3

    .line 54
    add-int v1, v8, v16

    mul-int v1, v1, v10

    add-int v4, v16, v1

    .line 55
    nop

    .line 56
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->values:[I

    aget v1, v1, v10

    if-lez v1, :cond_94

    .line 57
    add-int/lit8 v2, v12, -0x3

    int-to-float v2, v2

    int-to-float v1, v1

    int-to-float v3, v6

    div-float/2addr v1, v3

    mul-float v2, v2, v1

    float-to-int v1, v2

    .line 58
    if-ge v1, v11, :cond_95

    const/4 v1, 0x2

    goto :goto_95

    .line 56
    :cond_94
    const/4 v1, 0x0

    .line 60
    :cond_95
    :goto_95
    if-lez v1, :cond_b1

    .line 61
    int-to-float v2, v4

    sub-int v1, v12, v1

    int-to-float v3, v1

    add-int v1, v4, v8

    int-to-float v1, v1

    iget-object v15, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    move/from16 v17, v1

    move-object/from16 v1, p1

    move v14, v4

    move/from16 v4, v17

    const/16 v17, 0x7

    move v5, v13

    move/from16 v18, v6

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_b6

    .line 60
    :cond_b1
    move v14, v4

    move/from16 v18, v6

    const/16 v17, 0x7

    .line 63
    :goto_b6
    const/4 v1, 0x6

    if-ne v10, v1, :cond_bb

    const/4 v1, 0x1

    goto :goto_bc

    :cond_bb
    const/4 v1, 0x0

    .line 64
    :goto_bc
    iget-object v2, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 65
    int-to-float v2, v14

    int-to-float v3, v8

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 66
    add-int/lit8 v3, v9, -0x2

    int-to-float v3, v3

    .line 67
    sget-object v5, Lde/telekom/epub/ui/activities/EinkChart;->DAYS:[Ljava/lang/String;

    aget-object v5, v5, v10

    iget-object v6, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v2, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 68
    if-eqz v1, :cond_ec

    .line 69
    const/high16 v1, 0x40a00000    # 5.0f

    sub-float v5, v2, v1

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v6, v3

    add-float v14, v2, v1

    add-float v15, v3, v4

    iget-object v4, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v5

    move v3, v6

    move-object v6, v4

    move v4, v14

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 53
    :cond_ec
    add-int/lit8 v10, v10, 0x1

    move/from16 v6, v18

    const/4 v5, 0x7

    const/4 v15, 0x1

    goto :goto_78

    .line 72
    :cond_f3
    iget-object v1, v0, Lde/telekom/epub/ui/activities/EinkChart;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 73
    return-void

    .line 33
    :cond_fa
    :goto_fa
    return-void
.end method

.method public setValues([I)V
    .registers 4

    .line 21
    const/4 v0, 0x7

    if-eqz p1, :cond_9

    array-length v1, p1

    if-ne v1, v0, :cond_9

    .line 22
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EinkChart;->values:[I

    goto :goto_d

    .line 24
    :cond_9
    new-array p1, v0, [I

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EinkChart;->values:[I

    .line 26
    :goto_d
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EinkChart;->invalidate()V

    .line 27
    return-void
.end method
