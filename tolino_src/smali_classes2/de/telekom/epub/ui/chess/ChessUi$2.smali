.class Lde/telekom/epub/ui/chess/ChessUi$2;
.super Ljava/lang/Object;
.source "ChessUi.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 65
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 66
    if-nez v0, :cond_13

    .line 67
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_24

    .line 68
    :cond_13
    const/4 v2, 0x3

    if-ne v0, v2, :cond_1a

    .line 69
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    goto :goto_24

    .line 70
    :cond_1a
    const/4 v2, 0x2

    if-ne v0, v2, :cond_24

    .line 71
    invoke-static {p1, p2}, Lde/telekom/epub/ui/chess/ChessUi;->inside(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setPressed(Z)V

    .line 73
    :cond_24
    :goto_24
    return v1
.end method
