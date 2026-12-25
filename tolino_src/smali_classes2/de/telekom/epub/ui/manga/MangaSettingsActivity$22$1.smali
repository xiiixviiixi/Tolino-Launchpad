.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

.field final synthetic val$ar:Lde/telekom/epub/ui/manga/RakuClient$Resp;

.field final synthetic val$ir:Lde/telekom/epub/ui/manga/RakuClient$Resp;

.field final synthetic val$langs:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;Lorg/json/JSONArray;Lde/telekom/epub/ui/manga/RakuClient$Resp;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 952
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$langs:Lorg/json/JSONArray;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ir:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ar:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 955
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3202(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 956
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_132

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->val$gen:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v2

    if-eq v0, v2, :cond_22

    goto/16 :goto_132

    .line 957
    :cond_22
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$langs:Lorg/json/JSONArray;

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->languages:Lorg/json/JSONArray;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3402(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 958
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ir:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ir:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_3c

    :cond_3b
    move-object v0, v2

    .line 959
    :goto_3c
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ar:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ar:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_4c

    :cond_4b
    move-object v3, v2

    .line 960
    :goto_4c
    if-nez v0, :cond_71

    if-nez v3, :cond_71

    .line 961
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not load sources.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$ir:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    .line 962
    return-void

    .line 964
    :cond_71
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 965
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 966
    const-string v5, ""

    const-string v6, "id"

    if-eqz v0, :cond_b7

    .line 967
    const/4 v7, 0x0

    :goto_88
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_b7

    .line 968
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 969
    if-nez v8, :cond_95

    goto :goto_b4

    .line 970
    :cond_95
    invoke-static {v8, v6, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 971
    invoke-static {v9}, Lde/telekom/epub/ui/manga/RakuBridge;->isBlockedSource(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a0

    goto :goto_b4

    .line 972
    :cond_a0
    iget-object v10, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v10, v10, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v10}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v10

    new-instance v11, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    const/4 v12, 0x1

    invoke-direct {v11, v8, v12, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;)V

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 973
    invoke-virtual {v4, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 967
    :goto_b4
    add-int/lit8 v7, v7, 0x1

    goto :goto_88

    .line 976
    :cond_b7
    if-eqz v3, :cond_f9

    .line 977
    const/4 v0, 0x0

    :goto_ba
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v0, v7, :cond_10b

    .line 978
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 979
    if-nez v7, :cond_c7

    goto :goto_f6

    .line 980
    :cond_c7
    invoke-static {v7, v6, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 981
    invoke-virtual {v4, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d2

    goto :goto_f6

    .line 982
    :cond_d2
    invoke-static {v8}, Lde/telekom/epub/ui/manga/RakuBridge;->isBlockedSource(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d9

    goto :goto_f6

    .line 983
    :cond_d9
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v8, v8, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iget-object v9, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->val$langs:Lorg/json/JSONArray;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceMatches(Lorg/json/JSONObject;Lorg/json/JSONArray;)Z
    invoke-static {v8, v7, v9}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z

    move-result v8

    if-nez v8, :cond_e6

    goto :goto_f6

    .line 984
    :cond_e6
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v8, v8, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v8}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v8

    new-instance v9, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    invoke-direct {v9, v7, v1, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 977
    :goto_f6
    add-int/lit8 v0, v0, 0x1

    goto :goto_ba

    .line 987
    :cond_f9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v3, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    const-string v4, "Source list not loaded. Tap to retry."

    invoke-direct {v3, v2, v1, v4}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 990
    :cond_10b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_123

    .line 991
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v1, "No sources found."

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    .line 992
    return-void

    .line 994
    :cond_123
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderSources()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 995
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 996
    return-void

    .line 956
    :cond_132
    :goto_132
    return-void
.end method
