.class Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessGameActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessGameActivity$8;)V
    .registers 2

    .line 378
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 381
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 382
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v2, v2, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->engine:Lde/telekom/epub/ui/chess/ChessEngine;
    invoke-static {v2}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1100(Lde/telekom/epub/ui/chess/ChessGameActivity;)Lde/telekom/epub/ui/chess/ChessEngine;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v3, v3, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->difficulty:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1400(Lde/telekom/epub/ui/chess/ChessGameActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/ui/chess/ChessAi;->choose(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/lang/String;)Lde/telekom/epub/ui/chess/ChessEngine$Move;

    move-result-object v2

    .line 383
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    .line 384
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;->this$1:Lde/telekom/epub/ui/chess/ChessGameActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessGameActivity$8;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$1700(Lde/telekom/epub/ui/chess/ChessGameActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;

    invoke-direct {v1, p0, v2, v3, v4}, Lde/telekom/epub/ui/chess/ChessGameActivity$8$1$1;-><init>(Lde/telekom/epub/ui/chess/ChessGameActivity$8$1;Lde/telekom/epub/ui/chess/ChessEngine$Move;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 400
    return-void
.end method
