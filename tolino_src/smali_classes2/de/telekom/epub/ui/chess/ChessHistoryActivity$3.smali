.class Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;
.super Ljava/lang/Object;
.source "ChessHistoryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessHistoryActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->pageCount()I
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$300(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I

    move-result v0

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$100(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I

    move-result v1

    add-int/lit8 v0, v0, -0x1

    if-lt v1, v0, :cond_11

    return-void

    .line 83
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # operator++ for: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$108(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->render()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$200(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "history page "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    # getter for: Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->access$100(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    return-void
.end method
