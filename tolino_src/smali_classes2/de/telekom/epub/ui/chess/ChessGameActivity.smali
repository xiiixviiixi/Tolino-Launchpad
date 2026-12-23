.class public final Lde/telekom/epub/ui/chess/ChessGameActivity;
.super Landroid/app/Activity;
.source "ChessGameActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_CHESS"


# instance fields
.field private boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

.field private bottomDetail:Landroid/widget/TextView;

.field private bottomLabel:Landroid/widget/TextView;

.field private cpuThinking:Z

.field private difficulty:Ljava/lang/String;

.field private final engine:Lde/telekom/epub/ui/chess/ChessEngine;

.field private flipButton:Landroid/widget/TextView;

.field private flipped:Z

.field private gameOver:Z

.field private gameOverHeadline:Landroid/widget/TextView;

.field private gameOverOverlay:Landroid/view/View;

.field private gameOverSub:Landroid/widget/TextView;

.field private header:Lde/telekom/epub/ui/chess/ChessHeader;

.field private initialFlipped:Z

.field private mainMenuButton:Landroid/widget/TextView;

.field private newGameButton:Landroid/widget/TextView;

.field private pendingCpu:Ljava/lang/Runnable;

.field private playAgainButton:Landroid/widget/TextView;

.field private playerColor:I

.field private rootView:Landroid/view/View;

.field private savedResult:Z

.field private selected:I

.field private final selectedMoves:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;"
        }
    .end annotation
.end field

.field private statusView:Landroid/widget/TextView;

.field private topDetail:Landroid/widget/TextView;

.field private topLabel:Landroid/widget/TextView;

.field private undoButton:Landroid/widget/TextView;

.field private vsCpu:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    new-instance v0, Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-direct {v0}, Lde/telekom/epub/ui/chess/ChessEngine;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    .line 36
    const-string v1, "med"

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;

    .line 37
    iput v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->initialFlipped:Z

    .line 39
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    .line 40
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 41
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    .line 42
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->savedResult:Z

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/chess/ChessGameActivity;I)V
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->handleTap(I)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->undoMove()V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/chess/ChessGameActivity;)I
    .registers 1

    .line 13
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/lang/String;
    .registers 1

    .line 13
    iget-object p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->checkGameOver()V

    return-void
.end method

.method static synthetic access$1400(I)Ljava/lang/String;
    .registers 1

    .line 13
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->startNewGame()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z
    .registers 1

    .line 13
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    return p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z
    .registers 2

    .line 13
    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/chess/ChessGameActivity;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    return-void
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/chess/ChessGameActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 2

    .line 13
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z
    .registers 1

    .line 13
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z
    .registers 1

    .line 13
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z
    .registers 2

    .line 13
    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/chess/ChessGameActivity;)Lde/telekom/epub/ui/chess/ChessEngine;
    .registers 1

    .line 13
    iget-object p0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    return-object p0
.end method

