.class Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PDFViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomListener"
.end annotation


# instance fields
.field private mScaleFactor:F

.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 143
    iput p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V
    .locals 0

    .line 141
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 8

    .line 168
    iget v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    .line 169
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v1

    .line 172
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isMenuVisible:Z

    if-nez v2, :cond_3

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z

    move-result v2

    if-nez v2, :cond_3

    sub-float v0, v1, v0

    float-to-double v2, v0

    const-wide v4, 0x3fc3333333333333L    # 0.15

    const/4 v0, 0x0

    const/4 v6, 0x1

    cmpl-double v7, v2, v4

    if-lez v7, :cond_1

    .line 176
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v2, v6}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 177
    iput v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    .line 178
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v1

    .line 179
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    .line 180
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v3

    iget v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    invoke-virtual {v3, v4, v1, v2}, Lde/telekom/epub/ui/views/PageView;->zoomInPinch(FFF)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 181
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    .line 183
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 184
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 186
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$800(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_2

    :cond_1
    const-wide v4, -0x403ccccccccccccdL    # -0.15

    cmpg-double v7, v2, v4

    if-gez v7, :cond_3

    .line 189
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v2, v6}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 190
    iput v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    .line 191
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v1

    .line 192
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    .line 193
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v3

    iget v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    invoke-virtual {v3, v4, v1, v2}, Lde/telekom/epub/ui/views/PageView;->zoomOutPinch(FFF)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_1

    .line 196
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 197
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 198
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$800(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 200
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    .line 204
    :cond_3
    :goto_2
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScale(Landroid/view/ScaleGestureDetector;)Z

    move-result p1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_0

    .line 152
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enableMandatoryMode(I)V

    .line 153
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;->mScaleFactor:F

    .line 155
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result p1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 161
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    return-void
.end method
