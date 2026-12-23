.class Lde/telekom/epub/ui/game2048/Game2048Activity$6;
.super Ljava/lang/Object;
.source "Game2048Activity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Activity;->setupSwipe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field final synthetic this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

.field private tracking:Z

.field final synthetic val$minSwipe:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/game2048/Game2048Activity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    iput p2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->val$minSwipe:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->tracking:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 144
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 145
    const/4 v0, 0x1

    if-nez p1, :cond_16

    .line 146
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->downX:F

    .line 147
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->downY:F

    .line 148
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->tracking:Z

    .line 149
    return v0

    .line 151
    :cond_16
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1d

    .line 152
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->tracking:Z

    .line 153
    return v0

    .line 155
    :cond_1d
    if-ne p1, v0, :cond_5d

    .line 156
    iget-boolean p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->tracking:Z

    if-eqz p1, :cond_5c

    .line 157
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->tracking:Z

    .line 158
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v3, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->downX:F

    sub-float/2addr p1, v3

    .line 159
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v3, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->downY:F

    sub-float/2addr p2, v3

    .line 160
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 161
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 162
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v6, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->val$minSwipe:I

    int-to-float v6, v6

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_5c

    .line 164
    const/4 v5, 0x0

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_51

    .line 165
    cmpl-float p1, p1, v5

    if-lez p1, :cond_57

    const/4 v1, 0x1

    goto :goto_57

    .line 167
    :cond_51
    cmpl-float p1, p2, v5

    if-lez p1, :cond_56

    const/4 v2, 0x2

    :cond_56
    move v1, v2

    .line 169
    :cond_57
    :goto_57
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$6;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Activity;->handleSwipe(I)V
    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->access$400(Lde/telekom/epub/ui/game2048/Game2048Activity;I)V

    .line 172
    :cond_5c
    return v0

    .line 174
    :cond_5d
    return v0
.end method
