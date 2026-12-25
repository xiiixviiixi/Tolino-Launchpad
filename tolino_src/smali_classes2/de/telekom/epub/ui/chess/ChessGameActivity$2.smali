.class Lde/telekom/epub/ui/chess/ChessGameActivity$2;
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

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$2;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$2;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->undoMove()V
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$100(Lde/telekom/epub/ui/chess/ChessGameActivity;)V

    .line 108
    return-void
.end method
