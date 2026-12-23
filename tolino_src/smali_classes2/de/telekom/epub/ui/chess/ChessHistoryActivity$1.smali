.class Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;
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

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;->this$0:Lde/telekom/epub/ui/chess/ChessHistoryActivity;

    const-string v1, "Clear History"

    const-string v2, "Delete all saved games?"

    const-string v3, "CLEAR"

    const-string v4, "CANCEL"

    new-instance v5, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1$1;-><init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;)V

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/ui/chess/ChessDialogs;->showConfirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 67
    return-void
.end method
