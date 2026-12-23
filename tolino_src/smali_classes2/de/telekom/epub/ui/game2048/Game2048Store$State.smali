.class final Lde/telekom/epub/ui/game2048/Game2048Store$State;
.super Ljava/lang/Object;
.source "Game2048Store.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/game2048/Game2048Store;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field beatBest:Z

.field best:I

.field board:[I

.field hasPrev:Z

.field hasWon:Z

.field moves:I

.field prevBoard:[I

.field prevScore:I

.field score:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevBoard:[I

    return-void
.end method
