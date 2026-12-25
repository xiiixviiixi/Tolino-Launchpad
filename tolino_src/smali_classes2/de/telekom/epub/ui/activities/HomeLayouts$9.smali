.class Lde/telekom/epub/ui/activities/HomeLayouts$9;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->bindStatCard(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/view/View;

.field final synthetic val$card:Landroid/view/View;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;Landroid/content/Context;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 626
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$box:Landroid/view/View;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$card:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 628
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$box:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 629
    if-gtz v0, :cond_1b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$card:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$ctx:Landroid/content/Context;

    const/high16 v2, 0x41a00000    # 20.0f

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$300(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 630
    :cond_1b
    if-gtz v0, :cond_1e

    return-void

    .line 631
    :cond_1e
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$box:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 632
    if-nez v1, :cond_27

    return-void

    .line 633
    :cond_27
    int-to-float v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v0, v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 634
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v2, v0, :cond_3e

    .line 635
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 636
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$9;->val$box:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    :cond_3e
    return-void
.end method
