.class public Lde/telekom/epub/ui/activities/LayoutPreview;
.super Landroid/view/View;
.source "LayoutPreview.java"


# instance fields
.field private mode:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 15
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 11
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LayoutPreview;->paint:Landroid/graphics/Paint;

    .line 16
    const/high16 v0, -0x1000000

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 17
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 18
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 20
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFF)V
    .registers 11

    .line 32
    iget-object v5, p0, Lde/telekom/epub/ui/activities/LayoutPreview;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 33
    return-void
.end method

.method private rect(Landroid/graphics/Canvas;FFFF)V
    .registers 12

    .line 28
    iget-object v5, p0, Lde/telekom/epub/ui/activities/LayoutPreview;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 29
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 24

    .line 37
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/LayoutPreview;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 38
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/LayoutPreview;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 39
    const v2, 0x3e0f5c29    # 0.14f

    mul-float v8, v0, v2

    .line 40
    sub-float v9, v0, v8

    sub-float v10, v1, v8

    .line 43
    const v2, 0x3eb33333    # 0.35f

    mul-float v3, v8, v2

    sub-float v4, v0, v3

    sub-float v5, v1, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v3

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 45
    iget v0, v6, Lde/telekom/epub/ui/activities/LayoutPreview;->mode:I

    const/high16 v11, 0x40a00000    # 5.0f

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v13, 0x41100000    # 9.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x41000000    # 8.0f

    const/high16 v16, 0x41200000    # 10.0f

    const/4 v5, 0x3

    const/high16 v17, 0x40c00000    # 6.0f

    const/16 v18, 0x0

    const/high16 v19, 0x40400000    # 3.0f

    const/high16 v20, 0x40800000    # 4.0f

    const/high16 v21, 0x40000000    # 2.0f

    packed-switch v0, :pswitch_data_1fa

    .line 106
    sub-float v0, v9, v8

    sub-float v0, v0, v21

    div-float v0, v0, v21

    sub-float v1, v10, v8

    const v2, 0x3eae147b    # 0.34f

    mul-float v1, v1, v2

    .line 107
    add-float v12, v8, v0

    add-float v13, v8, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v8

    move v4, v12

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 108
    add-float v14, v12, v21

    move v2, v14

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 109
    add-float/2addr v11, v13

    .line 110
    add-float v13, v11, v15

    move v2, v8

    move v3, v11

    move v4, v12

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 111
    move v2, v14

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 112
    sub-float v10, v10, v19

    const v0, 0x3f47ae14    # 0.78f

    mul-float v9, v9, v0

    invoke-direct {v6, v7, v8, v10, v9}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 113
    goto/16 :goto_1f9

    .line 98
    :pswitch_82
    add-float v0, v8, v9

    div-float v0, v0, v21

    .line 99
    iget-object v1, v6, Lde/telekom/epub/ui/activities/LayoutPreview;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/LayoutPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const v3, 0x3fcccccd    # 1.6f

    mul-float v2, v2, v3

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 100
    sub-float/2addr v9, v8

    const v1, 0x3e6147ae    # 0.22f

    mul-float v1, v1, v9

    sub-float v2, v0, v1

    add-float/2addr v8, v10

    div-float v8, v8, v21

    sub-float v3, v8, v19

    add-float/2addr v1, v0

    invoke-direct {v6, v7, v2, v3, v1}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 101
    iget-object v1, v6, Lde/telekom/epub/ui/activities/LayoutPreview;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/LayoutPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 102
    const v1, 0x3df5c28f    # 0.12f

    mul-float v9, v9, v1

    sub-float v1, v0, v9

    add-float v8, v8, v20

    add-float/2addr v0, v9

    invoke-direct {v6, v7, v1, v8, v0}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 103
    goto/16 :goto_1f9

    .line 87
    :pswitch_d1
    add-float v0, v8, v9

    div-float v0, v0, v21

    .line 88
    add-float v1, v8, v15

    add-float v2, v8, v21

    sub-float v3, v9, v15

    invoke-direct {v6, v7, v1, v2, v3}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 89
    const/high16 v1, 0x41600000    # 14.0f

    add-float v2, v8, v1

    add-float/2addr v13, v8

    sub-float v1, v9, v1

    invoke-direct {v6, v7, v2, v13, v1}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 90
    sub-float v1, v0, v17

    add-float/2addr v12, v8

    add-float v0, v0, v17

    invoke-direct {v6, v7, v1, v12, v0}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 91
    sub-float/2addr v9, v8

    sub-float v9, v9, v20

    div-float v9, v9, v19

    .line 92
    sub-float v11, v10, v16

    .line 93
    const/4 v12, 0x0

    :goto_f8
    if-ge v12, v5, :cond_111

    .line 94
    int-to-float v0, v12

    add-float v1, v9, v21

    mul-float v0, v0, v1

    add-float v2, v8, v0

    add-float v4, v2, v9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    const/4 v14, 0x3

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 93
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x3

    goto :goto_f8

    .line 95
    :cond_111
    goto/16 :goto_1f9

    .line 77
    :pswitch_113
    const/4 v14, 0x3

    sub-float v0, v9, v8

    const v1, 0x3f051eb8    # 0.52f

    mul-float v0, v0, v1

    add-float v11, v8, v0

    .line 78
    sub-float v4, v11, v20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v8

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 79
    sub-float/2addr v10, v8

    div-float v10, v10, v19

    .line 80
    const/4 v12, 0x0

    :goto_12d
    if-ge v12, v14, :cond_145

    .line 81
    int-to-float v0, v12

    mul-float v0, v0, v10

    add-float/2addr v0, v8

    add-float v3, v0, v21

    .line 82
    add-float v0, v3, v10

    sub-float v5, v0, v17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 80
    add-int/lit8 v12, v12, 0x1

    goto :goto_12d

    .line 84
    :cond_145
    goto/16 :goto_1f9

    .line 67
    :pswitch_147
    sub-float/2addr v10, v8

    div-float v10, v10, v20

    .line 68
    const/4 v13, 0x0

    :goto_14b
    const/4 v15, 0x4

    if-ge v13, v15, :cond_17d

    .line 69
    int-to-float v0, v13

    mul-float v0, v0, v10

    add-float/2addr v0, v8

    add-float v18, v0, v21

    .line 70
    add-float v4, v8, v17

    add-float v5, v18, v17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move/from16 v3, v18

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 71
    add-float v0, v8, v16

    add-float v1, v18, v14

    rem-int/lit8 v2, v13, 0x2

    if-nez v2, :cond_16b

    goto :goto_16d

    :cond_16b
    const/16 v15, 0xe

    :goto_16d
    int-to-float v2, v15

    sub-float v2, v9, v2

    invoke-direct {v6, v7, v0, v1, v2}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 72
    add-float v1, v18, v11

    sub-float v2, v9, v12

    invoke-direct {v6, v7, v0, v1, v2}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 68
    add-int/lit8 v13, v13, 0x1

    goto :goto_14b

    .line 74
    :cond_17d
    goto/16 :goto_1f9

    .line 56
    :pswitch_17f
    const/4 v14, 0x3

    sub-float v0, v10, v8

    const v1, 0x3eeb851f    # 0.46f

    mul-float v0, v0, v1

    .line 57
    add-float v11, v8, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v8

    move v4, v9

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 58
    add-float v0, v11, v20

    const v1, 0x3f3851ec    # 0.72f

    mul-float v1, v1, v9

    invoke-direct {v6, v7, v8, v0, v1}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 59
    add-float/2addr v11, v13

    const v0, 0x3f0ccccd    # 0.55f

    mul-float v0, v0, v9

    invoke-direct {v6, v7, v8, v11, v0}, Lde/telekom/epub/ui/activities/LayoutPreview;->line(Landroid/graphics/Canvas;FFF)V

    .line 60
    sub-float/2addr v9, v8

    sub-float v9, v9, v20

    div-float v9, v9, v19

    .line 61
    sub-float v11, v10, v16

    .line 62
    const/4 v12, 0x0

    :goto_1af
    if-ge v12, v14, :cond_1c6

    .line 63
    int-to-float v0, v12

    add-float v1, v9, v21

    mul-float v0, v0, v1

    add-float v2, v8, v0

    add-float v4, v2, v9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 62
    add-int/lit8 v12, v12, 0x1

    goto :goto_1af

    .line 64
    :cond_1c6
    goto :goto_1f9

    .line 47
    :pswitch_1c7
    const/4 v14, 0x3

    sub-float/2addr v9, v8

    sub-float v9, v9, v20

    div-float v9, v9, v19

    sub-float/2addr v10, v8

    sub-float v10, v10, v20

    div-float v10, v10, v21

    .line 48
    const/4 v11, 0x0

    :goto_1d3
    const/4 v0, 0x2

    if-ge v11, v0, :cond_1f8

    .line 49
    const/4 v12, 0x0

    :goto_1d7
    if-ge v12, v14, :cond_1f5

    .line 50
    int-to-float v0, v12

    add-float v1, v9, v21

    mul-float v0, v0, v1

    add-float v2, v8, v0

    int-to-float v0, v11

    add-float v1, v10, v21

    mul-float v0, v0, v1

    add-float v3, v8, v0

    .line 51
    add-float v4, v2, v9

    add-float v5, v3, v10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/LayoutPreview;->rect(Landroid/graphics/Canvas;FFFF)V

    .line 49
    add-int/lit8 v12, v12, 0x1

    goto :goto_1d7

    .line 48
    :cond_1f5
    add-int/lit8 v11, v11, 0x1

    goto :goto_1d3

    .line 53
    :cond_1f8
    nop

    .line 116
    :goto_1f9
    return-void

    :pswitch_data_1fa
    .packed-switch 0x0
        :pswitch_1c7
        :pswitch_17f
        :pswitch_147
        :pswitch_113
        :pswitch_d1
        :pswitch_82
    .end packed-switch
.end method

.method public setMode(I)V
    .registers 2

    .line 23
    iput p1, p0, Lde/telekom/epub/ui/activities/LayoutPreview;->mode:I

    .line 24
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LayoutPreview;->invalidate()V

    .line 25
    return-void
.end method