.method private applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    .registers 5

    .line 332
    if-eqz p1, :cond_9b

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-eqz v0, :cond_8

    goto/16 :goto_9b

    .line 333
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    .line 334
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/chess/ChessEngine;->makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 335
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 336
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "move "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2c

    const-string v0, "W"

    goto :goto_2e

    :cond_2c
    const-string v0, "B"

    :goto_2e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    .line 338
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 339
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    if-eqz v1, :cond_70

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->promoLetter(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    :cond_70
    const-string p1, ""

    :goto_72
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 337
    const-string v0, "TOLINO_CHESS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 341
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->checkGameOver()V

    .line 342
    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-nez p1, :cond_9a

    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz p1, :cond_9a

    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result p1

    iget v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-eq p1, v0, :cond_9a

    .line 343
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->scheduleCpuMove()V

    .line 345
    :cond_9a
    return-void

    .line 332
    :cond_9b
    :goto_9b
    return-void
.end method

.method private checkGameOver()V
    .registers 6

    .line 397
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v0

    .line 398
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->isCheck()Z

    move-result v1

    .line 399
    nop

    .line 400
    nop

    .line 401
    nop

    .line 402
    nop

    .line 403
    nop

    .line 405
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const-string v2, "DRAW"

    const-string v3, ""

    if-eqz v0, :cond_66

    .line 406
    if-eqz v1, :cond_53

    .line 407
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    neg-int v0, v0

    .line 408
    nop

    .line 409
    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    const-string v2, "WIN"

    const/4 v3, 0x1

    const-string v4, "Checkmate"

    if-eqz v1, :cond_45

    .line 410
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-ne v0, v1, :cond_33

    goto :goto_34

    :cond_33
    const/4 v3, 0x0

    .line 411
    :goto_34
    if-eqz v3, :cond_39

    const-string v0, "You Win!"

    goto :goto_3b

    :cond_39
    const-string v0, "You Lose!"

    .line 412
    :goto_3b
    if-eqz v3, :cond_3e

    goto :goto_40

    :cond_3e
    const-string v2, "LOSS"

    .line 413
    :goto_40
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->colorKey(I)Ljava/lang/String;

    move-result-object v3

    .line 414
    goto :goto_9f

    .line 415
    :cond_45
    if-ne v0, v3, :cond_4a

    const-string v1, "White Wins!"

    goto :goto_4c

    :cond_4a
    const-string v1, "Black Wins!"

    .line 416
    :goto_4c
    nop

    .line 417
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->colorKey(I)Ljava/lang/String;

    move-result-object v3

    move-object v0, v1

    goto :goto_9f

    .line 420
    :cond_53
    nop

    .line 421
    nop

    .line 422
    nop

    .line 423
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_61

    iget v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->colorKey(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :cond_61
    const-string v0, "Stalemate"

    const-string v4, "No legal moves"

    goto :goto_9f

    .line 425
    :cond_66
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isFiftyMoveDraw()Z

    move-result v0

    const-string v1, "Draw"

    if-eqz v0, :cond_82

    .line 426
    nop

    .line 427
    nop

    .line 428
    nop

    .line 429
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_7e

    iget v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->colorKey(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :cond_7e
    const-string v4, "50-move rule"

    move-object v0, v1

    goto :goto_9f

    .line 430
    :cond_82
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isInsufficientMaterial()Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 431
    nop

    .line 432
    nop

    .line 433
    nop

    .line 434
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_98

    iget v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->colorKey(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :cond_98
    const-string v4, "Insufficient material"

    move-object v0, v1

    goto :goto_9f

    .line 430
    :cond_9c
    const/4 v2, 0x0

    move-object v0, v2

    move-object v4, v0

    .line 436
    :goto_9f
    if-nez v0, :cond_a2

    return-void

    .line 437
    :cond_a2
    invoke-direct {p0, v0, v4, v2, v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->finishGame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    return-void
.end method

.method private static colorKey(I)Ljava/lang/String;
    .registers 2

    .line 467
    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    const-string p0, "white"

    goto :goto_8

    :cond_6
    const-string p0, "black"

    :goto_8
    return-object p0
.end method

.method private detailForColor(IIIII)Ljava/lang/String;
    .registers 7

    .line 256
    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    rsub-int/lit8 p4, p5, 0xf

    goto :goto_8

    :cond_6
    rsub-int/lit8 p4, p4, 0xf

    .line 257
    :goto_8
    if-ne p1, v0, :cond_c

    .line 258
    sub-int/2addr p2, p3

    goto :goto_e

    :cond_c
    sub-int p2, p3, p2

    .line 259
    :goto_e
    if-lez p2, :cond_24

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "+"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_28

    :cond_24
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 260
    :goto_28
    if-nez p2, :cond_2c

    const-string p1, "Even"

    .line 261
    :cond_2c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Captured: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "  |  "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static displayValue(I)I
    .registers 1

    .line 231
    packed-switch p0, :pswitch_data_e

    .line 242
    const/4 p0, 0x0

    return p0

    .line 240
    :pswitch_5
    const/16 p0, 0x9

    return p0

    .line 238
    :pswitch_8
    const/4 p0, 0x5

    return p0

    .line 236
    :pswitch_a
    const/4 p0, 0x3

    return p0

    .line 233
    :pswitch_c
    const/4 p0, 0x1

    return p0

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_c
        :pswitch_a
        :pswitch_a
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method private finishGame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 441
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    .line 442
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    .line 443
    const/4 v2, -0x1

    iput v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 444
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 445
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 447
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverHeadline:Landroid/widget/TextView;

    if-eqz v2, :cond_18

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    :cond_18
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverSub:Landroid/widget/TextView;

    if-eqz v2, :cond_1f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    :cond_1f
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverOverlay:Landroid/view/View;

    if-eqz p2, :cond_26

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 451
    :cond_26
    iget-boolean p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->savedResult:Z

    if-nez p2, :cond_55

    .line 452
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->savedResult:Z

    .line 453
    new-instance p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;

    invoke-direct {p2}, Lde/telekom/epub/ui/chess/ChessStore$Entry;-><init>()V

    .line 454
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_38

    const-string v0, "cpu"

    goto :goto_3a

    :cond_38
    const-string v0, "2p"

    :goto_3a
    iput-object v0, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->mode:Ljava/lang/String;

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;

    iput-object v0, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    .line 456
    iput-object p4, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    .line 457
    iput-object p3, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    .line 458
    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {p4}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result p4

    iput p4, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->moves:I

    .line 459
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p2, Lde/telekom/epub/ui/chess/ChessStore$Entry;->time:J

    .line 460
    invoke-static {p0, p2}, Lde/telekom/epub/ui/chess/ChessStore;->addEntry(Landroid/content/Context;Lde/telekom/epub/ui/chess/ChessStore$Entry;)V

    .line 462
    :cond_55
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "game over headline="

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " result="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " moves="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    .line 463
    invoke-virtual {p2}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 462
    const-string p2, "TOLINO_CHESS"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    return-void
.end method

.method private handleTap(I)V
    .registers 11

    .line 275
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-nez v0, :cond_113

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    if-eqz v0, :cond_a

    goto/16 :goto_113

    .line 276
    :cond_a
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-eq v0, v1, :cond_19

    return-void

    .line 277
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getBoard()[I

    move-result-object v0

    .line 278
    aget v0, v0, p1

    .line 280
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    const-string v2, "TOLINO_CHESS"

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v1, :cond_a0

    .line 281
    if-ne p1, v1, :cond_37

    .line 282
    iput v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 283
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 284
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 285
    return-void

    .line 287
    :cond_37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 288
    const/4 v6, 0x0

    :goto_3d
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_57

    .line 289
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 290
    iget v8, v7, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v8, p1, :cond_54

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 288
    :cond_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_3d

    .line 292
    :cond_57
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a0

    .line 293
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v5, :cond_96

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "promotion picker from="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    invoke-static {v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " to="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    new-instance p1, Lde/telekom/epub/ui/chess/ChessGameActivity$7;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity$7;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;Ljava/util/ArrayList;)V

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessDialogs;->showPromotion(Landroid/content/Context;Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;)V

    goto :goto_9f

    .line 308
    :cond_96
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 310
    :goto_9f
    return-void

    .line 314
    :cond_a0
    if-eqz v0, :cond_102

    if-lez v0, :cond_a5

    goto :goto_a6

    :cond_a5
    const/4 v5, -0x1

    :goto_a6
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    if-ne v5, v0, :cond_102

    .line 315
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v0

    .line 318
    nop

    :goto_bc
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_d4

    .line 319
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 320
    iget v3, v1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-ne v3, p1, :cond_d1

    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    :cond_d1
    add-int/lit8 v4, v4, 0x1

    goto :goto_bc

    .line 322
    :cond_d4
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "select "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " moves="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_111

    .line 324
    :cond_102
    iget p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    if-ltz p1, :cond_111

    .line 325
    iput v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 326
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 327
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    goto :goto_112

    .line 324
    :cond_111
    :goto_111
    nop

    .line 329
    :goto_112
    return-void

    .line 275
    :cond_113
    :goto_113
    return-void
.end method

.method private labelForColor(I)Ljava/lang/String;
    .registers 5

    .line 247
    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    const-string v0, "White"

    goto :goto_8

    :cond_6
    const-string v0, "Black"

    .line 248
    :goto_8
    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v1, :cond_2d

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-ne p1, v2, :cond_18

    const-string p1, "You ("

    goto :goto_1a

    :cond_18
    const-string p1, "CPU ("

    :goto_1a
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 251
    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " Player"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static promoLetter(I)Ljava/lang/String;
    .registers 2

    .line 477
    const/4 v0, 0x4

    if-ne p0, v0, :cond_6

    const-string p0, "R"

    return-object p0

    .line 478
    :cond_6
    const/4 v0, 0x3

    if-ne p0, v0, :cond_c

    const-string p0, "B"

    return-object p0

    .line 479
    :cond_c
    const/4 v0, 0x2

    if-ne p0, v0, :cond_12

    const-string p0, "N"

    return-object p0

    .line 480
    :cond_12
    const-string p0, "Q"

    return-object p0
.end method

.method private renderAll()V
    .registers 6

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    if-eqz v0, :cond_13

    .line 178
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->getBoard()[I

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    iget-boolean v4, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/chess/ChessBoardView;->setState([IILjava/util/List;Z)V

    .line 180
    :cond_13
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->updateStatus()V

    .line 181
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->updatePlayers()V

    .line 182
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V

    .line 183
    return-void
.end method

.method private scheduleCpuMove()V
    .registers 5

    .line 348
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    if-eqz v0, :cond_9

    goto :goto_29

    .line 349
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-ne v0, v1, :cond_14

    return-void

    .line 350
    :cond_14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    .line 351
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V

    .line 352
    new-instance v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$8;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;

    .line 376
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    const-wide/16 v2, 0x64

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/ui/chess/ChessBoardView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 377
    return-void

    .line 348
    :cond_29
    :goto_29
    return-void
.end method

.method private static sqName(I)Ljava/lang/String;
    .registers 4

    .line 471
    rem-int/lit8 v0, p0, 0x8

    add-int/lit8 v0, v0, 0x61

    int-to-char v0, v0

    .line 472
    div-int/lit8 p0, p0, 0x8

    rsub-int/lit8 p0, p0, 0x8

    .line 473
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private startNewGame()V
    .registers 3

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->reset()V

    .line 162
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    .line 163
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->savedResult:Z

    .line 164
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    .line 165
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 167
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->initialFlipped:Z

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverOverlay:Landroid/view/View;

    if-eqz v0, :cond_21

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 169
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    if-eqz v0, :cond_2a

    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->setFlipped(Z)V

    .line 170
    :cond_2a
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 171
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-eq v0, v1, :cond_3e

    .line 172
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->scheduleCpuMove()V

    .line 174
    :cond_3e
    return-void
.end method

.method private undoMove()V
    .registers 4

    .line 380
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-nez v0, :cond_5f

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    if-eqz v0, :cond_9

    goto :goto_5f

    .line 381
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result v0

    .line 382
    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v1, :cond_22

    .line 383
    const/4 v1, 0x2

    if-ge v0, v1, :cond_17

    return-void

    .line 384
    :cond_17
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->undo()Z

    .line 385
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->undo()Z

    goto :goto_2b

    .line 387
    :cond_22
    const/4 v1, 0x1

    if-ge v0, v1, :cond_26

    return-void

    .line 388
    :cond_26
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->undo()Z

    .line 390
    :goto_2b
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selected:I

    .line 391
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->selectedMoves:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 392
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V

    .line 393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "undo from="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    return-void

    .line 380
    :cond_5f
    :goto_5f
    return-void
.end method

.method private updateButtons()V
    .registers 4

    .line 265
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->undoButton:Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_2b

    .line 266
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-nez v0, :cond_25

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    if-nez v0, :cond_25

    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    .line 267
    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_25

    goto :goto_23

    :cond_1b
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getMoveCount()I

    move-result v0

    if-lt v0, v1, :cond_25

    :goto_23
    const/4 v0, 0x1

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 268
    :goto_26
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->undoButton:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 270
    :cond_2b
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->newGameButton:Landroid/widget/TextView;

    if-eqz v0, :cond_35

    iget-boolean v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    xor-int/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 271
    :cond_35
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipButton:Landroid/widget/TextView;

    if-eqz v0, :cond_3c

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 272
    :cond_3c
    return-void
.end method

.method private updatePlayers()V
    .registers 13

    .line 197
    nop

    .line 198
    nop

    .line 199
    nop

    .line 200
    nop

    .line 201
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getBoard()[I

    move-result-object v0

    .line 202
    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_f
    const/16 v2, 0x40

    if-ge v1, v2, :cond_30

    .line 203
    aget v2, v0, v1

    .line 204
    if-nez v2, :cond_18

    goto :goto_2d

    .line 205
    :cond_18
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 206
    const/4 v4, 0x6

    if-ne v3, v4, :cond_20

    goto :goto_2d

    .line 207
    :cond_20
    invoke-static {v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->displayValue(I)I

    move-result v3

    .line 208
    if-lez v2, :cond_2a

    .line 209
    add-int/2addr v9, v3

    .line 210
    add-int/lit8 v10, v10, 0x1

    goto :goto_2d

    .line 212
    :cond_2a
    add-int/2addr v8, v3

    .line 213
    add-int/lit8 v11, v11, 0x1

    .line 202
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 216
    :cond_30
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    if-eqz v0, :cond_37

    const/4 v0, 0x1

    const/4 v3, 0x1

    goto :goto_39

    :cond_37
    const/4 v0, -0x1

    const/4 v3, -0x1

    .line 217
    :goto_39
    neg-int v0, v3

    .line 218
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->topLabel:Landroid/widget/TextView;

    if-eqz v1, :cond_45

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->labelForColor(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    :cond_45
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->bottomLabel:Landroid/widget/TextView;

    if-eqz v1, :cond_50

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->labelForColor(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    :cond_50
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->topDetail:Landroid/widget/TextView;

    if-eqz v1, :cond_60

    .line 221
    move-object v2, p0

    move v4, v9

    move v5, v8

    move v6, v10

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/chess/ChessGameActivity;->detailForColor(IIIII)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_60
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->bottomDetail:Landroid/widget/TextView;

    if-eqz v1, :cond_71

    .line 225
    move-object v2, p0

    move v3, v0

    move v4, v9

    move v5, v8

    move v6, v10

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/chess/ChessGameActivity;->detailForColor(IIIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    :cond_71
    return-void
.end method

.method private updateStatus()V
    .registers 4

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->statusView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 187
    :cond_5
    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z

    if-eqz v1, :cond_f

    .line 188
    const-string v1, "Game Over"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    return-void

    .line 191
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    const-string v0, "White to Move"

    goto :goto_1d

    :cond_1b
    const-string v0, "Black to Move"

    .line 192
    :goto_1d
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/chess/ChessEngine;->isCheck()Z

    move-result v1

    if-eqz v1, :cond_38

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CHECK!  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 193
    :cond_38
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 48
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    const-string p1, "activity_chess_game"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 50
    const-string v0, "TOLINO_CHESS"

    if-nez p1, :cond_18

    .line 51
    const-string p1, "activity_chess_game layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->finish()V

    .line 53
    return-void

    .line 55
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->setContentView(I)V

    .line 57
    const-string p1, "chess_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->rootView:Landroid/view/View;

    .line 58
    const-string p1, "chess_board"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/chess/ChessBoardView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    .line 59
    const-string p1, "chess_header_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->statusView:Landroid/widget/TextView;

    .line 60
    const/4 v1, 0x0

    if-eqz p1, :cond_49

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 61
    :cond_49
    const-string p1, "chess_top_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->topLabel:Landroid/widget/TextView;

    .line 62
    const-string p1, "chess_top_detail"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->topDetail:Landroid/widget/TextView;

    .line 63
    const-string p1, "chess_bottom_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->bottomLabel:Landroid/widget/TextView;

    .line 64
    const-string p1, "chess_bottom_detail"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->bottomDetail:Landroid/widget/TextView;

    .line 65
    const-string p1, "chess_undo"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->undoButton:Landroid/widget/TextView;

    .line 66
    const-string p1, "chess_new_game"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->newGameButton:Landroid/widget/TextView;

    .line 67
    const-string p1, "chess_flip"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipButton:Landroid/widget/TextView;

    .line 68
    const-string p1, "chess_gameover_overlay"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverOverlay:Landroid/view/View;

    .line 69
    const-string p1, "chess_go_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverHeadline:Landroid/widget/TextView;

    .line 70
    const-string p1, "chess_go_sub"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOverSub:Landroid/widget/TextView;

    .line 71
    const-string p1, "chess_go_play_again"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playAgainButton:Landroid/widget/TextView;

    .line 72
    const-string p1, "chess_go_menu"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->mainMenuButton:Landroid/widget/TextView;

    .line 74
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 75
    const-string v2, "mode"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "2p"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    xor-int/2addr v2, v4

    iput-boolean v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    .line 76
    const-string v2, "difficulty"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 77
    const-string v5, "easy"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_121

    const-string v5, "hard"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_121

    const-string v5, "med"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_123

    .line 78
    :cond_121
    iput-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;

    .line 80
    :cond_123
    const-string v2, "color"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    const-string v2, "black"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v5, -0x1

    if-eqz p1, :cond_134

    const/4 p1, -0x1

    goto :goto_135

    :cond_134
    const/4 p1, 0x1

    :goto_135
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    .line 82
    iget-boolean v6, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v6, :cond_13e

    if-ne p1, v5, :cond_13e

    const/4 v1, 0x1

    :cond_13e
    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->initialFlipped:Z

    .line 83
    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->rootView:Landroid/view/View;

    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessUi;->applyCrispText(Landroid/view/View;)V

    .line 87
    new-instance p1, Lde/telekom/epub/ui/chess/ChessHeader;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/chess/ChessHeader;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    .line 88
    invoke-virtual {p1}, Lde/telekom/epub/ui/chess/ChessHeader;->bind()V

    .line 90
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$1;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->setListener(Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;)V

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->undoButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$2;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 102
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->newGameButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$3;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 109
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->flipButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$4;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 117
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playAgainButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$5;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->mainMenuButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$6;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 132
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "game open mode="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->vsCpu:Z

    if-eqz v1, :cond_19e

    const-string v3, "cpu"

    :cond_19e
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " difficulty="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " color="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 134
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I

    if-ne v1, v5, :cond_1b9

    goto :goto_1bb

    :cond_1b9
    const-string v2, "white"

    :goto_1bb
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->startNewGame()V

    .line 136
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 152
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 153
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->boardView:Lde/telekom/epub/ui/chess/ChessBoardView;

    if-eqz v1, :cond_11

    .line 155
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 157
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;

    .line 158
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 146
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->pause()V

    .line 148
    :cond_a
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 140
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->resume()V

    .line 142
    :cond_a
    return-void
.end method
