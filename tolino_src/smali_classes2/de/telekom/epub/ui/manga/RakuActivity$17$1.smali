.class Lde/telekom/epub/ui/manga/RakuActivity$17$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

.field final synthetic val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$17;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 632
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 635
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_181

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_181

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v1

    if-eq v0, v1, :cond_24

    goto/16 :goto_181

    .line 636
    :cond_24
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$query:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->lastQuery:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1900(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    return-void

    .line 637
    :cond_37
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v0

    if-nez v0, :cond_80

    .line 638
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-boolean v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$isSearch:Z

    if-eqz v1, :cond_63

    .line 639
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Search failed.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7c

    .line 640
    :cond_63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not load recommendations.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 638
    :goto_7c
    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 641
    return-void

    .line 643
    :cond_80
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->val$r:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v0

    .line 644
    if-eqz v0, :cond_15b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_91

    goto/16 :goto_15b

    .line 649
    :cond_91
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    .line 650
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v0

    .line 651
    if-nez v0, :cond_9e

    const/4 v0, 0x0

    goto :goto_a2

    :cond_9e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 652
    :goto_a2
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2000(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 653
    if-eqz v3, :cond_ca

    .line 654
    nop

    :goto_b0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_ca

    .line 655
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 656
    if-eqz v2, :cond_c7

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2000(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 654
    :cond_c7
    add-int/lit8 v1, v1, 0x1

    goto :goto_b0

    .line 659
    :cond_ca
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2000(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_153

    .line 660
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-boolean v2, v2, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$isSearch:Z

    const-string v3, " source(s) did not answer."

    const-string v4, "\n\n"

    const-string v5, ""

    if-eqz v2, :cond_123

    .line 662
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No results for \""

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v6, v6, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$query:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "\"."

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-lez v0, :cond_119

    .line 663
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_11a

    :cond_119
    nop

    :goto_11a
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_14f

    .line 665
    :cond_123
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No recommendations found."

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-lez v0, :cond_146

    .line 666
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_147

    :cond_146
    nop

    :goto_147
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 660
    :goto_14f
    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 667
    return-void

    .line 669
    :cond_153
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->renderList()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 670
    return-void

    .line 645
    :cond_15b
    :goto_15b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$17;

    iget-boolean v2, v2, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$isSearch:Z

    if-eqz v2, :cond_16d

    const-string v2, "Search"

    goto :goto_16f

    :cond_16d
    const-string v2, "Recommendations"

    :goto_16f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failed.\n\nUnexpected reply from the engine."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 647
    return-void

    .line 635
    :cond_181
    :goto_181
    return-void
.end method
