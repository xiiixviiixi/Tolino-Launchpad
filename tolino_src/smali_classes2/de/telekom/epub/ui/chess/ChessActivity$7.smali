.class Lde/telekom/epub/ui/chess/ChessActivity$7;
.super Ljava/lang/Object;
.source "ChessActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/chess/ChessActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessActivity;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity$7;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity$7;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    const/4 v1, -0x1

    # invokes: Lde/telekom/epub/ui/chess/ChessActivity;->setPlayerColor(I)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessActivity;->access$200(Lde/telekom/epub/ui/chess/ChessActivity;I)V

    .line 108
    return-void
.end method
