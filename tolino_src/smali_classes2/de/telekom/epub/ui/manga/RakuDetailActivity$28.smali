.class Lde/telekom/epub/ui/manga/RakuDetailActivity$28;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->onDownloadAllClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$dir:Ljava/lang/String;

.field final synthetic val$fMangaTitle:Ljava/lang/String;

.field final synthetic val$gen:I

.field final synthetic val$list:Lorg/json/JSONArray;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;IILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1325
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$total:I

    iput p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$gen:I

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$list:Lorg/json/JSONArray;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$dir:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$fMangaTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 20

    .line 1328
    move-object/from16 v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    iget v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$total:I

    if-ge v3, v0, :cond_2e1

    .line 1329
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_2e1

    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_2e1

    iget v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$gen:I

    iget-object v4, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v4

    if-eq v0, v4, :cond_24

    goto/16 :goto_2e1

    .line 1330
    :cond_24
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$list:Lorg/json/JSONArray;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1331
    if-nez v4, :cond_2f

    const/4 v9, 0x0

    goto/16 :goto_2dc

    .line 1332
    :cond_2f
    const-string v0, "id"

    const-string v5, ""

    invoke-static {v4, v0, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1333
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_40

    const/4 v9, 0x0

    goto/16 :goto_2dc

    .line 1334
    :cond_40
    iget v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$total:I

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;
    invoke-static {v4, v3, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3300(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v7

    .line 1335
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$dir:Ljava/lang/String;

    iget-object v8, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v8}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v8, v9, v6}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "downloaded"

    const/4 v9, 0x1

    if-nez v0, :cond_2d4

    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$fMangaTitle:Ljava/lang/String;

    .line 1336
    invoke-static {v0, v7}, Lde/telekom/epub/ui/manga/MangaStore;->findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_68

    const/4 v9, 0x0

    goto/16 :goto_2d5

    .line 1343
    :cond_68
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->postProgress(Ljava/lang/String;IZ)V
    invoke-static {v0, v6, v2, v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V

    .line 1344
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v10, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v10}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v6}, Lde/telekom/epub/ui/manga/RakuClient;->createDownloadJob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 1345
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v10

    const-string v11, ": "

    const-string v12, "TOLINO_RAKU"

    if-nez v10, :cond_ba

    .line 1346
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "could not start download for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1347
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;

    invoke-direct {v4, v1, v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1353
    const/4 v9, 0x0

    goto/16 :goto_2dc

    .line 1355
    :cond_ba
    iget-object v10, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v10, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4200(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1356
    if-eqz v10, :cond_2c4

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_cd

    const/4 v9, 0x0

    goto/16 :goto_2c5

    .line 1365
    :cond_cd
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v0, v10}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1366
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide/32 v15, 0x3a980

    add-long/2addr v13, v15

    .line 1367
    nop

    .line 1368
    const/4 v0, 0x0

    .line 1369
    :goto_dc
    iget-object v15, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v15}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v15

    if-nez v15, :cond_218

    iget-object v15, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z
    invoke-static {v15}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v15

    if-eqz v15, :cond_218

    iget v15, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$gen:I

    iget-object v2, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v2

    if-ne v15, v2, :cond_218

    .line 1370
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    cmp-long v2, v17, v13

    if-gez v2, :cond_216

    .line 1371
    invoke-static {v10}, Lde/telekom/epub/ui/manga/RakuClient;->job(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v2

    .line 1372
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v15

    const-wide/16 v17, 0x190

    if-nez v15, :cond_133

    .line 1373
    iget-object v2, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$dir:Ljava/lang/String;

    iget-object v15, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v15}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v15

    iget-object v9, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v15, v9, v6}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1374
    if-eqz v2, :cond_122

    .line 1375
    nop

    .line 1376
    const/4 v9, 0x0

    goto/16 :goto_21a

    .line 1378
    :cond_122
    const/4 v2, 0x1

    add-int/lit8 v9, v0, 0x1

    .line 1379
    const/4 v0, 0x3

    if-lt v9, v0, :cond_12b

    const/4 v9, 0x0

    goto/16 :goto_219

    .line 1381
    :cond_12b
    :try_start_12b
    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V
    :try_end_12e
    .catchall {:try_start_12b .. :try_end_12e} :catchall_12f

    .line 1383
    goto :goto_131

    .line 1382
    :catchall_12f
    move-exception v0

    .line 1384
    nop

    .line 1369
    :goto_131
    move v0, v9

    goto :goto_143

    .line 1386
    :cond_133
    nop

    .line 1387
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v0

    .line 1388
    if-nez v0, :cond_146

    .line 1389
    nop

    .line 1390
    nop

    .line 1392
    :try_start_13c
    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V
    :try_end_13f
    .catchall {:try_start_13c .. :try_end_13f} :catchall_140

    .line 1394
    goto :goto_142

    .line 1393
    :catchall_140
    move-exception v0

    .line 1395
    nop

    .line 1369
    :goto_142
    const/4 v0, 0x1

    :goto_143
    const/4 v2, 0x0

    const/4 v9, 0x1

    goto :goto_dc

    .line 1397
    :cond_146
    const-string v2, "type"

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1398
    const-string v15, "COMPLETED"

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    move-wide/from16 v17, v13

    const-string v13, "data"

    if-eqz v15, :cond_193

    .line 1399
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1400
    if-eqz v0, :cond_171

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_171

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v9

    if-nez v9, :cond_171

    .line 1401
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_172

    .line 1403
    :cond_171
    const/4 v2, 0x0

    :goto_172
    if-eqz v2, :cond_17e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_17b

    goto :goto_17e

    :cond_17b
    const/4 v9, 0x0

    goto/16 :goto_21a

    .line 1404
    :cond_17e
    :goto_17e
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$dir:Ljava/lang/String;

    iget-object v2, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v5}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v2, v5, v6}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    goto/16 :goto_21a

    .line 1408
    :cond_193
    const-string v14, "ERROR"

    invoke-virtual {v14, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1c7

    .line 1409
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1410
    if-eqz v0, :cond_1a7

    const-string v2, "message"

    invoke-static {v0, v2, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1411
    :cond_1a7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chapter download failed "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1412
    const/4 v9, 0x0

    goto :goto_219

    .line 1414
    :cond_1c7
    const-string v14, "PENDING"

    invoke-virtual {v14, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_207

    .line 1415
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1416
    if-eqz v0, :cond_205

    const-string v9, "DOWNLOADING"

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_205

    .line 1417
    const-string v2, "processed"

    const/4 v9, 0x0

    invoke-virtual {v0, v2, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 1418
    const-string v13, "total"

    invoke-virtual {v0, v13, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 1419
    if-lez v0, :cond_1fe

    .line 1420
    const/16 v13, 0x64

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v0

    invoke-static {v13, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1ff

    :cond_1fe
    const/4 v2, 0x0

    .line 1421
    :goto_1ff
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->postProgress(Ljava/lang/String;IZ)V
    invoke-static {v0, v6, v2, v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V

    goto :goto_208

    .line 1416
    :cond_205
    const/4 v9, 0x0

    goto :goto_208

    .line 1414
    :cond_207
    const/4 v9, 0x0

    .line 1425
    :goto_208
    const-wide/16 v13, 0x258

    :try_start_20a
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_20d
    .catchall {:try_start_20a .. :try_end_20d} :catchall_20e

    .line 1427
    goto :goto_20f

    .line 1426
    :catchall_20e
    move-exception v0

    .line 1428
    :goto_20f
    move-wide/from16 v13, v17

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v9, 0x1

    goto/16 :goto_dc

    .line 1370
    :cond_216
    const/4 v9, 0x0

    goto :goto_219

    .line 1369
    :cond_218
    const/4 v9, 0x0

    .line 1429
    :goto_219
    const/4 v2, 0x0

    :goto_21a
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v5, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;
    invoke-static {v0, v5}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1430
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_2c0

    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_2c0

    iget v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$gen:I

    iget-object v5, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I
    invoke-static {v5}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v5

    if-eq v0, v5, :cond_23c

    goto/16 :goto_2c0

    .line 1434
    :cond_23c
    if-eqz v2, :cond_29b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_29b

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_29b

    .line 1435
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v5, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$fMangaTitle:Ljava/lang/String;

    .line 1436
    invoke-static {v5, v7, v2}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1435
    invoke-static {v0, v5, v10}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 1438
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$fMangaTitle:Ljava/lang/String;

    invoke-static {v0, v2, v7}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1439
    if-eqz v0, :cond_27e

    .line 1440
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v10

    invoke-static {v0, v10, v11}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 1441
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$fMangaTitle:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveLibraryAndCover(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3400(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1444
    :cond_27e
    const/4 v2, 0x1

    :try_start_27f
    invoke-virtual {v4, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_282
    .catchall {:try_start_27f .. :try_end_282} :catchall_283

    .line 1446
    goto :goto_284

    .line 1445
    :catchall_283
    move-exception v0

    .line 1447
    :goto_284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloaded chapter "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1448
    goto :goto_2b1

    .line 1449
    :cond_29b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "download failed for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1451
    :goto_2b1
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$3;

    invoke-direct {v2, v1, v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$3;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2dc

    .line 1431
    :cond_2c0
    :goto_2c0
    invoke-static {v10}, Lde/telekom/epub/ui/manga/RakuClient;->cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1432
    goto :goto_2e1

    .line 1356
    :cond_2c4
    const/4 v9, 0x0

    .line 1357
    :goto_2c5
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$2;

    invoke-direct {v2, v1, v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$2;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1363
    goto :goto_2dc

    .line 1335
    :cond_2d4
    const/4 v9, 0x0

    .line 1338
    :goto_2d5
    const/4 v2, 0x1

    :try_start_2d6
    invoke-virtual {v4, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_2d9
    .catchall {:try_start_2d6 .. :try_end_2d9} :catchall_2da

    .line 1340
    goto :goto_2dc

    .line 1339
    :catchall_2da
    move-exception v0

    .line 1341
    nop

    .line 1328
    :goto_2dc
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto/16 :goto_4

    .line 1461
    :cond_2e1
    :goto_2e1
    iget-object v0, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;

    invoke-direct {v2, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1473
    return-void
.end method
