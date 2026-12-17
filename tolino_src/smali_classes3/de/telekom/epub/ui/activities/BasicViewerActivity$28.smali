.class Lde/telekom/epub/ui/activities/BasicViewerActivity$28;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->initTouchToLeaveRecommendations(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downX:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$navigationBackThreshold:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V
    .locals 0

    .line 3148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->val$navigationBackThreshold:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 3155
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 3160
    :cond_0
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->downX:I

    if-lez p1, :cond_3

    .line 3161
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 3162
    iget p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->downX:I

    sub-int p2, p1, p2

    int-to-float p2, p2

    const/4 v1, -0x1

    .line 3163
    iput v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->downX:I

    .line 3164
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sget v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_FLING_DISTANCE_PIXEL:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_3

    .line 3166
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return v0

    .line 3169
    :cond_1
    iget p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->val$navigationBackThreshold:I

    if-le p2, p1, :cond_3

    .line 3170
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return v0

    .line 3157
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;->downX:I

    :cond_3
    :goto_0
    return v0
.end method
