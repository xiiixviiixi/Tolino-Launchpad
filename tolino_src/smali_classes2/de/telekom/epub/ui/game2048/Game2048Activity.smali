.class public final Lde/telekom/epub/ui/game2048/Game2048Activity;
.super Landroid/app/Activity;
.source "Game2048Activity.java"


# static fields
.field private static final FLASH_EVERY_MOVES:I = 0xf

.field private static final TAG:Ljava/lang/String; = "TOLINO_2048"


# instance fields
.field private beatBest:Z

.field private bestScore:I

.field private bestView:Landroid/widget/TextView;

.field private boardView:Lde/telekom/epub/ui/game2048/Game2048BoardView;

.field private final engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

.field private gameOver:Z

.field private hasPrev:Z

.field private hasWon:Z

.field private header:Lde/telekom/epub/ui/game2048/Game2048Header;

.field private moveBefore:[I

.field private moveCount:I

.field private overBestBadge:Landroid/widget/TextView;

.field private overOverlay:Landroid/view/View;

.field private overScore:Landroid/widget/TextView;

.field private playAgainButton:Landroid/widget/TextView;

.field private prevBoard:[I

.field private prevScore:I

.field private rootView:Landroid/view/View;

.field private scoreView:Landroid/widget/TextView;

.field private undoButton:Landroid/widget/TextView;

.field private winKeepButton:Landroid/widget/TextView;

.field private winNewButton:Landroid/widget/TextView;

.field private winOverlay:Landroid/view/View;

.field private winScore:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-direct {v0}, Lde/telekom/epub/ui/game2048/Game2048Engine;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    .line 35
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    .line 36
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    .line 37
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    .line 38
    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    .line 39
    const/16 v1, 0x10

    new-array v2, v1, [I

    iput-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 40
    new-array v1, v1, [I

    iput-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    .line 41
    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 42
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/game2048/Game2048Activity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->undoMove()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/game2048/Game2048Activity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->startNewGame()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/game2048/Game2048Activity;)Landroid/view/View;
    .registers 1

    .line 15
    iget-object p0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/game2048/Game2048Activity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->checkGameOver()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/game2048/Game2048Activity;I)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->handleSwipe(I)V

    return-void
.end method

.method private checkGameOver()V
    .registers 3

    .line 342
    iget-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->isOverlayVisible(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 344
    return-void

    .line 346
    :cond_d
    iget-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    if-nez v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->canMove()Z

    move-result v0

    if-nez v0, :cond_44

    .line 347
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    .line 348
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->showGameOver()V

    .line 349
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 350
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/game2048/Game2048Eink;->fullRefresh(Landroid/view/View;Z)V

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "game over on load score="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_2048"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    .line 352
    :cond_44
    iget-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    if-eqz v0, :cond_4b

    .line 353
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->showGameOver()V

    .line 355
    :cond_4b
    :goto_4b
    return-void
.end method

.method private static engineHasTile([I)Z
    .registers 4

    .line 205
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    array-length v2, p0

    if-ge v1, v2, :cond_e

    .line 206
    aget v2, p0, v1

    if-eqz v2, :cond_b

    const/4 p0, 0x1

    return p0

    .line 205
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 208
    :cond_e
    return v0
.end method

.method private handleSwipe(I)V
    .registers 7

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->isOverlayVisible(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_fb

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->isOverlayVisible(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_fb

    .line 227
    :cond_12
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v0, v0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    .line 228
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/ui/game2048/Game2048Engine;->move(I[I)Z

    move-result p1

    if-nez p1, :cond_21

    return-void

    .line 230
    :cond_21
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 231
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    iput-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 232
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    .line 233
    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 234
    const/4 p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    .line 235
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    add-int/2addr v0, p1

    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v0, v0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    if-le v0, v1, :cond_43

    .line 237
    iput-boolean p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v0, v0, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    .line 241
    :cond_43
    nop

    .line 242
    iget-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    if-nez v0, :cond_56

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->maxTile()I

    move-result v0

    const/16 v1, 0x800

    if-lt v0, v1, :cond_56

    .line 243
    iput-boolean p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    .line 244
    const/4 v0, 0x1

    goto :goto_57

    .line 246
    :cond_56
    const/4 v0, 0x0

    :goto_57
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/game2048/Game2048Engine;->canMove()Z

    move-result v1

    .line 247
    xor-int/2addr v1, p1

    iput-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    .line 249
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->render()V

    .line 251
    const-string v2, " moves="

    const-string v3, "TOLINO_2048"

    if-eqz v0, :cond_a2

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "win reached score="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v4, v4, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->showWin()V

    .line 254
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/game2048/Game2048Eink;->fullRefresh(Landroid/view/View;Z)V

    .line 256
    if-eqz v1, :cond_a1

    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    if-eqz p1, :cond_a1

    .line 258
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->updateGameOverViews()V

    .line 260
    :cond_a1
    return-void

    .line 262
    :cond_a2
    if-eqz v1, :cond_d4

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "game over score="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->showGameOver()V

    .line 265
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/game2048/Game2048Eink;->fullRefresh(Landroid/view/View;Z)V

    .line 267
    return-void

    .line 269
    :cond_d4
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 270
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    rem-int/lit8 v0, v0, 0xf

    if-nez v0, :cond_fa

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "auto gc16 flash moves="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/game2048/Game2048Eink;->fullRefresh(Landroid/view/View;Z)V

    .line 274
    :cond_fa
    return-void

    .line 226
    :cond_fb
    :goto_fb
    return-void
.end method

.method private isOverlayVisible(Landroid/view/View;)Z
    .registers 2

    .line 358
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method private loadState()V
    .registers 6

    .line 181
    invoke-static {p0}, Lde/telekom/epub/ui/game2048/Game2048Store;->load(Landroid/content/Context;)Lde/telekom/epub/ui/game2048/Game2048Store$State;

    move-result-object v0

    .line 182
    iget v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->best:I

    iput v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    .line 183
    iget-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    iget-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    invoke-static {v1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->engineHasTile([I)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 184
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget-object v3, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    iget v4, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->score:I

    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/ui/game2048/Game2048Engine;->load([II)V

    .line 185
    iget-boolean v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasWon:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    .line 186
    iget-boolean v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->beatBest:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    .line 187
    iget v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->moves:I

    iput v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    .line 188
    iget-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevBoard:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 189
    iget v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevScore:I

    iput v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 190
    iget-boolean v0, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasPrev:Z

    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    goto :goto_55

    .line 192
    :cond_3d
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->reset()V

    .line 193
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    .line 194
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    .line 195
    iput v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    .line 196
    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 197
    iput v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 198
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    .line 199
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 201
    :goto_55
    iput-boolean v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    .line 202
    return-void
.end method

.method private render()V
    .registers 3

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->boardView:Lde/telekom/epub/ui/game2048/Game2048BoardView;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget-object v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setBoard([I)V

    .line 310
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->scoreView:Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestView:Landroid/widget/TextView;

    if-eqz v0, :cond_27

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    :cond_27
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->undoButton:Landroid/widget/TextView;

    if-eqz v0, :cond_30

    .line 313
    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 315
    :cond_30
    return-void
.end method

.method private saveState()V
    .registers 3

    .line 212
    new-instance v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;

    invoke-direct {v0}, Lde/telekom/epub/ui/game2048/Game2048Store$State;-><init>()V

    .line 213
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget-object v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->board:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    .line 214
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    iput v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->score:I

    .line 215
    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    iput v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->best:I

    .line 216
    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    iput-boolean v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasWon:Z

    .line 217
    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    iput-boolean v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->beatBest:Z

    .line 218
    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    iput v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->moves:I

    .line 219
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevBoard:[I

    .line 220
    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    iput v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevScore:I

    .line 221
    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    iput-boolean v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasPrev:Z

    .line 222
    invoke-static {p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Store;->save(Landroid/content/Context;Lde/telekom/epub/ui/game2048/Game2048Store$State;)V

    .line 223
    return-void
.end method

.method private setupSwipe()V
    .registers 4

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->boardView:Lde/telekom/epub/ui/game2048/Game2048BoardView;

    if-nez v0, :cond_5

    return-void

    .line 136
    :cond_5
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    .line 137
    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 138
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->boardView:Lde/telekom/epub/ui/game2048/Game2048BoardView;

    new-instance v2, Lde/telekom/epub/ui/game2048/Game2048Activity$6;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/game2048/Game2048Activity$6;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;I)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 178
    return-void
.end method

.method private showGameOver()V
    .registers 3

    .line 324
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->updateGameOverViews()V

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    if-eqz v0, :cond_c

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 326
    :cond_c
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    if-eqz v0, :cond_14

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 327
    :cond_14
    return-void
.end method

.method private showWin()V
    .registers 4

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winScore:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Score "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v2, v2, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    if-eqz v0, :cond_26

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 320
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    if-eqz v0, :cond_2f

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 321
    :cond_2f
    return-void
.end method

.method private startNewGame()V
    .registers 3

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->reset()V

    .line 294
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    .line 295
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    .line 296
    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    .line 297
    const/16 v1, 0x10

    new-array v1, v1, [I

    iput-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 298
    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 299
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    .line 300
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_21

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 302
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    if-eqz v0, :cond_28

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 303
    :cond_28
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->render()V

    .line 304
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new game best="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_2048"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    return-void
.end method

.method private undoMove()V
    .registers 4

    .line 277
    iget-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    if-nez v0, :cond_5

    return-void

    .line 278
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    iget v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/game2048/Game2048Engine;->load([II)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 280
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    iput-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevBoard:[I

    .line 281
    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveBefore:[I

    .line 282
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->prevScore:I

    .line 283
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasPrev:Z

    .line 284
    iput-boolean v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->gameOver:Z

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_26

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 286
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    if-eqz v0, :cond_2d

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 287
    :cond_2d
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->render()V

    .line 288
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "undo score="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " moves="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_2048"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    return-void
.end method

.method private updateGameOverViews()V
    .registers 4

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overScore:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Score "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v2, v2, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overBestBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_4a

    .line 332
    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->beatBest:Z

    if-eqz v1, :cond_45

    .line 333
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NEW BEST "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overBestBadge:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4a

    .line 336
    :cond_45
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 339
    :cond_4a
    :goto_4a
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    const-string p1, "activity_game2048"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/game2048/Game2048Ui;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 49
    const-string v0, "TOLINO_2048"

    if-nez p1, :cond_18

    .line 50
    const-string p1, "activity_game2048 layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->finish()V

    .line 52
    return-void

    .line 54
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->setContentView(I)V

    .line 56
    const-string p1, "game2048_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    .line 57
    const-string p1, "game2048_board"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/game2048/Game2048BoardView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->boardView:Lde/telekom/epub/ui/game2048/Game2048BoardView;

    .line 58
    const-string p1, "game2048_score"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->scoreView:Landroid/widget/TextView;

    .line 59
    const-string p1, "game2048_best"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestView:Landroid/widget/TextView;

    .line 60
    const-string p1, "game2048_undo"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->undoButton:Landroid/widget/TextView;

    .line 61
    const-string p1, "game2048_win_overlay"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;

    .line 62
    const-string p1, "game2048_win_score"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winScore:Landroid/widget/TextView;

    .line 63
    const-string p1, "game2048_win_keep"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winKeepButton:Landroid/widget/TextView;

    .line 64
    const-string p1, "game2048_win_new"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winNewButton:Landroid/widget/TextView;

    .line 65
    const-string p1, "game2048_gameover_overlay"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overOverlay:Landroid/view/View;

    .line 66
    const-string p1, "game2048_over_score"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overScore:Landroid/widget/TextView;

    .line 67
    const-string p1, "game2048_over_best"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->overBestBadge:Landroid/widget/TextView;

    .line 68
    const-string p1, "game2048_over_play_again"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->playAgainButton:Landroid/widget/TextView;

    .line 70
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->rootView:Landroid/view/View;

    invoke-static {p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->applyCrispText(Landroid/view/View;)V

    .line 72
    new-instance p1, Lde/telekom/epub/ui/game2048/Game2048Header;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/game2048/Game2048Header;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->header:Lde/telekom/epub/ui/game2048/Game2048Header;

    .line 73
    invoke-virtual {p1}, Lde/telekom/epub/ui/game2048/Game2048Header;->bind()V

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->undoButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Activity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/game2048/Game2048Activity$1;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 81
    const-string p1, "game2048_new_game"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/game2048/Game2048Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 82
    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Activity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/game2048/Game2048Activity$2;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 89
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winKeepButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Activity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/game2048/Game2048Activity$3;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 97
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->winNewButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Activity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/game2048/Game2048Activity$4;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 104
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->playAgainButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/game2048/Game2048Activity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/game2048/Game2048Activity$5;-><init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/game2048/Game2048Ui;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 112
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->setupSwipe()V

    .line 114
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->loadState()V

    .line 115
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->render()V

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "open score="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->engine:Lde/telekom/epub/ui/game2048/Game2048Engine;

    iget v1, v1, Lde/telekom/epub/ui/game2048/Game2048Engine;->score:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " best="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->bestScore:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " moves="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->moveCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " won="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->hasWon:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->checkGameOver()V

    .line 119
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 129
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 130
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->saveState()V

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->header:Lde/telekom/epub/ui/game2048/Game2048Header;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Header;->pause()V

    .line 132
    :cond_d
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 123
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity;->header:Lde/telekom/epub/ui/game2048/Game2048Header;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/game2048/Game2048Header;->resume()V

    .line 125
    :cond_a
    return-void
.end method
