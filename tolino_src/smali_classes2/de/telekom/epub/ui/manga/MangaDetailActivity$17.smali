.class Lde/telekom/epub/ui/manga/MangaDetailActivity$17;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureOnlineChapters()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$gen:I

.field final synthetic val$manga:Ljava/lang/String;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 573
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$source:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$manga:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 576
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 577
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$gen:I

    const-string v2, "The online helper is not installed. Open Discover to install it."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->postOnlineError(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V

    .line 578
    return-void

    .line 580
    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureBridgeAlive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 581
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$gen:I

    const-string v2, "Cannot reach the online engine. Check Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->postOnlineError(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V

    .line 582
    return-void

    .line 584
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$source:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$manga:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 585
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3c

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_3d

    :cond_3c
    move-object v1, v2

    .line 586
    :goto_3d
    if-eqz v1, :cond_45

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_61

    .line 587
    :cond_45
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$source:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$manga:Ljava/lang/String;

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/RakuClient;->refreshChapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 588
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$source:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$manga:Ljava/lang/String;

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/RakuClient;->chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 589
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v2

    .line 590
    :cond_5e
    if-eqz v2, :cond_61

    move-object v1, v2

    .line 592
    :cond_61
    if-nez v1, :cond_82

    .line 593
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$gen:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not load chapters.\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->postOnlineError(ILjava/lang/String;)V
    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V

    .line 594
    return-void

    .line 596
    :cond_82
    nop

    .line 597
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$17;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 611
    return-void
.end method
