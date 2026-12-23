.class Lde/telekom/epub/ui/chess/ChessHeader$1;
.super Ljava/lang/Object;
.source "ChessHeader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessHeader;->bind()V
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

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader$1;->this$0:Lde/telekom/epub/ui/chess/ChessHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 35
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader$1;->this$0:Lde/telekom/epub/ui/chess/ChessHeader;

    # getter for: Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessHeader;->access$000(Lde/telekom/epub/ui/chess/ChessHeader;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 36
    return-void
.end method
