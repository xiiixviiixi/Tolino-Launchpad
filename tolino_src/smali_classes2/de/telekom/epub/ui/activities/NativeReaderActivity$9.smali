.class Lde/telekom/epub/ui/activities/NativeReaderActivity$9;
.super Landroid/view/View;
.source "NativeReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeCloseIcon(Landroid/view/View$OnClickListener;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/content/Context;)V
    .registers 3

    .line 982
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 984
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 985
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 986
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3e8f5c29    # 0.28f

    mul-float v2, v2, v3

    .line 987
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 988
    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 989
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/high16 v5, 0x40000000    # 2.0f

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I
    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3600(Lde/telekom/epub/ui/activities/NativeReaderActivity;F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 990
    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 991
    sub-float/2addr v0, v2

    sub-float/2addr v1, v2

    move-object v4, p1

    move v5, v2

    move v6, v2

    move v7, v0

    move v8, v1

    move-object v9, v3

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 992
    move v5, v0

    move v7, v2

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 993
    return-void
.end method
