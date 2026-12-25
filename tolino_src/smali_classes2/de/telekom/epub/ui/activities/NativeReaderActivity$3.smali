.class Lde/telekom/epub/ui/activities/NativeReaderActivity$3;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 276
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 23

    .line 280
    move-object/from16 v1, p0

    const-string v2, "TOLINO_NATIVE"

    :try_start_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 281
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    .line 282
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 281
    invoke-static {v0, v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->acquire(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;

    move-result-object v0

    .line 283
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v6, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$302(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeEpubEngine;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    .line 284
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v5

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I
    invoke-static {v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setGamma(I)Z

    .line 285
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 286
    iget v7, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->pages:I

    .line 287
    if-lez v7, :cond_17c

    .line 288
    iget-object v8, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->restorePage(I)I
    invoke-static {v8, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$500(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    move-result v8

    .line 289
    if-nez v8, :cond_51

    iget-object v10, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v11

    iget-object v12, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v12

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCoverBitmap(II)Landroid/graphics/Bitmap;
    invoke-static {v10, v11, v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$800(Lde/telekom/epub/ui/activities/NativeReaderActivity;II)Landroid/graphics/Bitmap;

    move-result-object v10

    goto :goto_52

    :cond_51
    const/4 v10, 0x0

    .line 290
    :goto_52
    iget-object v11, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v11

    iget-object v12, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->batteryState(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v11, v12}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setBatteryState(I)V

    .line 291
    if-nez v10, :cond_7b

    iget-object v13, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preRgba:[B

    if-eqz v13, :cond_7b

    iget v13, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->prePage0:I

    if-ne v13, v8, :cond_7b

    iget v13, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->gamma:I

    iget-object v14, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    .line 292
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I
    invoke-static {v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v14

    if-ne v13, v14, :cond_7b

    const/4 v13, 0x1

    goto :goto_7c

    :cond_7b
    const/4 v13, 0x0

    .line 293
    :goto_7c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 294
    if-eqz v10, :cond_84

    const/4 v11, 0x0

    goto :goto_93

    :cond_84
    if-eqz v13, :cond_89

    iget-object v11, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preRgba:[B

    goto :goto_93

    :cond_89
    iget-object v11, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v11

    invoke-virtual {v11, v8}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->renderPage(I)[B

    move-result-object v11

    .line 295
    :goto_93
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    .line 296
    iget-object v12, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v12

    invoke-virtual {v12}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->getToc()Ljava/lang/String;

    move-result-object v12

    .line 297
    new-instance v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;
    :try_end_a3
    .catchall {:try_start_4 .. :try_end_a3} :catchall_184

    move-object/from16 v19, v2

    const/4 v2, 0x0

    :try_start_a6
    invoke-direct {v9, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$1;)V

    .line 298
    iput-object v11, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    .line 299
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iput-object v2, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 300
    if-eqz v10, :cond_bc

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    invoke-static {v2, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object/from16 v18, v10

    move-wide/from16 v20, v14

    goto :goto_d0

    :cond_bc
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    move-object/from16 v18, v10

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v10

    move-wide/from16 v20, v14

    iget-object v14, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v14

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->toBitmap([BII)Landroid/graphics/Bitmap;
    invoke-static {v2, v11, v10, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1100(Lde/telekom/epub/ui/activities/NativeReaderActivity;[BII)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_d0
    iput-object v2, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    .line 301
    iput v8, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    .line 302
    iput v7, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    .line 303
    iput-object v12, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->toc:Ljava/lang/String;

    .line 304
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    iput v2, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    .line 305
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    iput v2, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    .line 306
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    sub-long/2addr v10, v3

    iput-wide v10, v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    .line 307
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "open preloaded="

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preloaded:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " reusedPage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " openMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v3, v5, v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " gotoMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v14, v20, v5

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " renderMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v2, v16, v20

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pages="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " start="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    add-int/2addr v8, v2

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " cover="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v18, :cond_14e

    const/4 v11, 0x1

    goto :goto_14f

    :cond_14e
    const/4 v11, 0x0

    :goto_14f
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " perf="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    .line 312
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->getPerf()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_16b
    .catchall {:try_start_a6 .. :try_end_16b} :catchall_178

    .line 307
    move-object/from16 v2, v19

    :try_start_16d
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postOpened(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    invoke-static {v0, v9, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    .line 319
    goto :goto_1ae

    .line 314
    :catchall_178
    move-exception v0

    move-object/from16 v2, v19

    goto :goto_185

    .line 287
    :cond_17c
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "document has no pages"

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_184
    .catchall {:try_start_16d .. :try_end_184} :catchall_184

    .line 314
    :catchall_184
    move-exception v0

    .line 315
    :goto_185
    const-string v3, "open failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot open this book with the native engine.\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 317
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\nProtected (DRM) books are not supported by the native engine."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;->val$gen:I

    .line 316
    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postError(Ljava/lang/String;I)V
    invoke-static {v2, v0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    .line 320
    :goto_1ae
    return-void
.end method
