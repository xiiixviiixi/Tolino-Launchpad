.class Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->onPageChanged(DZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

.field final synthetic val$chapterNavigationUsed:Z

.field final synthetic val$newPageNum:D


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;DZ)V
    .locals 0

    .line 908
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->val$newPageNum:D

    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->val$chapterNavigationUsed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 912
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->val$newPageNum:D

    double-to-int v0, v0

    .line 913
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_0

    .line 914
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->adaptSeekBarSlider()V

    .line 916
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4600(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 917
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const-string v2, "navigationGoBackPageNumber: %s, navigationGoForwardPageNumber: %s, newPageNumAsInt: %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 920
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    .line 921
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v1

    const/4 v2, 0x4

    const/4 v4, -0x1

    if-eq v1, v4, :cond_2

    .line 922
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v1

    if-gt v0, v1, :cond_1

    .line 923
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 925
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 927
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->invalidate()V

    .line 928
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->postInvalidate()V

    .line 929
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateChapterPosition()V

    .line 931
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v1

    if-eq v1, v4, :cond_4

    .line 932
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v1

    if-lt v0, v1, :cond_3

    .line 933
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 935
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 937
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 938
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->postInvalidate()V

    .line 939
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateChapterPosition()V

    .line 943
    :cond_4
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->val$chapterNavigationUsed:Z

    if-eqz v0, :cond_5

    .line 944
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    instance-of v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v0, :cond_5

    .line 945
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getEpubView()Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0, v3, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 950
    :cond_5
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    instance-of v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz v0, :cond_6

    .line 951
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->postFramebuffer()V

    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->onPageChanged(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method
