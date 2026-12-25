.class Lde/telekom/epub/ui/game2048/Game2048Ui$2;
.super Ljava/lang/Object;
.source "Game2048Ui.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 73
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 74
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 75
    if-nez v0, :cond_13

    .line 76
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_24

    .line 77
    :cond_13
    const/4 v2, 0x3

    if-ne v0, v2, :cond_1a

    .line 78
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    goto :goto_24

    .line 79
    :cond_1a
    const/4 v2, 0x2

    if-ne v0, v2, :cond_24

    .line 80
    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$000(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setPressed(Z)V

    .line 82
    :cond_24
    :goto_24
    return v1
.end method
