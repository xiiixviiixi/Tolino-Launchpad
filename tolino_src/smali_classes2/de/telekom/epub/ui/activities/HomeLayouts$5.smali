.class Lde/telekom/epub/ui/activities/HomeLayouts$5;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->fitHeroBox(Landroid/view/View;)V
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

    .line 435
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$heroBox:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 437
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$heroBox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 438
    if-gtz v0, :cond_9

    return-void

    .line 439
    :cond_9
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$heroBox:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 440
    instance-of v2, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v2, :cond_14

    return-void

    .line 441
    :cond_14
    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 442
    const/4 v2, 0x0

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 443
    int-to-float v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v0, v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 444
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$heroBox:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    return-void
.end method
