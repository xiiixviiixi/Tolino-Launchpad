.class Lde/telekom/epub/ui/chess/ChessGameActivity$8;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessGameActivity;->scheduleCpuMove()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessGameActivity;)V
    .registers 2

    .line 352
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 355
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$602(Lde/telekom/epub/ui/chess/ChessGameActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_b7

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$700(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_b7

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$800(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_b7

    .line 357
    :cond_20
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$900(Lde/telekom/epub/ui/chess/ChessGameActivity;)Lde/telekom/epub/ui/chess/ChessEngine;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1000(Lde/telekom/epub/ui/chess/ChessGameActivity;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3e

    .line 358
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$802(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1100(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 360
    return-void

    .line 362
    :cond_3e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 363
    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;
    invoke-static {v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$900(Lde/telekom/epub/ui/chess/ChessGameActivity;)Lde/telekom/epub/ui/chess/ChessEngine;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;
    invoke-static {v4}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1200(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lde/telekom/epub/ui/chess/ChessAi;->choose(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/lang/String;)Lde/telekom/epub/ui/chess/ChessEngine$Move;

    move-result-object v3

    .line 364
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    .line 365
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$802(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 366
    const-string v0, "TOLINO_CHESS"

    if-nez v3, :cond_6b

    .line 367
    const-string v1, "cpu no move"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->checkGameOver()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1300(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 369
    return-void

    .line 371
    :cond_6b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cpu "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1200(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1400(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1400(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    invoke-static {v0, v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$500(Lde/telekom/epub/ui/chess/ChessGameActivity;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 374
    return-void

    .line 356
    :cond_b7
    :goto_b7
    return-void
.end method
