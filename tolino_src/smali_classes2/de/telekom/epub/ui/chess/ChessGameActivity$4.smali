.class Lde/telekom/epub/ui/chess/ChessGameActivity$4;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessGameActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 117
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$4;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$4;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$300(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    # setter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$302(Lde/telekom/epub/ui/chess/ChessGameActivity;Z)Z

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "flip="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$4;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessGameActivity;->flipped:Z
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$300(Lde/telekom/epub/ui/chess/ChessGameActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$4;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->renderAll()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$400(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 123
    return-void
.end method
