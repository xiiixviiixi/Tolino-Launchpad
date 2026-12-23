.class final Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;
.super Ljava/lang/Object;
.source "ChessEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/chess/ChessEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final bk:Z

.field final board:[I

.field final bq:Z

.field final ep:I

.field final fullMove:I

.field final halfMove:I

.field final move:Lde/telekom/epub/ui/chess/ChessEngine$Move;

.field final side:I

.field final wk:Z

.field final wq:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessEngine;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    .registers 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->board:[I
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$000(Lde/telekom/epub/ui/chess/ChessEngine;)[I

    move-result-object v0

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->board:[I

    .line 50
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->side:I
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$100(Lde/telekom/epub/ui/chess/ChessEngine;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->side:I

    .line 51
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$200(Lde/telekom/epub/ui/chess/ChessEngine;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->wk:Z

    .line 52
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$300(Lde/telekom/epub/ui/chess/ChessEngine;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->wq:Z

    .line 53
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$400(Lde/telekom/epub/ui/chess/ChessEngine;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->bk:Z

    .line 54
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$500(Lde/telekom/epub/ui/chess/ChessEngine;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->bq:Z

    .line 55
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->ep:I
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$600(Lde/telekom/epub/ui/chess/ChessEngine;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->ep:I

    .line 56
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$700(Lde/telekom/epub/ui/chess/ChessEngine;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->halfMove:I

    .line 57
    # getter for: Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessEngine;->access$800(Lde/telekom/epub/ui/chess/ChessEngine;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->fullMove:I

    .line 58
    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->move:Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 59
    return-void
.end method
