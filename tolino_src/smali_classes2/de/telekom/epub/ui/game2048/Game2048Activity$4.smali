.class Lde/telekom/epub/ui/game2048/Game2048Activity$4;
.super Ljava/lang/Object;
.source "Game2048Activity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/game2048/Game2048Activity;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$4;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 100
    const-string v0, "TOLINO_2048"

    const-string v1, "win new game"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$4;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Activity;->startNewGame()V
    invoke-static {v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->access$100(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    .line 102
    return-void
.end method
