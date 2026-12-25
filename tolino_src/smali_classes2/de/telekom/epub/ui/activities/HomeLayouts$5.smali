.class Lde/telekom/epub/ui/activities/HomeLayouts$5;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->bindShelf(Landroid/app/Activity;Landroid/view/View;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$shelf:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 420
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$shelf:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 422
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$shelf:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3d

    .line 423
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$5;->val$shelf:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 424
    const-string v2, "row_cover_box"

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$200(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 425
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 426
    if-eqz v2, :cond_3a

    if-gtz v1, :cond_1e

    goto :goto_3a

    .line 427
    :cond_1e
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 428
    if-nez v3, :cond_25

    goto :goto_3a

    .line 429
    :cond_25
    int-to-float v1, v1

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v1, v1, v4

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 430
    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v1, :cond_3a

    .line 431
    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 432
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    :cond_3a
    :goto_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 435
    :cond_3d
    return-void
.end method
