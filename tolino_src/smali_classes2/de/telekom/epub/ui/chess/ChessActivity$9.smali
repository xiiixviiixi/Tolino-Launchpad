.class Lde/telekom/epub/ui/chess/ChessActivity$9;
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

    .line 119
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity$9;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 122
    const-string v0, "TOLINO_CHESS"

    const-string v1, "open history"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity$9;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessActivity$9;->this$0:Lde/telekom/epub/ui/chess/ChessActivity;

    const-class v3, Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/chess/ChessActivity;->startActivity(Landroid/content/Intent;)V

    .line 124
    return-void
.end method
