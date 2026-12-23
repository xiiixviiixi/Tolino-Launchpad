.class Lde/telekom/epub/ui/chess/ChessHeader$2;
.super Landroid/content/BroadcastReceiver;
.source "ChessHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessHeader;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/chess/ChessHeader;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessHeader;)V
    .registers 2

    .line 67
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader$2;->this$0:Lde/telekom/epub/ui/chess/ChessHeader;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 70
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader$2;->this$0:Lde/telekom/epub/ui/chess/ChessHeader;

    # invokes: Lde/telekom/epub/ui/chess/ChessHeader;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessHeader;->access$100(Lde/telekom/epub/ui/chess/ChessHeader;)V

    .line 71
    return-void
.end method
