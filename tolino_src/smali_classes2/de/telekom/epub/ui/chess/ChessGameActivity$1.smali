.class Lde/telekom/epub/ui/chess/ChessGameActivity$1;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;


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

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSquareTap(I)V
    .registers 3

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->handleTap(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$000(Lde/telekom/epub/ui/chess/ChessGameActivity;I)V

    .line 94
    return-void
.end method
