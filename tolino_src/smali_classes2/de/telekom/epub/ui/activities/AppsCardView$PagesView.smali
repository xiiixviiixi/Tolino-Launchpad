.class final Lde/telekom/epub/ui/activities/AppsCardView$PagesView;
.super Landroid/widget/LinearLayout;
.source "AppsCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AppsCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PagesView"
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private dragged:Z

.field onNext:Ljava/lang/Runnable;

.field onPrev:Ljava/lang/Runnable;

.field private final touchSlop:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->setOrientation(I)V

    .line 48
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->touchSlop:I

    .line 49
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 53
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 54
    const/4 v1, 0x0

    if-nez v0, :cond_16

    .line 55
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->downX:F

    .line 56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->downY:F

    .line 57
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->dragged:Z

    goto :goto_7b

    .line 58
    :cond_16
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_42

    .line 59
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->downX:F

    sub-float/2addr v0, v1

    .line 60
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->downY:F

    sub-float/2addr v1, v2

    .line 61
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->touchSlop:I

    int-to-float v4, v4

    cmpl-float v2, v2, v4

    if-lez v2, :cond_7a

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7a

    .line 62
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->dragged:Z

    goto :goto_7a

    .line 64
    :cond_42
    if-ne v0, v3, :cond_7a

    .line 65
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->dragged:Z

    if-eqz v0, :cond_7b

    .line 66
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->dragged:Z

    .line 67
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->downX:F

    sub-float/2addr v0, v1

    .line 68
    nop

    .line 69
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_5c

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->onNext:Ljava/lang/Runnable;

    if-eqz v2, :cond_5c

    goto :goto_66

    .line 70
    :cond_5c
    cmpl-float v0, v0, v1

    if-lez v0, :cond_65

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->onPrev:Ljava/lang/Runnable;

    if-eqz v2, :cond_65

    goto :goto_66

    .line 71
    :cond_65
    const/4 v2, 0x0

    :goto_66
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 72
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 73
    invoke-super {p0, v0}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 74
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 75
    if-eqz v2, :cond_7b

    .line 76
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 77
    return v3

    .line 64
    :cond_7a
    :goto_7a
    nop

    .line 81
    :cond_7b
    :goto_7b
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
