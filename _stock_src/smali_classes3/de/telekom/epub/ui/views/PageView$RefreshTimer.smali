.class Lde/telekom/epub/ui/views/PageView$RefreshTimer;
.super Landroid/os/CountDownTimer;
.source "PageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/PageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshTimer"
.end annotation


# instance fields
.field private startPageLocation:Ljava/lang/String;

.field private startPageNumber:I

.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/views/PageView;Landroid/view/View;I)V
    .locals 4

    .line 279
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/PageView;

    int-to-long v0, p3

    const-wide/16 v2, 0x3e8

    .line 280
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 281
    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 297
    invoke-static {}, Lde/telekom/epub/ui/views/PageView;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "autorefresh after fastrun..."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/views/PageView;->access$502(Lde/telekom/epub/ui/views/PageView;Z)Z

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PageView;->access$600(Lde/telekom/epub/ui/views/PageView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    if-eqz v0, :cond_1

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    .line 304
    iget v1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageNumber:I

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageNumber()I

    move-result v2

    sub-int/2addr v1, v2

    if-lez v1, :cond_0

    .line 306
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageLocation:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageNumber:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showForwardToFastpageTurn(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    if-gez v1, :cond_1

    .line 308
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageLocation:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageNumber:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showBackToFastpageTurn(Ljava/lang/String;I)V

    .line 312
    :cond_1
    :goto_0
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    .line 313
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->view:Landroid/view/View;

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :cond_2
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

.method public setStartPageLocation(Ljava/lang/String;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageLocation:Ljava/lang/String;

    return-void
.end method

.method public setStartPageNumber(I)V
    .locals 0

    .line 289
    iput p1, p0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->startPageNumber:I

    return-void
.end method
