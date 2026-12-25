.class public final Lde/telekom/epub/ui/chess/ChessEngine;
.super Ljava/lang/Object;
.source "ChessEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/chess/ChessEngine$Move;,
        Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;
    }
.end annotation


# static fields
.field public static final BISHOP:I = 0x3

.field public static final BLACK:I = -0x1

.field public static final EMPTY:I = 0x0

.field public static final KING:I = 0x6

.field public static final KNIGHT:I = 0x2

.field public static final PAWN:I = 0x1

.field public static final QUEEN:I = 0x5

.field public static final ROOK:I = 0x4

.field public static final WHITE:I = 0x1


# instance fields
.field private bk:Z

.field private final board:[I

.field private bq:Z

.field private ep:I

.field private fullMove:I

.field private halfMove:I

.field private side:I

.field private final stack:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;",
            ">;"
        }
    .end annotation
.end field

.field private wk:Z

.field private wq:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const/16 v0, 0x40

    new-array v0, v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    .line 63
    const/4 v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 64
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    .line 66
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    .line 67
    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    .line 68
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    .line 69
    const/4 v1, 0x0

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    .line 70
    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    .line 74
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->reset()V

    .line 75
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/chess/ChessEngine;)[I
    .registers 1

    .line 9
    iget-object p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/chess/ChessEngine;)I
    .registers 1

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/chess/ChessEngine;)Z
    .registers 1

    .line 9
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/chess/ChessEngine;)Z
    .registers 1

    .line 9
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/chess/ChessEngine;)Z
    .registers 1

    .line 9
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/chess/ChessEngine;)Z
    .registers 1

    .line 9
    iget-boolean p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/chess/ChessEngine;)I
    .registers 1

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/chess/ChessEngine;)I
    .registers 1

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/chess/ChessEngine;)I
    .registers 1

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    return p0
.end method

