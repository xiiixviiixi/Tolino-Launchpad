.class Lde/telekom/epub/ui/game2048/Game2048Ui$4;
.super Ljava/lang/Object;
.source "Game2048Ui.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Ui;->bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pressedBg:I

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$view:Landroid/widget/ImageView;

    iput p2, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$pressedBg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 93
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 94
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_13

    .line 95
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$view:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$pressedBg:I

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->setIconPressed(Landroid/widget/ImageView;IZ)V
    invoke-static {p2, v0, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$100(Landroid/widget/ImageView;IZ)V

    .line 96
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    goto :goto_3c

    .line 97
    :cond_13
    if-ne v0, v1, :cond_1d

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$view:Landroid/widget/ImageView;

    iget p2, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$pressedBg:I

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->setIconPressed(Landroid/widget/ImageView;IZ)V
    invoke-static {p1, p2, v2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$100(Landroid/widget/ImageView;IZ)V

    goto :goto_3c

    .line 99
    :cond_1d
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2b

    .line 100
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$view:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$pressedBg:I

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->setIconPressed(Landroid/widget/ImageView;IZ)V
    invoke-static {p2, v0, v2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$100(Landroid/widget/ImageView;IZ)V

    .line 101
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_3c

    .line 102
    :cond_2b
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3c

    .line 103
    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$000(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$view:Landroid/widget/ImageView;

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Ui$4;->val$pressedBg:I

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Ui;->setIconPressed(Landroid/widget/ImageView;IZ)V
    invoke-static {v0, v1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->access$100(Landroid/widget/ImageView;IZ)V

    .line 105
    invoke-virtual {p1, p2}, Landroid/view/View;->setPressed(Z)V

    .line 107
    :cond_3c
    :goto_3c
    return v2
.end method
