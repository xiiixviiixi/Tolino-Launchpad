.class Lde/telekom/epub/ui/manga/RakuDetailActivity$19;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->openChapter(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$ch:Lorg/json/JSONObject;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$fChTitle:Ljava/lang/String;

.field final synthetic val$fMangaTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 929
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fMangaTitle:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fChTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 932
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->createDownloadJob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 933
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3a

    .line 934
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0

    .line 935
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Could not start download: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v3, v4, v2, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 936
    return-void

    .line 938
    :cond_3a
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4200(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 939
    if-eqz v0, :cond_250

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_4c

    goto/16 :goto_250

    .line 943
    :cond_4c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v5, 0x3a980

    add-long/2addr v3, v5

    .line 944
    nop

    .line 945
    nop

    .line 946
    nop

    .line 947
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 948
    :goto_5e
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v6

    const/4 v7, 0x1

    const-string v8, "Download failed"

    if-nez v6, :cond_194

    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_194

    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    iget-object v9, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_194

    .line 949
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v6, v9, v3

    if-gez v6, :cond_194

    .line 950
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->job(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v6

    .line 951
    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v9

    if-nez v9, :cond_c2

    .line 952
    iget-object v9, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;
    invoke-static {v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v10}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v11}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v11

    iget-object v12, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    invoke-static {v9, v10, v11, v12}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 953
    if-eqz v9, :cond_af

    .line 954
    nop

    .line 955
    move-object v1, v2

    goto/16 :goto_196

    .line 957
    :cond_af
    add-int/2addr v5, v7

    .line 958
    const/4 v9, 0x3

    if-lt v5, v9, :cond_ba

    .line 959
    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v1

    .line 960
    move-object v9, v2

    goto/16 :goto_196

    .line 963
    :cond_ba
    const-wide/16 v6, 0x190

    :try_start_bc
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_bf
    .catchall {:try_start_bc .. :try_end_bf} :catchall_c0

    .line 965
    goto :goto_5e

    .line 964
    :catchall_c0
    move-exception v6

    .line 966
    goto :goto_5e

    .line 968
    :cond_c2
    nop

    .line 969
    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v5

    .line 970
    if-nez v5, :cond_cf

    .line 971
    nop

    .line 972
    const-string v1, "Invalid download reply"

    move-object v9, v2

    goto/16 :goto_196

    .line 974
    :cond_cf
    const-string v6, "type"

    const-string v9, ""

    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 975
    const-string v11, "COMPLETED"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "data"

    if-eqz v11, :cond_12d

    .line 976
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 977
    if-eqz v3, :cond_f8

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_f8

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_f8

    .line 978
    invoke-virtual {v3, v1, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_f9

    .line 980
    :cond_f8
    move-object v1, v2

    :goto_f9
    if-eqz v1, :cond_104

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_102

    goto :goto_104

    :cond_102
    move-object v9, v1

    goto :goto_11d

    .line 981
    :cond_104
    :goto_104
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    invoke-static {v1, v3, v4, v5}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v9, v1

    .line 983
    :goto_11d
    if-eqz v9, :cond_129

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_126

    goto :goto_129

    :cond_126
    move-object v1, v2

    goto/16 :goto_196

    :cond_129
    :goto_129
    const-string v1, "No file path returned"

    goto/16 :goto_196

    .line 986
    :cond_12d
    const-string v11, "ERROR"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14c

    .line 987
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 988
    if-eqz v1, :cond_141

    const-string v3, "message"

    invoke-static {v1, v3, v9}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 989
    :cond_141
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_149

    move-object v1, v9

    goto :goto_14a

    :cond_149
    move-object v1, v8

    .line 990
    :goto_14a
    move-object v9, v2

    goto :goto_196

    .line 992
    :cond_14c
    const-string v7, "PENDING"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_18a

    .line 993
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 994
    if-eqz v5, :cond_18a

    const-string v7, "DOWNLOADING"

    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18a

    .line 995
    const-string v6, "processed"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 996
    const-string v7, "total"

    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 997
    if-lez v5, :cond_182

    .line 998
    const/16 v7, 0x64

    mul-int/lit8 v6, v6, 0x64

    div-int/2addr v6, v5

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_183

    :cond_182
    const/4 v5, 0x0

    .line 999
    :goto_183
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->postProgress(Ljava/lang/String;IZ)V
    invoke-static {v6, v7, v5, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V

    .line 1003
    :cond_18a
    const-wide/16 v5, 0x258

    :try_start_18c
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_18f
    .catchall {:try_start_18c .. :try_end_18f} :catchall_190

    .line 1005
    goto :goto_191

    .line 1004
    :catchall_190
    move-exception v5

    .line 1006
    :goto_191
    const/4 v5, 0x0

    goto/16 :goto_5e

    .line 1007
    :cond_194
    move-object v1, v2

    move-object v9, v1

    :goto_196
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1008
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v3

    if-nez v3, :cond_24c

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_24c

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1bb

    goto/16 :goto_24c

    .line 1012
    :cond_1bb
    if-eqz v9, :cond_23e

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_23e

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1cf

    goto :goto_23e

    .line 1017
    :cond_1cf
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fMangaTitle:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fChTitle:Ljava/lang/String;

    .line 1018
    invoke-static {v1, v3, v9}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1017
    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 1019
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fMangaTitle:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fChTitle:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1020
    if-eqz v0, :cond_204

    .line 1021
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 1022
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$fMangaTitle:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveLibraryAndCover(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3400(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1024
    :cond_204
    if-eqz v0, :cond_211

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_211

    .line 1025
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    goto :goto_212

    :cond_211
    nop

    .line 1026
    :goto_212
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/manga/RakuClient;->updateLastRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1027
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    invoke-static {v0, v1, v3, v7}, Lde/telekom/epub/ui/manga/RakuClient;->markChapterRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1028
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v3, v9, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    return-void

    .line 1013
    :cond_23e
    :goto_23e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    .line 1014
    if-nez v1, :cond_247

    goto :goto_248

    :cond_247
    move-object v8, v1

    .line 1013
    :goto_248
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v3, v4, v2, v8}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1015
    return-void

    .line 1009
    :cond_24c
    :goto_24c
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1010
    return-void

    .line 940
    :cond_250
    :goto_250
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$ch:Lorg/json/JSONObject;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;->val$chId:Ljava/lang/String;

    const-string v4, "Could not start download."

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v3, v2, v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 941
    return-void
.end method
