.class Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

.field final synthetic val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

.field final synthetic val$ms:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;Lde/telekom/epub/ui/chess/ChessEngine$Move;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    iput-wide p3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$ms:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$700(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_be

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_be

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->val$generation:I

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v1, v1, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v1, v1, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuGeneration:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$800(Lde/telekom/epub/ui/chess/ChessGameActivity;)I

    move-result v1

    if-ne v0, v1, :cond_be

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    .line 388
    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->gameOver:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$900(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_be

    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1000(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_be

    .line 389
    :cond_43
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->cpuThinking:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1002(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    const-string v1, "TOLINO_CHESS"

    if-nez v0, :cond_62

    .line 391
    const-string v0, "cpu no move"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->checkGameOver()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1500(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 393
    return-void

    .line 395
    :cond_62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cpu "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v2, v2, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v2, v2, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1400(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    iget v2, v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1600(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    iget v2, v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->sqName(I)Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1600(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$ms:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->this$2:Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;->val$m:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$500(Lde/telekom/epub/ui/chess/ChessGameActivity;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 398
    return-void

    .line 388
    :cond_be
    :goto_be
    return-void
.end method
