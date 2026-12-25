.class Lde/telekom/epub/ui/manga/RakuActivity$15$3;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

.field final synthetic val$fok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$15;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 486
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->val$fok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 489
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1302(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z

    .line 490
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->val$gen:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v2

    if-eq v0, v2, :cond_2b

    goto :goto_5e

    .line 491
    :cond_2b
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->val$fok:Z

    if-eqz v0, :cond_46

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1402(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z

    .line 493
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->loadCurrent()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1500(Lde/telekom/epub/ui/manga/RakuActivity;)V

    goto :goto_5d

    .line 496
    :cond_46
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1402(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z

    .line 497
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$3;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const-string v1, "Could not start the online engine.\n\nMake sure the helper is installed, then reopen Discover to try again."

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 501
    :goto_5d
    return-void

    .line 490
    :cond_5e
    :goto_5e
    return-void
.end method
