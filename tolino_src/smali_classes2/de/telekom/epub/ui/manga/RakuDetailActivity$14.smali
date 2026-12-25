.class Lde/telekom/epub/ui/manga/RakuDetailActivity$14;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadAll(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$forceRefresh:Z

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Landroid/content/Context;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$app:Landroid/content/Context;

    iput p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$gen:I

    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$forceRefresh:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 504
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v0

    .line 505
    if-nez v0, :cond_43

    .line 506
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$14;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 512
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    add-long/2addr v1, v3

    .line 513
    :goto_1b
    if-nez v0, :cond_43

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v3

    if-nez v3, :cond_43

    iget v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$gen:I

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v4

    if-ne v3, v4, :cond_43

    .line 514
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v3, v1

    if-gez v5, :cond_43

    .line 516
    const-wide/16 v3, 0x1c2

    :try_start_39
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    .line 518
    goto :goto_3e

    .line 517
    :catchall_3d
    move-exception v0

    .line 519
    :goto_3e
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v0

    goto :goto_1b

    .line 522
    :cond_43
    if-nez v0, :cond_54

    .line 523
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$14;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 531
    return-void

    .line 533
    :cond_54
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$forceRefresh:Z

    if-eqz v0, :cond_67

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->refreshDetails(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 536
    :cond_67
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->details(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 537
    nop

    .line 538
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_92

    .line 539
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v0

    .line 540
    if-eqz v0, :cond_92

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_92

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    move-object v5, v0

    goto :goto_93

    .line 542
    :cond_92
    move-object v5, v2

    :goto_93
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 543
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_ae

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_af

    :cond_ae
    move-object v1, v2

    .line 544
    :goto_af
    if-eqz v1, :cond_bf

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_bf

    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$forceRefresh:Z

    if-eqz v3, :cond_bc

    goto :goto_bf

    :cond_bc
    move-object v8, v0

    move-object v7, v1

    goto :goto_ee

    .line 545
    :cond_bf
    :goto_bf
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/RakuClient;->refreshChapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 546
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/RakuClient;->chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 547
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v3

    if-eqz v3, :cond_e8

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v2

    .line 548
    :cond_e8
    move-object v8, v0

    if-eqz v2, :cond_ed

    move-object v7, v2

    goto :goto_ee

    :cond_ed
    move-object v7, v1

    .line 550
    :goto_ee
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->downloadDir()Ljava/lang/String;

    move-result-object v6

    .line 551
    nop

    .line 552
    nop

    .line 553
    nop

    .line 554
    iget-boolean v9, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$forceRefresh:Z

    .line 555
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$3;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$14;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;Lde/telekom/epub/ui/manga/RakuClient$Resp;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 589
    return-void
.end method
