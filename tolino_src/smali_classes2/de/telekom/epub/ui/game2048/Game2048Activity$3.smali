.class Lde/telekom/epub/ui/game2048/Game2048Activity$3;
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

    .line 88
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$3;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 91
    const-string v0, "TOLINO_2048"

    const-string v1, "keep playing"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$3;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    # getter for: Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->access$200(Lde/telekom/epub/ui/game2048/Game2048Activity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$3;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    # getter for: Lde/telekom/epub/ui/game2048/Game2048Activity;->winOverlay:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->access$200(Lde/telekom/epub/ui/game2048/Game2048Activity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 93
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048Activity$3;->this$0:Lde/telekom/epub/ui/game2048/Game2048Activity;

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Activity;->checkGameOver()V
    invoke-static {v0}, Lde/telekom/epub/ui/game2048/Game2048Activity;->access$300(Lde/telekom/epub/ui/game2048/Game2048Activity;)V

    .line 94
    return-void
.end method
