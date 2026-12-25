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

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessGameActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 366
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    iput p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 369
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->pendingCpu:Ljava/lang/Runnable;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$602(Lde/telekom/epub/ui/chess/ChessGameActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 370
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$700(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_6a

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6a

    iget v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->val$generation:I

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuGeneration:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$800(Lde/telekom/epub/ui/chess/ChessGameActivity;)I

    move-result v1

    if-ne v0, v1, :cond_6a

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    .line 371
    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$900(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_6a

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1000(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_6a

    .line 372
    :cond_31
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1100(Lde/telekom/epub/ui/chess/ChessGameActivity;)Lde/telekom/epub/ui/chess/ChessEngine;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->playerColor:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1200(Lde/telekom/epub/ui/chess/ChessGameActivity;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4f

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1002(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1300(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 375
    return-void

    .line 378
    :cond_4f
    :try_start_4f
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuExecutor:Ljava/util/concurrent/ExecutorService;
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1800(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity$8;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5d
    .catchall {:try_start_4f .. :try_end_5d} :catchall_5e

    .line 405
    goto :goto_69

    .line 402
    :catchall_5e
    move-exception v0

    .line 403
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1002(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->updateButtons()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1300(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 406
    :goto_69
    return-void

    .line 371
    :cond_6a
    :goto_6a
    return-void
.end method
