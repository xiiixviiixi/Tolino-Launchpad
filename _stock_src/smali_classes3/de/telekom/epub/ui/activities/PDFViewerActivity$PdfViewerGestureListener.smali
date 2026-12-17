.class Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ViewerGestureAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PdfViewerGestureListener"
.end annotation


# instance fields
.field private pageViewTouchPoint:Landroid/graphics/PointF;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 229
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->pageViewTouchPoint:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V
    .locals 0

    .line 227
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method

.method private nextPartOfPageBottomCore()V
    .locals 7

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 382
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 383
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isBottomEndReached()Z

    move-result v0

    goto :goto_0

    .line 385
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isEndReached()Z

    move-result v0

    .line 388
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v3}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    cmpl-double v5, v1, v3

    if-ltz v5, :cond_2

    if-eqz v0, :cond_2

    .line 389
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showRecommendations()V

    goto :goto_1

    .line 391
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 392
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 393
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->nextPartOfPageBottom()V

    :cond_3
    :goto_1
    return-void
.end method

.method private nextPartOfPageRightCore(Z)V
    .locals 9

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 336
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isRightEndReached()Z

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    const/4 v2, 0x0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    if-eqz p1, :cond_3

    .line 343
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v7

    sub-double/2addr v7, v3

    cmpl-double p1, v5, v7

    if-gez p1, :cond_2

    .line 344
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 345
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 346
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/PageView;->setStartPageForGesture(Z)V

    .line 347
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$1;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 355
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/PageView;->setStartPageForGesture(Z)V

    goto :goto_1

    .line 358
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v7

    sub-double/2addr v7, v3

    cmpl-double p1, v5, v7

    if-ltz p1, :cond_4

    if-eqz v0, :cond_4

    .line 359
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showRecommendations()V

    goto :goto_1

    .line 361
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 362
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 363
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/PageView;->nextPartOfPageRight(Z)V

    :cond_5
    :goto_1
    return-void
.end method

.method private previousPartOfPageLeftCore(Z)V
    .locals 6

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    .line 428
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v4

    cmpl-double p1, v4, v1

    if-eqz p1, :cond_0

    .line 430
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 431
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1, v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 432
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/views/PageView;->setStartPageForGesture(Z)V

    .line 433
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$2;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 444
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->setStartPageForGesture(Z)V

    goto :goto_0

    .line 447
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v4

    cmpl-double p1, v4, v1

    if-eqz p1, :cond_2

    .line 448
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1, v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 449
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->previousPartOfPageLeft(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private previousPartOfPageTopCore()V
    .locals 2

    .line 461
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->previousPartOfPageTop()V

    :cond_0
    return-void
.end method


# virtual methods
.method public dragBy(FF)Z
    .locals 1

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_0

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/views/PageView;->updateTouchDragBy(FF)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getHeight()F
    .locals 1

    .line 244
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public handleClick(Landroid/graphics/PointF;)Z
    .locals 5

    .line 260
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->pageViewTouchPoint:Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    .line 261
    invoke-static {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr p1, v2

    .line 260
    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 262
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->pageViewTouchPoint:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->getLinkTargetLocationIfItIsALink(Landroid/graphics/PointF;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageNumber()I

    move-result v0

    .line 265
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 266
    invoke-static {}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$100()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "link: tap on link on page "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " at location "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    .line 267
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " detected, navigating to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 266
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showBackToInternalLinkLocationButton(Ljava/lang/String;I)V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    .line 272
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    const/4 p1, 0x1

    goto :goto_0

    .line 275
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isExternalLinkEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 276
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->pageViewTouchPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    float-to-double v1, v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->pageViewTouchPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-double v3, v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getExternalLinkTarget(DD)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->openExternalLink(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public invalidate()V
    .locals 1

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$900(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method

.method public isMenuShownOfInSearchMode()Z
    .locals 1

    .line 487
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public nextPage()V
    .locals 6

    .line 292
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 295
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_1

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showRecommendations()V

    goto :goto_0

    .line 298
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public nextPartOfPage()V
    .locals 6

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->isEndReached()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 312
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showRecommendations()V

    goto :goto_0

    .line 314
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 315
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->nextPartOfPage()Z

    :cond_2
    :goto_0
    return-void
.end method

.method public nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    .line 373
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->nextPartOfPageBottomCore()V

    return-void
.end method

.method public nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 1

    .line 324
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 325
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->previousPartOfPageLeftCore(Z)V

    goto :goto_0

    .line 327
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->nextPartOfPageRightCore(Z)V

    :goto_0
    return-void
.end method

.method public previousPage()V
    .locals 2

    .line 401
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 402
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 403
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    :cond_0
    return-void
.end method

.method public previousPartOfPage()V
    .locals 2

    .line 410
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 412
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->previousPartOfPage()Z

    :cond_0
    return-void
.end method

.method public previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 1

    .line 419
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 420
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->nextPartOfPageRightCore(Z)V

    goto :goto_0

    .line 422
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->previousPartOfPageLeftCore(Z)V

    :goto_0
    return-void
.end method

.method public previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    .line 457
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->previousPartOfPageTopCore()V

    return-void
.end method

.method public toggleMenusVisibility()V
    .locals 2

    .line 470
    invoke-static {}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toggleMenusVisibility()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    goto :goto_0

    .line 474
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->toggleMenusVisibility()V

    :goto_0
    return-void
.end method

.method public touchSpecialPageArea(Landroid/graphics/PointF;)I
    .locals 1

    .line 481
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/PageView;->touchDogear(Landroid/graphics/PointF;)I

    move-result p1

    return p1
.end method
