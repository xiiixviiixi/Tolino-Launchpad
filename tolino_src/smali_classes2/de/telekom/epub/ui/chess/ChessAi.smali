.class final Lde/telekom/epub/ui/chess/ChessAi;
.super Ljava/lang/Object;
.source "ChessAi.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choose(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/lang/String;)Lde/telekom/epub/ui/chess/ChessEngine$Move;
    .registers 4

    .line 11
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v0

    .line 12
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 13
    :cond_c
    const-string v1, "easy"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 14
    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    .line 15
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    return-object p0

    .line 17
    :cond_28
    const-string v1, "hard"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 18
    invoke-static {p0, v0}, Lde/telekom/epub/ui/chess/ChessAi;->chooseHard(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/util/ArrayList;)Lde/telekom/epub/ui/chess/ChessEngine$Move;

    move-result-object p0

    return-object p0

    .line 20
    :cond_35
    invoke-static {p0, v0}, Lde/telekom/epub/ui/chess/ChessAi;->chooseMedium(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/util/ArrayList;)Lde/telekom/epub/ui/chess/ChessEngine$Move;

    move-result-object p0

    return-object p0
.end method

.method private static chooseHard(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/util/ArrayList;)Lde/telekom/epub/ui/chess/ChessEngine$Move;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/ui/chess/ChessEngine;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    .line 55
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 56
    nop

    .line 57
    const/high16 v3, -0x80000000

    const/4 v4, 0x0

    :goto_f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_7e

    .line 58
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 59
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/chess/ChessEngine;->makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 60
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v6

    .line 62
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_34

    .line 63
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->isCheck()Z

    move-result v6

    if-eqz v6, :cond_32

    const v6, 0xf4240

    goto :goto_73

    :cond_32
    const/4 v6, 0x0

    goto :goto_73

    .line 65
    :cond_34
    nop

    .line 66
    const v7, 0x7fffffff

    const/4 v8, 0x0

    :goto_39
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_71

    .line 67
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 68
    invoke-virtual {p0, v9}, Lde/telekom/epub/ui/chess/ChessEngine;->makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->materialScore()I

    move-result v9

    mul-int v9, v9, v0

    .line 70
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->isCheck()Z

    move-result v10

    if-eqz v10, :cond_64

    .line 71
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_62

    .line 72
    const v9, -0xf4240

    goto :goto_64

    .line 74
    :cond_62
    add-int/lit8 v9, v9, -0x14

    .line 77
    :cond_64
    :goto_64
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->unmakeMove()V

    .line 78
    if-ge v9, v7, :cond_6a

    move v7, v9

    .line 79
    :cond_6a
    if-gt v7, v3, :cond_6e

    move v6, v7

    goto :goto_72

    .line 66
    :cond_6e
    add-int/lit8 v8, v8, 0x1

    goto :goto_39

    :cond_71
    move v6, v7

    .line 81
    :goto_72
    nop

    .line 83
    :goto_73
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->unmakeMove()V

    .line 84
    if-le v6, v3, :cond_7b

    .line 85
    nop

    .line 86
    move-object v2, v5

    move v3, v6

    .line 57
    :cond_7b
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 89
    :cond_7e
    return-object v2
.end method

.method private static chooseMedium(Lde/telekom/epub/ui/chess/ChessEngine;Ljava/util/ArrayList;)Lde/telekom/epub/ui/chess/ChessEngine$Move;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/ui/chess/ChessEngine;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;"
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->getSide()I

    move-result v0

    .line 26
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 27
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 28
    nop

    .line 29
    const/high16 v4, -0x80000000

    :goto_13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_5b

    .line 30
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 31
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/chess/ChessEngine;->makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 32
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->materialScore()I

    move-result v6

    mul-int v6, v6, v0

    .line 33
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->isCheck()Z

    move-result v7

    if-eqz v7, :cond_3f

    .line 34
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->legalMoves()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3c

    .line 35
    const v6, 0x7a120

    goto :goto_4a

    .line 37
    :cond_3c
    add-int/lit8 v6, v6, 0x23

    goto :goto_4a

    .line 39
    :cond_3f
    const v7, 0x61a80

    if-ge v6, v7, :cond_4a

    .line 40
    const/4 v7, 0x3

    invoke-virtual {v1, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 42
    :cond_4a
    :goto_4a
    iget-boolean v7, v5, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    if-eqz v7, :cond_50

    add-int/lit8 v6, v6, 0xa

    .line 43
    :cond_50
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->unmakeMove()V

    .line 44
    if-le v6, v4, :cond_58

    .line 45
    nop

    .line 46
    move-object v3, v5

    move v4, v6

    .line 29
    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 49
    :cond_5b
    return-object v3
.end method
