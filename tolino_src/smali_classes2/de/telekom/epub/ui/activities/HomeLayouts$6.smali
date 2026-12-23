.class Lde/telekom/epub/ui/activities/HomeLayouts$6;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->bindEditorial(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$heroBox:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 483
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$6;->val$heroBox:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 485
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$6;->val$heroBox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 486
    if-gtz v0, :cond_9

    return-void

    .line 487
    :cond_9
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$6;->val$heroBox:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 488
    instance-of v2, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v2, :cond_14

    return-void

    .line 489
    :cond_14
    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 490
    const/4 v2, 0x0

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 491
    int-to-float v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v0, v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$6;->val$heroBox:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    return-void
.end method
