.class Lde/telekom/epub/ui/activities/HomeLayouts$7;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->bindQuote(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$shelf:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 586
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$7;->val$shelf:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeLayouts$7;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 588
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$7;->val$shelf:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_55

    .line 589
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$7;->val$shelf:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 590
    const-string v2, "row_cover_box"

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$200(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 591
    if-nez v2, :cond_18

    goto :goto_52

    .line 592
    :cond_18
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 593
    if-gtz v3, :cond_30

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/HomeLayouts$7;->val$ctx:Landroid/content/Context;

    const/high16 v4, 0x42400000    # 48.0f

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$300(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int v3, v1, v3

    .line 594
    :cond_30
    if-gtz v3, :cond_33

    goto :goto_52

    .line 595
    :cond_33
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 596
    instance-of v4, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v4, :cond_3c

    goto :goto_52

    .line 597
    :cond_3c
    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 598
    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v3, v3, v4

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 599
    const/4 v3, 0x1

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 600
    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 588
    :goto_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 602
    :cond_55
    return-void
.end method