.method private addPromotions(IIZZLjava/util/ArrayList;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZZ",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)V"
        }
    .end annotation

    .line 354
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x5

    const/4 v3, 0x4

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    .line 355
    const/4 v1, 0x0

    :goto_9
    if-ge v1, v3, :cond_1e

    .line 356
    new-instance v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v2, p1, p2}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 357
    aget v4, v0, v1

    iput v4, v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    .line 358
    iput-boolean p3, v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 359
    iput-boolean p4, v2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->enPassant:Z

    .line 360
    invoke-virtual {p5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 355
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 362
    :cond_1e
    return-void
.end method

.method private apply(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    .registers 14

    .line 215
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 216
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    iget v2, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    aget v1, v1, v2

    .line 217
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 218
    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    iget v4, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aget v3, v3, v4

    .line 219
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_1d

    iget-boolean v3, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->enPassant:Z

    if-eqz v3, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v3, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v3, 0x1

    .line 220
    :goto_1e
    if-ne v2, v4, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    .line 222
    :goto_23
    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    iget v7, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    aput v5, v6, v7

    .line 223
    iget-boolean v6, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->enPassant:Z

    if-eqz v6, :cond_40

    .line 224
    if-ne v0, v4, :cond_31

    const/4 v6, -0x8

    goto :goto_33

    :cond_31
    const/16 v6, 0x8

    .line 225
    :goto_33
    iget v7, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    sub-int/2addr v7, v6

    .line 226
    if-ltz v7, :cond_40

    const/16 v6, 0x40

    if-ge v7, v6, :cond_40

    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v5, v6, v7

    .line 228
    :cond_40
    iget v6, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    if-eqz v6, :cond_4f

    .line 229
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    iget v6, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    iget v7, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    mul-int v7, v7, v0

    aput v7, v1, v6

    goto :goto_55

    .line 231
    :cond_4f
    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    iget v7, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aput v1, v6, v7

    .line 234
    :goto_55
    iget-boolean v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleKing:Z

    const/4 v6, -0x4

    const/16 v7, 0x38

    const/16 v8, 0x3f

    const/4 v9, 0x7

    const/4 v10, 0x4

    if-eqz v1, :cond_73

    .line 235
    if-ne v0, v4, :cond_6b

    .line 236
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v5, v1, v8

    .line 237
    const/16 v6, 0x3d

    aput v10, v1, v6

    goto :goto_89

    .line 239
    :cond_6b
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v5, v1, v9

    .line 240
    const/4 v11, 0x5

    aput v6, v1, v11

    goto :goto_89

    .line 242
    :cond_73
    iget-boolean v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleQueen:Z

    if-eqz v1, :cond_89

    .line 243
    if-ne v0, v4, :cond_82

    .line 244
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v5, v1, v7

    .line 245
    const/16 v6, 0x3b

    aput v10, v1, v6

    goto :goto_89

    .line 247
    :cond_82
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v5, v1, v5

    .line 248
    const/4 v11, 0x3

    aput v6, v1, v11

    .line 252
    :cond_89
    :goto_89
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    const/16 v6, 0x3c

    if-eq v1, v6, :cond_93

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v1, v6, :cond_97

    .line 253
    :cond_93
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    .line 254
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    .line 256
    :cond_97
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-eq v1, v8, :cond_9f

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v1, v8, :cond_a1

    :cond_9f
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    .line 257
    :cond_a1
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-eq v1, v7, :cond_a9

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v1, v7, :cond_ab

    :cond_a9
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    .line 258
    :cond_ab
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-eq v1, v10, :cond_b3

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v1, v10, :cond_b7

    .line 259
    :cond_b3
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    .line 260
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    .line 262
    :cond_b7
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-eq v1, v9, :cond_bf

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-ne v1, v9, :cond_c1

    :cond_bf
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    .line 263
    :cond_c1
    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    if-eqz v1, :cond_c9

    iget v1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    if-nez v1, :cond_cb

    :cond_c9
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    .line 265
    :cond_cb
    const/4 v1, -0x1

    if-eqz v2, :cond_e5

    iget v6, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    iget v7, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_e5

    .line 266
    iget v6, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    iget p1, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    add-int/2addr v6, p1

    div-int/lit8 v6, v6, 0x2

    iput v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    goto :goto_e7

    .line 268
    :cond_e5
    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    .line 271
    :goto_e7
    if-nez v2, :cond_f2

    if-eqz v3, :cond_ec

    goto :goto_f2

    .line 272
    :cond_ec
    iget p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    add-int/2addr p1, v4

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    goto :goto_f4

    .line 271
    :cond_f2
    :goto_f2
    iput v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    .line 274
    :goto_f4
    if-ne v0, v1, :cond_fb

    iget p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    add-int/2addr p1, v4

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    .line 275
    :cond_fb
    neg-int p1, v0

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 276
    return-void
.end method

.method private generateKing(IIIILjava/util/ArrayList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)V"
        }
    .end annotation

    .line 417
    const/4 v0, -0x1

    const/4 v1, -0x1

    :goto_2
    const/4 v2, 0x0

    const/4 v3, 0x7

    const/4 v4, 0x1

    if-gt v1, v4, :cond_42

    .line 418
    const/4 v5, -0x1

    :goto_8
    if-gt v5, v4, :cond_3f

    .line 419
    if-nez v1, :cond_f

    if-nez v5, :cond_f

    goto :goto_3c

    .line 420
    :cond_f
    add-int v6, p2, v1

    .line 421
    add-int v7, p3, v5

    .line 422
    if-ltz v6, :cond_3c

    if-gt v6, v3, :cond_3c

    if-ltz v7, :cond_3c

    if-le v7, v3, :cond_1c

    goto :goto_3c

    .line 423
    :cond_1c
    mul-int/lit8 v6, v6, 0x8

    add-int/2addr v6, v7

    .line 424
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v7, v7, v6

    .line 425
    if-eqz v7, :cond_2d

    if-lez v7, :cond_29

    const/4 v8, 0x1

    goto :goto_2a

    :cond_29
    const/4 v8, -0x1

    :goto_2a
    if-ne v8, p4, :cond_2d

    goto :goto_3c

    .line 426
    :cond_2d
    new-instance v8, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v8, p1, v6}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 427
    if-eqz v7, :cond_36

    const/4 v6, 0x1

    goto :goto_37

    :cond_36
    const/4 v6, 0x0

    :goto_37
    iput-boolean v6, v8, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 428
    invoke-virtual {p5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 418
    :cond_3c
    :goto_3c
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 417
    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 431
    :cond_42
    const/4 p2, 0x4

    if-ne p4, v4, :cond_b8

    const/16 p3, 0x3c

    if-ne p1, p3, :cond_b8

    .line 432
    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    if-eqz p1, :cond_7d

    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    const/16 p4, 0x3f

    aget p4, p1, p4

    if-ne p4, p2, :cond_7d

    const/16 p4, 0x3d

    aget v1, p1, p4

    if-nez v1, :cond_7d

    const/16 v1, 0x3e

    aget p1, p1, v1

    if-nez p1, :cond_7d

    .line 433
    invoke-direct {p0, p3, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_7d

    invoke-direct {p0, p4, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_7d

    .line 434
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_7d

    .line 435
    new-instance p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {p1, p3, v1}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 436
    iput-boolean v4, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleKing:Z

    .line 437
    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    :cond_7d
    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    if-eqz p1, :cond_121

    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    const/16 p4, 0x38

    aget p4, p1, p4

    if-ne p4, p2, :cond_121

    const/16 p2, 0x39

    aget p2, p1, p2

    if-nez p2, :cond_121

    const/16 p2, 0x3a

    aget p4, p1, p2

    if-nez p4, :cond_121

    const/16 p4, 0x3b

    aget p1, p1, p4

    if-nez p1, :cond_121

    .line 440
    invoke-direct {p0, p3, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    .line 441
    invoke-direct {p0, p4, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    invoke-direct {p0, p2, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    .line 442
    new-instance p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {p1, p3, p2}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 443
    iput-boolean v4, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleQueen:Z

    .line 444
    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 445
    goto :goto_121

    .line 446
    :cond_b8
    if-ne p4, v0, :cond_121

    if-ne p1, p2, :cond_121

    .line 447
    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    const/4 p3, -0x4

    if-eqz p1, :cond_ed

    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget p4, p1, v3

    if-ne p4, p3, :cond_ed

    const/4 p4, 0x5

    aget v0, p1, p4

    if-nez v0, :cond_ed

    const/4 v0, 0x6

    aget p1, p1, v0

    if-nez p1, :cond_ed

    .line 448
    invoke-direct {p0, p2, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_ed

    invoke-direct {p0, p4, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_ed

    .line 449
    invoke-direct {p0, v0, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_ed

    .line 450
    new-instance p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 451
    iput-boolean v4, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleKing:Z

    .line 452
    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 454
    :cond_ed
    iget-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    if-eqz p1, :cond_121

    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget p4, p1, v2

    if-ne p4, p3, :cond_121

    aget p3, p1, v4

    if-nez p3, :cond_121

    const/4 p3, 0x2

    aget p4, p1, p3

    if-nez p4, :cond_121

    const/4 p4, 0x3

    aget p1, p1, p4

    if-nez p1, :cond_121

    .line 455
    invoke-direct {p0, p2, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    .line 456
    invoke-direct {p0, p4, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    invoke-direct {p0, p3, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    if-nez p1, :cond_121

    .line 457
    new-instance p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {p1, p2, p3}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 458
    iput-boolean v4, p1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->castleQueen:Z

    .line 459
    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 462
    :cond_121
    :goto_121
    return-void
.end method

.method private generateKnight(IIIILjava/util/ArrayList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)V"
        }
    .end annotation

    .line 365
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_44

    .line 366
    new-array v2, v0, [I

    fill-array-data v2, :array_58

    .line 367
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    if-ge v4, v0, :cond_43

    .line 368
    aget v5, v1, v4

    add-int/2addr v5, p2

    .line 369
    aget v6, v2, v4

    add-int/2addr v6, p3

    .line 370
    if-ltz v5, :cond_40

    const/4 v7, 0x7

    if-gt v5, v7, :cond_40

    if-ltz v6, :cond_40

    if-le v6, v7, :cond_20

    goto :goto_40

    .line 371
    :cond_20
    mul-int/lit8 v5, v5, 0x8

    add-int/2addr v5, v6

    .line 372
    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v6, v6, v5

    .line 373
    const/4 v7, 0x1

    if-eqz v6, :cond_32

    if-lez v6, :cond_2e

    const/4 v8, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v8, -0x1

    :goto_2f
    if-ne v8, p4, :cond_32

    goto :goto_40

    .line 374
    :cond_32
    new-instance v8, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v8, p1, v5}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 375
    if-eqz v6, :cond_3a

    goto :goto_3b

    :cond_3a
    const/4 v7, 0x0

    :goto_3b
    iput-boolean v7, v8, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 376
    invoke-virtual {p5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 367
    :cond_40
    :goto_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 378
    :cond_43
    return-void

    :array_44
    .array-data 4
        -0x2
        -0x2
        -0x1
        -0x1
        0x1
        0x1
        0x2
        0x2
    .end array-data

    :array_58
    .array-data 4
        -0x1
        0x1
        -0x2
        0x2
        -0x2
        0x2
        -0x1
        0x1
    .end array-data
.end method

.method private generatePawn(IIIILjava/util/ArrayList;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)V"
        }
    .end annotation

    .line 304
    move-object/from16 v6, p0

    move/from16 v7, p1

    move/from16 v8, p4

    move-object/from16 v9, p5

    const/4 v10, 0x1

    if-ne v8, v10, :cond_e

    const/4 v0, -0x8

    const/4 v11, -0x8

    goto :goto_12

    :cond_e
    const/16 v0, 0x8

    const/16 v11, 0x8

    .line 305
    :goto_12
    if-ne v8, v10, :cond_16

    const/4 v0, 0x6

    goto :goto_17

    :cond_16
    const/4 v0, 0x1

    .line 306
    :goto_17
    const/4 v13, 0x7

    if-ne v8, v10, :cond_1c

    const/4 v14, 0x0

    goto :goto_1d

    :cond_1c
    const/4 v14, 0x7

    .line 307
    :goto_1d
    add-int v15, v7, v11

    .line 308
    if-ltz v15, :cond_f9

    const/16 v5, 0x40

    if-ge v15, v5, :cond_f9

    .line 309
    div-int/lit8 v4, v15, 0x8

    .line 310
    iget-object v1, v6, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v1, v1, v15

    if-nez v1, :cond_61

    .line 311
    if-ne v4, v14, :cond_40

    .line 312
    const/4 v3, 0x0

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v15

    move v12, v4

    move/from16 v4, v16

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/chess/ChessEngine;->addPromotions(IIZZLjava/util/ArrayList;)V

    goto :goto_62

    .line 314
    :cond_40
    move v12, v4

    new-instance v1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v1, v7, v15}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 315
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    mul-int/lit8 v1, v11, 0x2

    add-int/2addr v1, v7

    .line 317
    move/from16 v2, p2

    if-ne v2, v0, :cond_62

    iget-object v0, v6, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v0, v0, v1

    if-nez v0, :cond_62

    .line 318
    new-instance v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v0, v7, v1}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 319
    iput-boolean v10, v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->doublePawn:Z

    .line 320
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 310
    :cond_61
    move v12, v4

    .line 324
    :cond_62
    :goto_62
    const/4 v5, -0x1

    filled-new-array {v5, v10}, [I

    move-result-object v16

    .line 325
    const/4 v4, 0x0

    :goto_68
    const/4 v0, 0x2

    if-ge v4, v0, :cond_f9

    .line 326
    aget v0, v16, v4

    add-int v1, p3, v0

    .line 327
    if-ltz v1, :cond_ed

    if-le v1, v13, :cond_7b

    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    goto/16 :goto_f3

    .line 328
    :cond_7b
    add-int v2, v15, v0

    .line 329
    if-ltz v2, :cond_e6

    const/16 v3, 0x40

    if-lt v2, v3, :cond_8b

    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    goto/16 :goto_f3

    .line 330
    :cond_8b
    iget-object v0, v6, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v1, v0, v2

    .line 331
    if-eqz v1, :cond_c0

    if-lez v1, :cond_95

    const/4 v3, 0x1

    goto :goto_96

    :cond_95
    const/4 v3, -0x1

    :goto_96
    if-eq v3, v8, :cond_c0

    .line 332
    if-ne v12, v14, :cond_af

    .line 333
    const/4 v3, 0x1

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v13, 0x40

    move/from16 v18, v4

    move/from16 v4, v17

    const/16 v17, -0x1

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/chess/ChessEngine;->addPromotions(IIZZLjava/util/ArrayList;)V

    goto :goto_f3

    .line 335
    :cond_af
    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    new-instance v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v0, v7, v2}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 336
    iput-boolean v10, v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 337
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 338
    goto :goto_f3

    .line 331
    :cond_c0
    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    .line 339
    if-nez v1, :cond_f3

    iget v1, v6, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    if-ne v2, v1, :cond_f3

    .line 340
    sub-int v1, v2, v11

    .line 341
    if-ltz v1, :cond_f3

    if-ge v1, v13, :cond_f3

    aget v0, v0, v1

    neg-int v1, v8

    mul-int/lit8 v1, v1, 0x1

    if-ne v0, v1, :cond_f3

    .line 342
    new-instance v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v0, v7, v2}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 343
    iput-boolean v10, v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 344
    iput-boolean v10, v0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->enPassant:Z

    .line 345
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f3

    .line 329
    :cond_e6
    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    goto :goto_f3

    .line 327
    :cond_ed
    move/from16 v18, v4

    const/16 v13, 0x40

    const/16 v17, -0x1

    .line 325
    :cond_f3
    :goto_f3
    add-int/lit8 v4, v18, 0x1

    const/4 v5, -0x1

    const/4 v13, 0x7

    goto/16 :goto_68

    .line 350
    :cond_f9
    return-void
.end method

.method private generatePseudo(ILjava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;)V"
        }
    .end annotation

    .line 279
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x40

    if-ge v0, v1, :cond_68

    .line 280
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v1, v1, v0

    .line 281
    if-nez v1, :cond_d

    goto/16 :goto_65

    .line 282
    :cond_d
    const/4 v2, 0x1

    if-lez v1, :cond_12

    const/4 v3, 0x1

    goto :goto_13

    :cond_12
    const/4 v3, -0x1

    .line 283
    :goto_13
    if-eq v3, p1, :cond_17

    goto/16 :goto_65

    .line 284
    :cond_17
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 285
    div-int/lit8 v3, v0, 0x8

    .line 286
    rem-int/lit8 v4, v0, 0x8

    .line 287
    if-ne v1, v2, :cond_29

    .line 288
    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/chess/ChessEngine;->generatePawn(IIIILjava/util/ArrayList;)V

    goto :goto_65

    .line 289
    :cond_29
    const/4 v2, 0x2

    if-ne v1, v2, :cond_34

    .line 290
    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/chess/ChessEngine;->generateKnight(IIIILjava/util/ArrayList;)V

    goto :goto_65

    .line 291
    :cond_34
    const/4 v2, 0x3

    if-ne v1, v2, :cond_41

    .line 292
    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/chess/ChessEngine;->generateSliding(IIIILjava/util/ArrayList;ZZ)V

    goto :goto_65

    .line 293
    :cond_41
    const/4 v2, 0x4

    if-ne v1, v2, :cond_4e

    .line 294
    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/chess/ChessEngine;->generateSliding(IIIILjava/util/ArrayList;ZZ)V

    goto :goto_65

    .line 295
    :cond_4e
    const/4 v2, 0x5

    if-ne v1, v2, :cond_5b

    .line 296
    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/chess/ChessEngine;->generateSliding(IIIILjava/util/ArrayList;ZZ)V

    goto :goto_65

    .line 297
    :cond_5b
    const/4 v2, 0x6

    if-ne v1, v2, :cond_65

    .line 298
    move-object v1, p0

    move v2, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/chess/ChessEngine;->generateKing(IIIILjava/util/ArrayList;)V

    .line 279
    :cond_65
    :goto_65
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 301
    :cond_68
    return-void
.end method

.method private generateSliding(IIIILjava/util/ArrayList;ZZ)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;ZZ)V"
        }
    .end annotation

    .line 384
    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz p6, :cond_14

    if-eqz p7, :cond_14

    .line 385
    new-array p6, v0, [I

    fill-array-data p6, :array_68

    .line 386
    new-array p7, v0, [I

    fill-array-data p7, :array_7c

    goto :goto_27

    .line 387
    :cond_14
    if-eqz p6, :cond_1f

    .line 388
    filled-new-array {v2, v2, v3, v3}, [I

    move-result-object p6

    .line 389
    filled-new-array {v2, v3, v2, v3}, [I

    move-result-object p7

    goto :goto_27

    .line 391
    :cond_1f
    filled-new-array {v2, v3, v1, v1}, [I

    move-result-object p6

    .line 392
    filled-new-array {v1, v1, v2, v3}, [I

    move-result-object p7

    .line 394
    :goto_27
    nop

    :goto_28
    array-length v4, p6

    if-ge v1, v4, :cond_66

    .line 395
    aget v4, p6, v1

    add-int/2addr v4, p2

    .line 396
    aget v5, p7, v1

    add-int/2addr v5, p3

    .line 397
    :goto_31
    if-ltz v4, :cond_63

    if-ge v4, v0, :cond_63

    if-ltz v5, :cond_63

    if-ge v5, v0, :cond_63

    .line 398
    mul-int/lit8 v6, v4, 0x8

    add-int/2addr v6, v5

    .line 399
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v7, v7, v6

    .line 400
    if-nez v7, :cond_51

    .line 401
    new-instance v7, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v7, p1, v6}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    invoke-virtual {p5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 410
    aget v6, p6, v1

    add-int/2addr v4, v6

    .line 411
    aget v6, p7, v1

    add-int/2addr v5, v6

    .line 412
    goto :goto_31

    .line 403
    :cond_51
    if-lez v7, :cond_55

    const/4 v4, 0x1

    goto :goto_56

    :cond_55
    const/4 v4, -0x1

    :goto_56
    if-eq v4, p4, :cond_63

    .line 404
    new-instance v4, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    invoke-direct {v4, p1, v6}, Lde/telekom/epub/ui/chess/ChessEngine$Move;-><init>(II)V

    .line 405
    iput-boolean v3, v4, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    .line 406
    invoke-virtual {p5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 407
    nop

    .line 394
    :cond_63
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 414
    :cond_66
    return-void

    nop

    :array_68
    .array-data 4
        -0x1
        -0x1
        0x0
        0x0
        0x1
        0x1
        -0x1
        0x1
    .end array-data

    :array_7c
    .array-data 4
        -0x1
        0x1
        -0x1
        0x1
        -0x1
        0x1
        0x0
        0x0
    .end array-data
.end method

.method private isSquareAttacked(II)Z
    .registers 15

    .line 465
    div-int/lit8 v0, p1, 0x8

    .line 466
    const/16 v1, 0x8

    rem-int/2addr p1, v1

    .line 468
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p2, v3, :cond_b

    const/4 v4, 0x1

    goto :goto_c

    :cond_b
    const/4 v4, -0x1

    :goto_c
    add-int/2addr v4, v0

    .line 469
    const/4 v5, 0x7

    if-ltz v4, :cond_30

    if-ge v4, v1, :cond_30

    .line 470
    if-lez p1, :cond_21

    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v7, v4, 0x8

    add-int/2addr v7, p1

    sub-int/2addr v7, v3

    aget v6, v6, v7

    mul-int/lit8 v7, p2, 0x1

    if-ne v6, v7, :cond_21

    return v3

    .line 471
    :cond_21
    if-ge p1, v5, :cond_30

    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v4, v4, 0x8

    add-int/2addr v4, p1

    add-int/2addr v4, v3

    aget v4, v6, v4

    mul-int/lit8 v6, p2, 0x1

    if-ne v4, v6, :cond_30

    return v3

    .line 474
    :cond_30
    new-array v4, v1, [I

    fill-array-data v4, :array_f2

    .line 475
    new-array v6, v1, [I

    fill-array-data v6, :array_106

    .line 476
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_3c
    if-ge v8, v1, :cond_5c

    .line 477
    aget v9, v4, v8

    add-int/2addr v9, v0

    .line 478
    aget v10, v6, v8

    add-int/2addr v10, p1

    .line 479
    if-ltz v9, :cond_59

    if-gt v9, v5, :cond_59

    if-ltz v10, :cond_59

    if-le v10, v5, :cond_4d

    goto :goto_59

    .line 480
    :cond_4d
    iget-object v11, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v9, v9, 0x8

    add-int/2addr v9, v10

    aget v9, v11, v9

    mul-int/lit8 v10, p2, 0x2

    if-ne v9, v10, :cond_59

    return v3

    .line 476
    :cond_59
    :goto_59
    add-int/lit8 v8, v8, 0x1

    goto :goto_3c

    .line 483
    :cond_5c
    const/4 v4, -0x1

    :goto_5d
    if-gt v4, v3, :cond_86

    .line 484
    const/4 v6, -0x1

    :goto_60
    if-gt v6, v3, :cond_83

    .line 485
    if-nez v4, :cond_67

    if-nez v6, :cond_67

    goto :goto_80

    .line 486
    :cond_67
    add-int v8, v0, v4

    .line 487
    add-int v9, p1, v6

    .line 488
    if-ltz v8, :cond_80

    if-gt v8, v5, :cond_80

    if-ltz v9, :cond_80

    if-le v9, v5, :cond_74

    goto :goto_80

    .line 489
    :cond_74
    iget-object v10, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v8, v8, 0x8

    add-int/2addr v8, v9

    aget v8, v10, v8

    mul-int/lit8 v9, p2, 0x6

    if-ne v8, v9, :cond_80

    return v3

    .line 484
    :cond_80
    :goto_80
    add-int/lit8 v6, v6, 0x1

    goto :goto_60

    .line 483
    :cond_83
    add-int/lit8 v4, v4, 0x1

    goto :goto_5d

    .line 493
    :cond_86
    filled-new-array {v2, v3, v7, v7}, [I

    move-result-object v4

    .line 494
    filled-new-array {v7, v7, v2, v3}, [I

    move-result-object v5

    .line 495
    const/4 v6, 0x0

    :goto_8f
    const/4 v8, 0x4

    if-ge v6, v8, :cond_bc

    .line 496
    aget v8, v4, v6

    add-int/2addr v8, v0

    .line 497
    aget v9, v5, v6

    add-int/2addr v9, p1

    .line 498
    :goto_98
    if-ltz v8, :cond_b9

    if-ge v8, v1, :cond_b9

    if-ltz v9, :cond_b9

    if-ge v9, v1, :cond_b9

    .line 499
    iget-object v10, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v11, v8, 0x8

    add-int/2addr v11, v9

    aget v10, v10, v11

    .line 500
    if-eqz v10, :cond_b2

    .line 501
    mul-int/lit8 v8, p2, 0x4

    if-eq v10, v8, :cond_b1

    mul-int/lit8 v8, p2, 0x5

    if-ne v10, v8, :cond_b9

    :cond_b1
    return v3

    .line 504
    :cond_b2
    aget v10, v4, v6

    add-int/2addr v8, v10

    .line 505
    aget v10, v5, v6

    add-int/2addr v9, v10

    .line 506
    goto :goto_98

    .line 495
    :cond_b9
    add-int/lit8 v6, v6, 0x1

    goto :goto_8f

    .line 509
    :cond_bc
    filled-new-array {v2, v2, v3, v3}, [I

    move-result-object v4

    .line 510
    filled-new-array {v2, v3, v2, v3}, [I

    move-result-object v2

    .line 511
    const/4 v5, 0x0

    :goto_c5
    if-ge v5, v8, :cond_f1

    .line 512
    aget v6, v4, v5

    add-int/2addr v6, v0

    .line 513
    aget v9, v2, v5

    add-int/2addr v9, p1

    .line 514
    :goto_cd
    if-ltz v6, :cond_ee

    if-ge v6, v1, :cond_ee

    if-ltz v9, :cond_ee

    if-ge v9, v1, :cond_ee

    .line 515
    iget-object v10, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    mul-int/lit8 v11, v6, 0x8

    add-int/2addr v11, v9

    aget v10, v10, v11

    .line 516
    if-eqz v10, :cond_e7

    .line 517
    mul-int/lit8 v6, p2, 0x3

    if-eq v10, v6, :cond_e6

    mul-int/lit8 v6, p2, 0x5

    if-ne v10, v6, :cond_ee

    :cond_e6
    return v3

    .line 520
    :cond_e7
    aget v10, v4, v5

    add-int/2addr v6, v10

    .line 521
    aget v10, v2, v5

    add-int/2addr v9, v10

    .line 522
    goto :goto_cd

    .line 511
    :cond_ee
    add-int/lit8 v5, v5, 0x1

    goto :goto_c5

    .line 524
    :cond_f1
    return v7

    :array_f2
    .array-data 4
        -0x2
        -0x2
        -0x1
        -0x1
        0x1
        0x1
        0x2
        0x2
    .end array-data

    :array_106
    .array-data 4
        -0x1
        0x1
        -0x2
        0x2
        -0x2
        0x2
        -0x1
        0x1
    .end array-data
.end method

.method public static pieceValue(I)I
    .registers 1

    .line 141
    packed-switch p0, :pswitch_data_14

    .line 153
    const/4 p0, 0x0

    return p0

    .line 151
    :pswitch_5
    const/16 p0, 0x384

    return p0

    .line 149
    :pswitch_8
    const/16 p0, 0x1f4

    return p0

    .line 147
    :pswitch_b
    const/16 p0, 0x14a

    return p0

    .line 145
    :pswitch_e
    const/16 p0, 0x140

    return p0

    .line 143
    :pswitch_11
    const/16 p0, 0x64

    return p0

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public getBoard()[I
    .registers 2

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    return-object v0
.end method

.method public getMoveCount()I
    .registers 2

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getSide()I
    .registers 2

    .line 103
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    return v0
.end method

.method public isCheck()Z
    .registers 2

    .line 158
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->isInCheck(I)Z

    move-result v0

    return v0
.end method

.method public isFiftyMoveDraw()Z
    .registers 3

    .line 111
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public isInCheck(I)Z
    .registers 6

    .line 162
    nop

    .line 163
    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    const/4 v0, 0x6

    goto :goto_7

    :cond_6
    const/4 v0, -0x6

    .line 164
    :goto_7
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 165
    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v3, v3, v2

    if-ne v3, v0, :cond_15

    .line 166
    nop

    .line 167
    goto :goto_19

    .line 164
    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_18
    const/4 v2, -0x1

    .line 170
    :goto_19
    if-gez v2, :cond_1c

    return v1

    .line 171
    :cond_1c
    neg-int p1, p1

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/ui/chess/ChessEngine;->isSquareAttacked(II)Z

    move-result p1

    return p1
.end method

.method public isInsufficientMaterial()Z
    .registers 7

    .line 115
    nop

    .line 116
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/16 v3, 0x40

    const/4 v4, 0x1

    if-ge v1, v3, :cond_27

    .line 117
    iget-object v3, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v3, v3, v1

    .line 118
    if-nez v3, :cond_10

    goto :goto_23

    .line 119
    :cond_10
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 120
    const/4 v5, 0x6

    if-ne v3, v5, :cond_18

    goto :goto_23

    .line 121
    :cond_18
    if-eq v3, v4, :cond_26

    const/4 v4, 0x4

    if-eq v3, v4, :cond_26

    const/4 v4, 0x5

    if-ne v3, v4, :cond_21

    goto :goto_26

    .line 122
    :cond_21
    add-int/lit8 v2, v2, 0x1

    .line 116
    :goto_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 121
    :cond_26
    :goto_26
    return v0

    .line 124
    :cond_27
    if-gt v2, v4, :cond_2a

    const/4 v0, 0x1

    :cond_2a
    return v0
.end method

.method public legalMoves()Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;"
        }
    .end annotation

    .line 175
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 176
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/chess/ChessEngine;->generatePseudo(ILjava/util/ArrayList;)V

    .line 177
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 178
    iget v2, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 179
    const/4 v3, 0x0

    :goto_12
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_32

    .line 180
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 181
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/chess/ChessEngine;->makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 182
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/chess/ChessEngine;->isInCheck(I)Z

    move-result v5

    .line 183
    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->unmakeMove()V

    .line 184
    if-eqz v5, :cond_2f

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    :cond_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 186
    :cond_32
    return-object v1
.end method

.method public makeMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    .registers 4

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;-><init>(Lde/telekom/epub/ui/chess/ChessEngine;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessEngine;->apply(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 192
    return-void
.end method

.method public materialScore()I
    .registers 5

    .line 129
    nop

    .line 130
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0x40

    if-ge v0, v2, :cond_1e

    .line 131
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v2, v2, v0

    .line 132
    if-nez v2, :cond_e

    goto :goto_1b

    .line 133
    :cond_e
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-static {v3}, Lde/telekom/epub/ui/chess/ChessEngine;->pieceValue(I)I

    move-result v3

    .line 134
    if-lez v2, :cond_1a

    add-int/2addr v1, v3

    goto :goto_1b

    .line 135
    :cond_1a
    sub-int/2addr v1, v3

    .line 130
    :goto_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 137
    :cond_1e
    return v1
.end method

.method public reset()V
    .registers 9

    .line 79
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x40

    if-ge v1, v2, :cond_d

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 80
    :cond_d
    const/16 v1, 0x8

    new-array v2, v1, [I

    fill-array-data v2, :array_48

    .line 81
    const/4 v3, 0x0

    :goto_15
    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ge v3, v1, :cond_31

    .line 82
    iget-object v6, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    aget v7, v2, v3

    neg-int v7, v7

    aput v7, v6, v3

    .line 83
    add-int/lit8 v7, v3, 0x8

    aput v4, v6, v7

    .line 84
    add-int/lit8 v4, v3, 0x30

    aput v5, v6, v4

    .line 85
    add-int/lit8 v4, v3, 0x38

    aget v5, v2, v3

    aput v5, v6, v4

    .line 81
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 87
    :cond_31
    iput v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 88
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    .line 89
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    .line 90
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    .line 91
    iput-boolean v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    .line 92
    iput v4, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    .line 93
    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    .line 94
    iput v5, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 96
    return-void

    nop

    :array_48
    .array-data 4
        0x4
        0x2
        0x3
        0x5
        0x6
        0x3
        0x2
        0x4
    .end array-data
.end method

.method public undo()Z
    .registers 2

    .line 209
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return v0

    .line 210
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessEngine;->unmakeMove()V

    .line 211
    const/4 v0, 0x1

    return v0
.end method

.method public unmakeMove()V
    .registers 6

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 196
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;

    .line 197
    iget-object v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->board:[I

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessEngine;->board:[I

    const/16 v3, 0x40

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 198
    iget v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->side:I

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->side:I

    .line 199
    iget-boolean v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->wk:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wk:Z

    .line 200
    iget-boolean v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->wq:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->wq:Z

    .line 201
    iget-boolean v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->bk:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bk:Z

    .line 202
    iget-boolean v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->bq:Z

    iput-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->bq:Z

    .line 203
    iget v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->ep:I

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->ep:I

    .line 204
    iget v1, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->halfMove:I

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessEngine;->halfMove:I

    .line 205
    iget v0, v0, Lde/telekom/epub/ui/chess/ChessEngine$Snapshot;->fullMove:I

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessEngine;->fullMove:I

    .line 206
    return-void
.end method
