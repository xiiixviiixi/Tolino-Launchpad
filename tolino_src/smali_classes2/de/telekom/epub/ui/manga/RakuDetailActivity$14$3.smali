.class Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

.field final synthetic val$dir:Ljava/lang/String;

.field final synthetic val$fForce:Z

.field final synthetic val$fchs:Lorg/json/JSONArray;

.field final synthetic val$fcr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

.field final synthetic val$fdet:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$14;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;Lde/telekom/epub/ui/manga/RakuClient$Resp;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 555
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fdet:Lorg/json/JSONObject;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$dir:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fchs:Lorg/json/JSONArray;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fcr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    iput-boolean p6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fForce:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 558
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2002(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 559
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_12e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_12e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_2c

    goto/16 :goto_12e

    .line 560
    :cond_2c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fdet:Lorg/json/JSONObject;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2202(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 561
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$dir:Ljava/lang/String;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 562
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_58

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_89

    .line 563
    :cond_58
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fdet:Lorg/json/JSONObject;

    const-string v2, "manga_cover"

    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 564
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fdet:Lorg/json/JSONObject;

    const-string v2, "cover_url"

    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 565
    :cond_6e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_7c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fdet:Lorg/json/JSONObject;

    const-string v2, "cover"

    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 566
    :cond_7c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_89

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;
    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 568
    :cond_89
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->ensureAniListMeta()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 569
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 570
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fchs:Lorg/json/JSONArray;

    if-nez v0, :cond_d1

    .line 571
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2700(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 572
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_d0

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not load chapters.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fcr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 575
    :cond_d0
    return-void

    .line 577
    :cond_d1
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fchs:Lorg/json/JSONArray;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2802(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 578
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 579
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2700(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 581
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->val$fForce:Z

    if-eqz v0, :cond_fd

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const-string v1, "Chapters updated."

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    goto :goto_126

    .line 582
    :cond_fd
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_126

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_126

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    .line 583
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->isDownloadStatus()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_126

    .line 584
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 586
    :cond_126
    :goto_126
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncDownloadedToManga()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 587
    return-void

    .line 559
    :cond_12e
    :goto_12e
    return-void
.end method
