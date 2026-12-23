.class Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;
.super Ljava/lang/Object;
.source "NativeReaderPreloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preload(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$k:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$k:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 24

    .line 201
    move-object/from16 v1, p0

    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 202
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$app:Landroid/content/Context;

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ensureEngine(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0, v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$000(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v4

    .line 203
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->readGamma(Landroid/content/Context;)I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$300(Landroid/content/Context;)I

    move-result v5

    .line 204
    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setGamma(I)Z

    .line 205
    iget-object v7, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$path:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v8, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v9, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v10, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v11, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v12, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v13, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v14, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v15, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    move-object/from16 v16, v6

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    move/from16 v17, v6

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    move-object/from16 v18, v6

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    move/from16 v19, v6

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    move/from16 v20, v6

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$s:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    move/from16 v22, v6

    move/from16 v21, v20

    move/from16 v20, v19

    move-object/from16 v19, v18

    move/from16 v18, v17

    move-object/from16 v17, v16

    move-object v6, v4

    move/from16 v16, v0

    invoke-virtual/range {v6 .. v22}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v6

    .line 208
    if-lez v6, :cond_150

    .line 209
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7
    :try_end_7e
    .catchall {:try_start_2 .. :try_end_7e} :catchall_158

    .line 210
    nop

    .line 212
    const/4 v9, 0x0

    :try_start_80
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$app:Landroid/content/Context;

    const-string v10, "native_reader_progress"

    invoke-virtual {v0, v10, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 213
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$path:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":page"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v10, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_a1
    .catchall {:try_start_80 .. :try_end_a1} :catchall_a2

    .line 214
    goto :goto_a4

    :catchall_a2
    move-exception v0

    const/4 v0, 0x0

    .line 215
    :goto_a4
    if-gez v0, :cond_a7

    goto :goto_a8

    :cond_a7
    move v9, v0

    .line 216
    :goto_a8
    if-lt v9, v6, :cond_ac

    add-int/lit8 v9, v6, -0x1

    .line 217
    :cond_ac
    nop

    .line 218
    nop

    .line 220
    :try_start_ae
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->batteryState(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v4, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setBatteryState(I)V

    .line 221
    invoke-virtual {v4, v9}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->renderPage(I)[B

    move-result-object v0
    :try_end_bb
    .catchall {:try_start_ae .. :try_end_bb} :catchall_be

    .line 222
    nop

    .line 225
    move v10, v9

    goto :goto_c8

    .line 223
    :catchall_be
    move-exception v0

    .line 224
    :try_start_bf
    const-string v10, "TOLINO_NATIVE"

    const-string v11, "preload render failed"

    invoke-static {v10, v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    const/4 v10, -0x1

    .line 226
    :goto_c8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 227
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v13

    monitor-enter v13
    :try_end_d1
    .catchall {:try_start_bf .. :try_end_d1} :catchall_158

    .line 228
    :try_start_d1
    iget-object v14, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$k:Ljava/lang/String;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$400()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_df

    monitor-exit v13

    return-void

    .line 229
    :cond_df
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I
    invoke-static {v6}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$502(I)I

    .line 230
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I
    invoke-static {v10}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$602(I)I

    .line 231
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preGamma:I
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$702(I)I

    .line 232
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$802([B)[B

    .line 233
    const/4 v0, 0x2

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$902(I)I

    .line 234
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit v13
    :try_end_f7
    .catchall {:try_start_d1 .. :try_end_f7} :catchall_14d

    .line 236
    :try_start_f7
    const-string v0, "TOLINO_NATIVE"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "preloaded "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v10, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$path:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " pages="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " openMs="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sub-long v2, v7, v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " renderMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long/2addr v11, v7

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " perf="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 238
    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->getPerf()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 236
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14c
    .catchall {:try_start_f7 .. :try_end_14c} :catchall_158

    .line 248
    goto :goto_197

    .line 235
    :catchall_14d
    move-exception v0

    :try_start_14e
    monitor-exit v13
    :try_end_14f
    .catchall {:try_start_14e .. :try_end_14f} :catchall_14d

    :try_start_14f
    throw v0

    .line 208
    :cond_150
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "document has no pages"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_158
    .catchall {:try_start_14f .. :try_end_158} :catchall_158

    .line 239
    :catchall_158
    move-exception v0

    .line 240
    const-string v2, "TOLINO_NATIVE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "preload failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 241
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 242
    :try_start_178
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;->val$k:Ljava/lang/String;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$400()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_196

    .line 243
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->lastError:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$1002(Ljava/lang/String;)Ljava/lang/String;

    .line 244
    const/4 v0, 0x3

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$902(I)I

    .line 245
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 247
    :cond_196
    monitor-exit v2

    .line 249
    :goto_197
    return-void

    .line 247
    :catchall_198
    move-exception v0

    monitor-exit v2
    :try_end_19a
    .catchall {:try_start_178 .. :try_end_19a} :catchall_198

    throw v0
.end method
