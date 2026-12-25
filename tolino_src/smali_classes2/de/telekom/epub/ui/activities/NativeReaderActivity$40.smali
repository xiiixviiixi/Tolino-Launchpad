.class Lde/telekom/epub/ui/activities/NativeReaderActivity$40;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$fraction:F

.field final synthetic val$gen:I

.field final synthetic val$reopen:Z

.field final synthetic val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

.field final synthetic val$t0:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ZLde/telekom/epub/ui/activities/NativeReaderActivity$Style;FJI)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2853
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$reopen:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iput p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$fraction:F

    iput-wide p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$t0:J

    iput p7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 22

    .line 2857
    move-object/from16 v1, p0

    const-string v2, "TOLINO_NATIVE"

    :try_start_4
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 2859
    :cond_d
    iget-boolean v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$reopen:Z

    if-eqz v0, :cond_68

    .line 2860
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v3

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v5, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v6, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v7, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v8, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v9, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v10, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v11, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v12, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v13, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v14, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v15, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;
    :try_end_4d
    .catchall {:try_start_4 .. :try_end_4d} :catchall_228

    move-object/from16 v20, v2

    :try_start_4f
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    move/from16 v17, v2

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    move/from16 v18, v2

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    move-object/from16 v16, v0

    move/from16 v19, v2

    invoke-virtual/range {v3 .. v19}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v0

    goto :goto_a8

    .line 2865
    :cond_68
    move-object/from16 v20, v2

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v2

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v3, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v5, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v6, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v7, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v8, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v9, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v10, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v11, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v12, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v13, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v14, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v15, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    invoke-virtual/range {v2 .. v15}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->applySettings(Ljava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v0

    .line 2869
    :goto_a8
    if-lez v0, :cond_21a

    .line 2870
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v2

    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setGamma(I)Z

    .line 2871
    iget v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$fraction:F

    int-to-float v3, v0

    mul-float v2, v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 2872
    if-gez v2, :cond_c7

    const/4 v2, 0x0

    .line 2873
    :cond_c7
    if-lt v2, v0, :cond_cb

    add-int/lit8 v2, v0, -0x1

    .line 2874
    :cond_cb
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->batteryState(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setBatteryState(I)V

    .line 2875
    const/4 v3, 0x0

    if-nez v2, :cond_f0

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCoverBitmap(II)Landroid/graphics/Bitmap;
    invoke-static {v4, v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$800(Lde/telekom/epub/ui/activities/NativeReaderActivity;II)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_f1

    :cond_f0
    move-object v4, v3

    .line 2876
    :goto_f1
    if-eqz v4, :cond_f5

    move-object v5, v3

    goto :goto_ff

    :cond_f5
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v5

    invoke-virtual {v5, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->renderPage(I)[B

    move-result-object v5

    .line 2877
    :goto_ff
    new-instance v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    invoke-direct {v6, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$1;)V

    .line 2878
    iput-object v5, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    .line 2879
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iput-object v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 2880
    if-eqz v4, :cond_113

    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_121

    :cond_113
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget-object v7, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v7, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->toBitmap([BII)Landroid/graphics/Bitmap;
    invoke-static {v3, v5, v4, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1100(Lde/telekom/epub/ui/activities/NativeReaderActivity;[BII)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_121
    iput-object v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    .line 2881
    iput v2, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    .line 2882
    iput v0, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    .line 2883
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->getToc()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->toc:Ljava/lang/String;

    .line 2884
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iput v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    .line 2885
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iput v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    .line 2886
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v7, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$t0:J

    sub-long/2addr v3, v7

    iput-wide v3, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    .line 2887
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "settings applied reopen="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$reopen:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " size="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " face="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " px="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " line="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " align="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " pages="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " target="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hyph="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " indent="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " para="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " embedded="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_20d
    .catchall {:try_start_4f .. :try_end_20d} :catchall_224

    move-object/from16 v2, v20

    :try_start_20f
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2893
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postSettings(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    invoke-static {v0, v6, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    .line 2897
    goto :goto_24c

    .line 2869
    :cond_21a
    move-object/from16 v2, v20

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "document has no pages after settings change"

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_224
    .catchall {:try_start_20f .. :try_end_224} :catchall_228

    .line 2894
    :catchall_224
    move-exception v0

    move-object/from16 v2, v20

    goto :goto_229

    :catchall_228
    move-exception v0

    .line 2895
    :goto_229
    const-string v3, "apply settings failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2896
    iget-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Font settings failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postError(Ljava/lang/String;I)V
    invoke-static {v2, v0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    .line 2898
    :goto_24c
    return-void
.end method
