.class Lde/telekom/epub/ui/manga/MangaActivity$13;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->fitResumeHeight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 2

    .line 544
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 547
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_f5

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_f5

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->page:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$600(Lde/telekom/epub/ui/manga/MangaActivity;)I

    move-result v0

    if-eqz v0, :cond_1a

    goto/16 :goto_f5

    .line 548
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_f4

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_f4

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_34

    goto/16 :goto_f4

    .line 549
    :cond_34
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_41

    return-void

    .line 550
    :cond_41
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_4e

    return-void

    .line 551
    :cond_4e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 552
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 553
    if-gtz v1, :cond_63

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 554
    :cond_63
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    .line 555
    if-lez v0, :cond_f3

    if-gtz v1, :cond_73

    goto/16 :goto_f3

    .line 556
    :cond_73
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v2, v1

    .line 557
    sub-int/2addr v0, v2

    .line 558
    const/4 v1, 0x1

    if-gt v0, v1, :cond_8e

    return-void

    .line 559
    :cond_8e
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 560
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 561
    if-gtz v2, :cond_a6

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 562
    :cond_a6
    if-gtz v2, :cond_a9

    return-void

    .line 563
    :cond_a9
    add-int/2addr v2, v0

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 564
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCoverBox:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_f2

    .line 566
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    .line 567
    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 568
    if-lez v0, :cond_f2

    .line 569
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCoverBox:Landroid/view/View;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 570
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 571
    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 572
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->resumeCoverBox:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    :cond_f2
    return-void

    .line 555
    :cond_f3
    :goto_f3
    return-void

    .line 548
    :cond_f4
    :goto_f4
    return-void

    .line 547
    :cond_f5
    :goto_f5
    return-void
.end method
