.class Lde/telekom/epub/ui/chess/ChessActivity$3;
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

    .line 80
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity$3;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    const-string v1, "easy"

    # invokes: Lde/telekom/epub/ui/chess/ChessActivity;->setDifficulty(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessActivity;->access$100(Lde/telekom/epub/ui/chess/ChessActivity;Ljava/lang/String;)V

    .line 84
    return-void
.end method
