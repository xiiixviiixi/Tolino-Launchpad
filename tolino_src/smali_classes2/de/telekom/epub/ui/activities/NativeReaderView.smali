.class final Lde/telekom/epub/ui/activities/NativeReaderView;
.super Landroid/view/View;
.source "NativeReaderView.java"


# instance fields
.field private batteryIcon:Landroid/graphics/Bitmap;

.field private batteryName:Ljava/lang/String;

.field private final clearPaint:Landroid/graphics/Paint;

.field private final clockFormat:Ljava/text/SimpleDateFormat;

.field private final dotPaint:Landroid/graphics/Paint;

.field private final dst:Landroid/graphics/RectF;

.field private fitLeft:F

.field private fitScale:F

.field private fitTop:F

.field private final handlePaint:Landroid/graphics/Paint;

.field private final now:Ljava/util/Date;

.field private page:Landroid/graphics/Bitmap;

.field private pageH:I

.field private pageNumber:I

.field private pageW:I

.field private final paint:Landroid/graphics/Paint;

.field private final selPaint:Landroid/graphics/Paint;

.field private final selectionBoxes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private selectionVisible:Z

.field private showHeader:Z

.field private final src:Landroid/graphics/Rect;

.field private final statusReceiver:Landroid/content/BroadcastReceiver;

.field private final textPaint:Landroid/graphics/Paint;

.field private totalPages:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 10

    .line 63
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x6

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->paint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->textPaint:Landroid/graphics/Paint;

    .line 29
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->clearPaint:Landroid/graphics/Paint;

    .line 30
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->dotPaint:Landroid/graphics/Paint;

    .line 31
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selPaint:Landroid/graphics/Paint;

    .line 32
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->handlePaint:Landroid/graphics/Paint;

    .line 33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    .line 35
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    .line 40
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->src:Landroid/graphics/Rect;

    .line 41
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->dst:Landroid/graphics/RectF;

    .line 42
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v6, "HH:mm"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->clockFormat:Ljava/text/SimpleDateFormat;

    .line 43
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->now:Ljava/util/Date;

    .line 48
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryName:Ljava/lang/String;

    .line 51
    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderView$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderView$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderView;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 64
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderView;->setBackgroundColor(I)V

    .line 65
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    const/high16 p1, -0x1000000

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 69
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 72
    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 73
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    const-string p1, "serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 76
    const/high16 p1, 0x41b00000    # 22.0f

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 77
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/NativeReaderView;Landroid/content/Intent;)V
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->setBatteryIntent(Landroid/content/Intent;)V

    return-void
.end method

