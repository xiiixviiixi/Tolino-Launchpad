.class Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;
.super Ljava/lang/Object;
.source "ChessHistoryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;->this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;->this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessStore;->clearHistory(Landroid/content/Context;)V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;->this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$000(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;->this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$102(Lde/telekom/epub/ui/chess/ChessHistoryActivity;I)I

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;->this$1:Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->render()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$200(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V

    .line 64
    const-string v0, "TOLINO_CHESS"

    const-string v1, "history cleared"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    return-void
.end method
