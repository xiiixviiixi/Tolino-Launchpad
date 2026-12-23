.class final Lde/telekom/epub/ui/chess/ChessStore$Entry;
.super Ljava/lang/Object;
.source "ChessStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/chess/ChessStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field difficulty:Ljava/lang/String;

.field mode:Ljava/lang/String;

.field moves:I

.field playerColor:Ljava/lang/String;

.field result:Ljava/lang/String;

.field time:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method colorLabel()Ljava/lang/String;
    .registers 3

    .line 38
    const-string v0, "white"

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "White"

    return-object v0

    .line 39
    :cond_d
    const-string v0, "black"

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "Black"

    return-object v0

    .line 40
    :cond_1a
    const-string v0, "-"

    return-object v0
.end method

.method dateLabel()Ljava/lang/String;
    .registers 3

    .line 49
    iget-wide v0, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->time:J

    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessStore;->stamp(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method modeLabel()Ljava/lang/String;
    .registers 4

    .line 29
    const-string v0, "cpu"

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 30
    const-string v0, "easy"

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "Easy"

    goto :goto_26

    .line 31
    :cond_17
    const-string v0, "hard"

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "Hard"

    goto :goto_26

    :cond_24
    const-string v0, "Med"

    .line 32
    :goto_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vs CPU ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 34
    :cond_40
    const-string v0, "2 Players"

    return-object v0
.end method

.method resultLabel()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_e

    .line 45
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    return-object v0

    .line 44
    :cond_e
    :goto_e
    const-string v0, "DRAW"

    return-object v0
.end method
