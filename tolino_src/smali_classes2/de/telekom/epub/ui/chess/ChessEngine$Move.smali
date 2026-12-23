.class public final Lde/telekom/epub/ui/chess/ChessEngine$Move;
.super Ljava/lang/Object;
.source "ChessEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/chess/ChessEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Move"
.end annotation


# instance fields
.field public capture:Z

.field public castleKing:Z

.field public castleQueen:Z

.field public doublePawn:Z

.field public enPassant:Z

.field public from:I

.field public promo:I

.field public to:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->from:I

    .line 32
    iput p2, p0, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    .line 33
    return-void
.end method