.method private drawHeaderStatus(Landroid/graphics/Canvas;II)V
    .registers 19

    .line 192
    move-object v0, p0

    move-object/from16 v7, p1

    move/from16 v1, p2

    iget-boolean v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->showHeader:Z

    if-eqz v2, :cond_ab

    iget v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageNumber:I

    if-lez v2, :cond_ab

    iget v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->totalPages:I

    if-gtz v2, :cond_13

    goto/16 :goto_ab

    .line 193
    :cond_13
    add-int/lit8 v2, v1, -0x5

    .line 194
    nop

    .line 195
    const/16 v8, 0x20

    add-int/lit8 v9, v2, -0x20

    .line 196
    nop

    .line 197
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->clockFormat:Ljava/text/SimpleDateFormat;

    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->now:Ljava/util/Date;

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    .line 198
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageNumber:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->totalPages:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 199
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 200
    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 201
    add-int/lit8 v4, v9, -0x6

    int-to-float v4, v4

    .line 202
    sub-float v12, v4, v2

    .line 203
    const/high16 v2, 0x41200000    # 10.0f

    sub-float v13, v12, v2

    .line 204
    sub-float v4, v13, v2

    .line 205
    sub-float v14, v4, v3

    .line 207
    sub-float v2, v14, v2

    const/4 v3, 0x0

    int-to-float v4, v1

    const/high16 v5, 0x41d00000    # 26.0f

    iget-object v6, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->clearPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 208
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->textPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {v7, v11, v14, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 209
    const/high16 v1, 0x40000000    # 2.0f

    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->dotPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v7, v13, v4, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 210
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v12, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 211
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_aa

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_aa

    .line 212
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->src:Landroid/graphics/Rect;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 213
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->dst:Landroid/graphics/RectF;

    int-to-float v2, v9

    int-to-float v3, v4

    add-int/2addr v9, v8

    int-to-float v4, v9

    int-to-float v5, v8

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 214
    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->src:Landroid/graphics/Rect;

    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->dst:Landroid/graphics/RectF;

    iget-object v4, v0, Lde/telekom/epub/ui/activities/NativeReaderView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 216
    :cond_aa
    return-void

    .line 192
    :cond_ab
    :goto_ab
    return-void
.end method

.method private drawSelection(Landroid/graphics/Canvas;)V
    .registers 15

    .line 126
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionVisible:Z

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_7b

    .line 127
    :cond_d
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_f
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-ge v1, v2, :cond_37

    .line 128
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 129
    aget v6, v2, v0

    int-to-float v8, v6

    aget v5, v2, v5

    int-to-float v9, v5

    aget v3, v2, v3

    int-to-float v10, v3

    aget v2, v2, v4

    int-to-float v11, v2

    iget-object v12, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selPaint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 127
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 131
    :cond_37
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 132
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 133
    iget v5, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageH:I

    if-lez v5, :cond_51

    goto :goto_53

    :cond_51
    const/16 v5, 0x400

    :goto_53
    add-int/lit8 v5, v5, -0x10

    .line 134
    aget v6, v1, v4

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    add-float/2addr v6, v7

    int-to-float v5, v5

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 135
    aget v4, v2, v4

    int-to-float v4, v4

    add-float/2addr v4, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 136
    aget v0, v1, v0

    int-to-float v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->handlePaint:Landroid/graphics/Paint;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p1, v0, v6, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 137
    aget v0, v2, v3

    int-to-float v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->handlePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 138
    return-void

    .line 126
    :cond_7b
    :goto_7b
    return-void
.end method

.method private setBatteryIntent(Landroid/content/Intent;)V
    .registers 6

    .line 141
    const-string v0, "status"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 142
    const-string v2, "level"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 143
    const-string v2, "scale"

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 144
    if-gtz p1, :cond_19

    const/16 p1, 0x64

    .line 145
    :cond_19
    mul-int/lit8 v1, v1, 0x64

    div-int/2addr v1, p1

    .line 147
    const/4 p1, 0x2

    if-ne v0, p1, :cond_22

    .line 148
    const-string p1, "head_battery_charging"

    goto :goto_3f

    .line 149
    :cond_22
    const/4 p1, 0x5

    if-gt v1, p1, :cond_28

    .line 150
    const-string p1, "head_battery_empty"

    goto :goto_3f

    .line 151
    :cond_28
    const/16 p1, 0x14

    if-gt v1, p1, :cond_2f

    .line 152
    const-string p1, "head_battery_low"

    goto :goto_3f

    .line 153
    :cond_2f
    const/16 p1, 0x32

    if-gt v1, p1, :cond_36

    .line 154
    const-string p1, "head_battery_medium1"

    goto :goto_3f

    .line 155
    :cond_36
    const/16 p1, 0x5a

    if-gt v1, p1, :cond_3d

    .line 156
    const-string p1, "head_battery_medium2"

    goto :goto_3f

    .line 158
    :cond_3d
    const-string p1, "head_battery_full"

    .line 160
    :goto_3f
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4c

    return-void

    .line 161
    :cond_4c
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryName:Ljava/lang/String;

    .line 163
    const/4 v0, 0x0

    :try_start_4f
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 164
    if-eqz p1, :cond_6c

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_6d

    :cond_6c
    move-object p1, v0

    :goto_6d
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;
    :try_end_6f
    .catchall {:try_start_4f .. :try_end_6f} :catchall_70

    .line 167
    goto :goto_73

    .line 165
    :catchall_70
    move-exception p1

    .line 166
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->batteryIcon:Landroid/graphics/Bitmap;

    .line 168
    :goto_73
    return-void
.end method


# virtual methods
.method clearSelection()V
    .registers 2

    .line 99
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionVisible:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 100
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 101
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionVisible:Z

    .line 102
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->invalidate()V

    .line 103
    return-void
.end method

.method getPageBitmap()Landroid/graphics/Bitmap;
    .registers 2

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->page:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method getPageHeightPx()I
    .registers 2

    .line 122
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageH:I

    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 172
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 174
    :try_start_3
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 175
    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 176
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 177
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 179
    if-eqz v0, :cond_28

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->setBatteryIntent(Landroid/content/Intent;)V
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_27

    goto :goto_28

    .line 180
    :catchall_27
    move-exception v0

    :cond_28
    :goto_28
    nop

    .line 181
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 186
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    goto :goto_b

    .line 187
    :catchall_a
    move-exception v0

    :goto_b
    nop

    .line 188
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 189
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 220
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->page:Landroid/graphics/Bitmap;

    .line 222
    if-eqz v0, :cond_9e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_9e

    .line 223
    :cond_10
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getWidth()I

    move-result v1

    .line 224
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getHeight()I

    move-result v2

    .line 225
    if-lez v1, :cond_9d

    if-gtz v2, :cond_1e

    goto/16 :goto_9d

    .line 226
    :cond_1e
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 227
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 228
    if-lez v3, :cond_9c

    if-gtz v4, :cond_2b

    goto :goto_9c

    .line 229
    :cond_2b
    iput v3, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageW:I

    .line 230
    iput v4, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageH:I

    .line 231
    sub-int v5, v1, v3

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/4 v6, 0x2

    if-gt v5, v6, :cond_55

    sub-int v5, v2, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v6, :cond_55

    .line 232
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    .line 233
    const/4 v1, 0x0

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitLeft:F

    .line 234
    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitTop:F

    .line 235
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 236
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->drawSelection(Landroid/graphics/Canvas;)V

    .line 237
    invoke-direct {p0, p1, v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderView;->drawHeaderStatus(Landroid/graphics/Canvas;II)V

    .line 238
    return-void

    .line 240
    :cond_55
    int-to-float v1, v1

    int-to-float v5, v3

    div-float v6, v1, v5

    int-to-float v2, v2

    int-to-float v7, v4

    div-float v8, v2, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 241
    mul-float v5, v5, v6

    .line 242
    mul-float v7, v7, v6

    .line 243
    sub-float/2addr v1, v5

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v1, v1, v8

    .line 244
    sub-float/2addr v2, v7

    mul-float v2, v2, v8

    .line 245
    iput v6, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    .line 246
    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitLeft:F

    .line 247
    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitTop:F

    .line 248
    iget-object v8, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->src:Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v9, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 249
    iget-object v8, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->dst:Landroid/graphics/RectF;

    add-float/2addr v5, v1

    add-float/2addr v7, v2

    invoke-virtual {v8, v1, v2, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 250
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->src:Landroid/graphics/Rect;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->dst:Landroid/graphics/RectF;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 251
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 252
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 253
    invoke-virtual {p1, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 254
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->drawSelection(Landroid/graphics/Canvas;)V

    .line 255
    invoke-direct {p0, p1, v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderView;->drawHeaderStatus(Landroid/graphics/Canvas;II)V

    .line 256
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 257
    return-void

    .line 228
    :cond_9c
    :goto_9c
    return-void

    .line 225
    :cond_9d
    :goto_9d
    return-void

    .line 222
    :cond_9e
    :goto_9e
    return-void
.end method

.method pageToViewX(F)F
    .registers 4

    .line 106
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitLeft:F

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method pageToViewY(F)F
    .registers 4

    .line 110
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitTop:F

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method setPage(Landroid/graphics/Bitmap;ZII)V
    .registers 5

    .line 80
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->page:Landroid/graphics/Bitmap;

    .line 81
    xor-int/lit8 p1, p2, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->showHeader:Z

    .line 82
    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->pageNumber:I

    .line 83
    iput p4, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->totalPages:I

    .line 84
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->invalidate()V

    .line 85
    return-void
.end method

.method setSelection(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 93
    if-eqz p1, :cond_c

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 94
    :cond_c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionBoxes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->selectionVisible:Z

    .line 95
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderView;->invalidate()V

    .line 96
    return-void
.end method

.method viewToPageX(F)F
    .registers 4

    .line 114
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_b

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitLeft:F

    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    :cond_b
    return p1
.end method

.method viewToPageY(F)F
    .registers 4

    .line 118
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitScale:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_b

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderView;->fitTop:F

    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    :cond_b
    return p1
.end method
