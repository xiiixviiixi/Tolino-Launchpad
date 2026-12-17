.class public Lde/telekom/epub/drawing/DrawingUtils;
.super Ljava/lang/Object;
.source "DrawingUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generateShortenedText(Ljava/lang/String;IIFLandroid/text/TextPaint;Landroid/text/TextUtils$TruncateAt;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    const/4 v4, 0x1

    if-nez p4, :cond_0

    .line 33
    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5}, Landroid/text/TextPaint;-><init>()V

    const/high16 v6, -0x1000000

    .line 34
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    move/from16 v6, p3

    .line 35
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 36
    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 37
    invoke-virtual {v5, v4}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_0

    :cond_0
    move-object/from16 v5, p4

    :goto_0
    int-to-float v6, v1

    const/4 v7, 0x0

    .line 40
    invoke-virtual {v5, v0, v4, v6, v7}, Landroid/text/TextPaint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v8

    .line 42
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_15

    .line 44
    new-array v8, v2, [Ljava/lang/String;

    .line 45
    invoke-static {v0, v5, v1, v4}, Lde/telekom/epub/drawing/DrawingUtils;->getBreakTextList(Ljava/lang/String;Landroid/text/TextPaint;IZ)Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x0

    .line 46
    invoke-static {v0, v5, v1, v10}, Lde/telekom/epub/drawing/DrawingUtils;->getBreakTextList(Ljava/lang/String;Landroid/text/TextPaint;IZ)Ljava/util/List;

    move-result-object v0

    .line 48
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    const-string v12, " "

    const-string v13, "..."

    const/4 v14, 0x2

    if-ne v3, v11, :cond_5

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_12

    .line 52
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_3

    .line 53
    div-int/lit8 v6, v2, 0x2

    if-ge v3, v6, :cond_1

    .line 54
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    aput-object v6, v8, v3

    goto :goto_2

    :cond_1
    if-le v3, v6, :cond_2

    add-int/lit8 v6, v2, -0x1

    sub-int/2addr v6, v3

    .line 56
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    aput-object v6, v8, v3

    goto :goto_2

    .line 58
    :cond_2
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 59
    div-int/lit8 v11, v1, 0x2

    int-to-float v11, v11

    invoke-virtual {v5, v6, v4, v11, v7}, Landroid/text/TextPaint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v15

    add-int/lit8 v15, v15, -0x3

    .line 60
    invoke-static {v10, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    invoke-virtual {v6, v10, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v15, v2, -0x1

    sub-int/2addr v15, v3

    .line 62
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 63
    invoke-virtual {v5, v15, v10, v11, v7}, Landroid/text/TextPaint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v11

    .line 64
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v15, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 66
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v8, v3

    goto :goto_2

    .line 68
    :cond_3
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_4

    .line 69
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    aput-object v6, v8, v3

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    const/4 v10, 0x0

    goto :goto_1

    .line 73
    :cond_5
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    if-ne v3, v1, :cond_9

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v2, :cond_12

    .line 77
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    if-eqz v1, :cond_6

    add-int/lit8 v3, v2, -0x1

    sub-int/2addr v3, v1

    .line 79
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v8, v1

    goto :goto_4

    :cond_6
    add-int/lit8 v3, v2, -0x1

    sub-int/2addr v3, v1

    .line 81
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 82
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v14, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 83
    aput-object v3, v8, v1

    goto :goto_4

    .line 85
    :cond_7
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_8

    .line 86
    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v8, v1

    :cond_8
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    const/4 v0, 0x0

    :goto_5
    if-ge v0, v2, :cond_12

    .line 94
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_10

    add-int/lit8 v1, v2, -0x1

    if-ge v0, v1, :cond_a

    .line 96
    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v8, v0

    const/4 v11, 0x0

    goto/16 :goto_7

    .line 98
    :cond_a
    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 99
    invoke-virtual {v1, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v10, -0x1

    if-ne v3, v10, :cond_d

    add-int/lit8 v3, v0, 0x1

    const-string v10, "-"

    if-ne v3, v2, :cond_c

    .line 103
    invoke-virtual {v5, v1, v4, v6, v7}, Landroid/text/TextPaint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v3

    .line 104
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v11

    if-ne v3, v11, :cond_b

    .line 105
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 106
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_b
    const/4 v11, 0x0

    .line 108
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v14

    invoke-virtual {v1, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_c
    const/4 v11, 0x0

    .line 111
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v15

    sub-int/2addr v15, v4

    invoke-virtual {v1, v11, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v11, 0x0

    goto :goto_6

    :cond_d
    add-int/lit8 v10, v0, 0x1

    if-ne v10, v2, :cond_f

    .line 115
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v14

    if-ge v3, v10, :cond_e

    .line 116
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_e
    const/4 v11, 0x0

    .line 118
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v3, v3, -0x2

    invoke-virtual {v1, v11, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_f
    const/4 v11, 0x0

    .line 121
    invoke-virtual {v1, v11, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 124
    :goto_6
    aput-object v1, v8, v0

    goto :goto_7

    :cond_10
    const/4 v11, 0x0

    .line 126
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 127
    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v8, v0

    :cond_11
    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_5

    :cond_12
    const/4 v11, 0x0

    .line 132
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v2, :cond_14

    .line 133
    aget-object v1, v8, v10

    if-eqz v1, :cond_13

    .line 135
    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_13
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 138
    :cond_14
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_15
    return-object v0
.end method

.method private static getBreakTextList(Ljava/lang/String;Landroid/text/TextPaint;IZ)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/text/TextPaint;",
            "IZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move/from16 v0, p3

    .line 147
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    move-object/from16 v3, p0

    const/4 v4, 0x1

    :goto_0
    if-eqz v4, :cond_b

    .line 150
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    move/from16 v5, p2

    int-to-float v6, v5

    const/4 v7, 0x0

    move-object/from16 v8, p1

    .line 152
    invoke-virtual {v8, v3, v0, v6, v7}, Landroid/text/TextPaint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v6

    const-string v7, ""

    const-string v9, "-"

    const/4 v10, -0x1

    const-string v11, " "

    const/4 v12, 0x0

    if-eqz v0, :cond_4

    .line 155
    invoke-virtual {v3, v12, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    .line 157
    invoke-virtual {v13, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v14

    .line 160
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v6, v15, :cond_0

    add-int/lit8 v15, v6, 0x1

    .line 161
    invoke-virtual {v3, v6, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v11, 0x1

    goto :goto_1

    :cond_0
    const/4 v11, 0x0

    :goto_1
    if-ne v14, v10, :cond_2

    .line 166
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    if-ne v10, v6, :cond_1

    goto/16 :goto_6

    .line 170
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v3, v12, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 171
    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v16, v7

    move-object v7, v3

    move-object/from16 v3, v16

    goto/16 :goto_6

    :cond_2
    if-nez v11, :cond_3

    .line 175
    invoke-virtual {v3, v12, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 176
    invoke-virtual {v3, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    .line 178
    :cond_3
    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    move-object v3, v13

    goto :goto_6

    .line 182
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v13

    sub-int/2addr v13, v6

    .line 183
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v3, v13, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 185
    invoke-virtual {v6, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v14

    if-eqz v13, :cond_6

    add-int/lit8 v15, v13, -0x1

    .line 188
    invoke-virtual {v3, v15, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_2

    :cond_5
    const/4 v11, 0x0

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v11, 0x1

    :goto_3
    if-ne v14, v10, :cond_8

    if-nez v13, :cond_7

    goto :goto_5

    .line 196
    :cond_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_8
    if-nez v11, :cond_9

    add-int/2addr v13, v14

    .line 200
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v3, v13, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 201
    invoke-virtual {v3, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 203
    :cond_9
    invoke-virtual {v3, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_4
    move-object v7, v3

    :goto_5
    move-object v3, v6

    .line 208
    :goto_6
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_a

    const/4 v4, 0x0

    :cond_a
    move-object v3, v7

    goto/16 :goto_0

    :cond_b
    return-object v1
.end method

.method public static getDefaultFirstLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 230
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object v0

    .line 231
    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    const v2, 0x7f0e00ac

    if-eq p1, v1, :cond_1

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq p1, v1, :cond_1

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v1, :cond_4

    :cond_1
    if-eqz v0, :cond_4

    .line 232
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    const/4 p1, 0x0

    .line 233
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz p1, :cond_3

    .line 235
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getFirstName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 236
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 237
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/utils/Utils;->parseAuthorFirstNameFromFullName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 240
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 241
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v0

    .line 240
    invoke-static {p1, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    .line 241
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 244
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 245
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v0

    .line 244
    invoke-static {p1, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    .line 245
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_5
    :goto_0
    return-object p0
.end method

.method public static getDefaultSecondLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 263
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object p0

    .line 264
    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq p1, v1, :cond_1

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq p1, v1, :cond_1

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v1, :cond_3

    :cond_1
    if-eqz p0, :cond_3

    .line 265
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x0

    .line 266
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz p0, :cond_3

    .line 268
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getLastName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 269
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 270
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/utils/Utils;->parseAuthorLastNameFromFullName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method
