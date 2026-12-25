.class Lde/telekom/epub/ui/manga/MangaDetailActivity$22;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadChapter(Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$chTitle:Ljava/lang/String;

.field final synthetic val$cover:Ljava/lang/String;

.field final synthetic val$manga:Ljava/lang/String;

.field final synthetic val$source:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 881
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$source:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$manga:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$app:Landroid/content/Context;

    iput-object p6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    iput-object p7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chTitle:Ljava/lang/String;

    iput-object p8, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$cover:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 884
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureBridgeAlive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 885
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    const-string v3, "Cannot reach the online engine. Check Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 887
    return-void

    .line 889
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$source:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$manga:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/RakuClient;->createDownloadJob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 890
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v2

    if-nez v2, :cond_42

    .line 891
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not start download: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v2, v3, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    return-void

    .line 894
    :cond_42
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3600(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 895
    if-eqz v0, :cond_22a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_54

    goto/16 :goto_22a

    .line 899
    :cond_54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x3a980

    add-long/2addr v2, v4

    .line 900
    nop

    .line 901
    nop

    .line 902
    nop

    .line 903
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->downloadDir()Ljava/lang/String;

    move-result-object v4

    .line 904
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v5, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 905
    :goto_6a
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v7}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v7

    const-string v8, "Download failed"

    if-nez v7, :cond_180

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v7}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_180

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    iget-object v9, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v9}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_180

    .line 906
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v7, v9, v2

    if-gez v7, :cond_180

    .line 907
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->job(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v7

    .line 908
    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v9

    if-nez v9, :cond_be

    .line 909
    iget-object v9, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$source:Ljava/lang/String;

    iget-object v10, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$manga:Ljava/lang/String;

    iget-object v11, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    invoke-static {v4, v9, v10, v11}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 910
    if-eqz v9, :cond_ac

    .line 911
    nop

    .line 912
    move-object v2, v1

    goto/16 :goto_182

    .line 914
    :cond_ac
    add-int/lit8 v6, v6, 0x1

    .line 915
    const/4 v9, 0x3

    if-lt v6, v9, :cond_b8

    .line 916
    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    .line 917
    move-object v9, v1

    goto/16 :goto_182

    .line 919
    :cond_b8
    const-wide/16 v7, 0x190

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sleepQuiet(J)V
    invoke-static {v7, v8}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3900(J)V

    .line 920
    goto :goto_6a

    .line 922
    :cond_be
    nop

    .line 923
    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v6

    .line 924
    if-nez v6, :cond_cb

    .line 925
    nop

    .line 926
    const-string v2, "Invalid download reply"

    move-object v9, v1

    goto/16 :goto_182

    .line 928
    :cond_cb
    const-string v7, "type"

    const-string v9, ""

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 929
    const-string v11, "COMPLETED"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "data"

    if-eqz v11, :cond_11b

    .line 930
    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 931
    if-eqz v2, :cond_f4

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_f4

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_f4

    .line 932
    invoke-virtual {v2, v5, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f5

    .line 934
    :cond_f4
    move-object v2, v1

    :goto_f5
    if-eqz v2, :cond_100

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_fe

    goto :goto_100

    :cond_fe
    move-object v9, v2

    goto :goto_10b

    .line 935
    :cond_100
    :goto_100
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$source:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$manga:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    invoke-static {v4, v2, v3, v5}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    .line 937
    :goto_10b
    if-eqz v9, :cond_117

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_114

    goto :goto_117

    :cond_114
    move-object v2, v1

    goto/16 :goto_182

    :cond_117
    :goto_117
    const-string v2, "No file path returned"

    goto/16 :goto_182

    .line 940
    :cond_11b
    const-string v11, "ERROR"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13a

    .line 941
    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 942
    if-eqz v2, :cond_12f

    const-string v3, "message"

    invoke-static {v2, v3, v9}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 943
    :cond_12f
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_137

    move-object v2, v9

    goto :goto_138

    :cond_137
    move-object v2, v8

    .line 944
    :goto_138
    move-object v9, v1

    goto :goto_182

    .line 946
    :cond_13a
    const-string v8, "PENDING"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_178

    .line 947
    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 948
    if-eqz v6, :cond_178

    const-string v8, "DOWNLOADING"

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_178

    .line 949
    const-string v7, "processed"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 950
    const-string v8, "total"

    invoke-virtual {v6, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 951
    if-lez v6, :cond_170

    .line 952
    const/16 v8, 0x64

    mul-int/lit8 v7, v7, 0x64

    div-int/2addr v7, v6

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_171

    :cond_170
    const/4 v6, 0x0

    .line 953
    :goto_171
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->postChapterProgress(Ljava/lang/String;IZ)V
    invoke-static {v7, v8, v6, v5}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;IZ)V

    .line 956
    :cond_178
    const-wide/16 v6, 0x258

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sleepQuiet(J)V
    invoke-static {v6, v7}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3900(J)V

    .line 957
    const/4 v6, 0x0

    goto/16 :goto_6a

    .line 958
    :cond_180
    move-object v2, v1

    move-object v9, v2

    :goto_182
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v3, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 959
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v3

    if-nez v3, :cond_226

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_226

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a7

    goto/16 :goto_226

    .line 963
    :cond_1a7
    if-eqz v9, :cond_21a

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_21a

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1bb

    goto :goto_21a

    .line 967
    :cond_1bb
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chTitle:Ljava/lang/String;

    .line 968
    invoke-static {v2, v3, v9}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 967
    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 969
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chTitle:Ljava/lang/String;

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 970
    if-eqz v0, :cond_205

    .line 971
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$app:Landroid/content/Context;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$source:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$manga:Ljava/lang/String;

    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$cover:Ljava/lang/String;

    invoke-static {v2, v3, v4, v5, v6}, Lde/telekom/epub/ui/manga/MangaStore;->saveLibraryEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 972
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chTitle:Ljava/lang/String;

    invoke-static {v2}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 973
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 974
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_205

    .line 975
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$app:Landroid/content/Context;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$title:Ljava/lang/String;

    invoke-static {v3, v2, v4}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 978
    :cond_205
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    if-eqz v0, :cond_210

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    goto :goto_211

    :cond_210
    move-object v4, v1

    .line 979
    :goto_211
    if-eqz v0, :cond_214

    goto :goto_216

    :cond_214
    const-string v1, "Could not save the chapter."

    .line 978
    :goto_216
    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v2, v3, v4, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 980
    return-void

    .line 964
    :cond_21a
    :goto_21a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    if-nez v2, :cond_221

    goto :goto_222

    :cond_221
    move-object v8, v2

    :goto_222
    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v3, v1, v8}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 965
    return-void

    .line 960
    :cond_226
    :goto_226
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 961
    return-void

    .line 896
    :cond_22a
    :goto_22a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;->val$chId:Ljava/lang/String;

    const-string v3, "Could not start download."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    return-void
.end method
