.class Lde/telekom/epub/ui/activities/NativeReaderActivity$43;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->rerenderCurrentPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$page0:I

.field final synthetic val$t0:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IJI)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3043
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$page0:I

    iput-wide p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$t0:J

    iput p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 3046
    const-string v0, "TOLINO_NATIVE"

    :try_start_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v1

    if-nez v1, :cond_b

    return-void

    .line 3047
    :cond_b
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setGamma(I)Z

    .line 3048
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->batteryState(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setBatteryState(I)V

    .line 3049
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$page0:I

    const/4 v2, 0x0

    if-nez v1, :cond_43

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v4

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCoverBitmap(II)Landroid/graphics/Bitmap;
    invoke-static {v1, v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$800(Lde/telekom/epub/ui/activities/NativeReaderActivity;II)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_44

    :cond_43
    move-object v1, v2

    .line 3050
    :goto_44
    if-eqz v1, :cond_48

    move-object v3, v2

    goto :goto_54

    :cond_48
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v3

    iget v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$page0:I

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->renderPage(I)[B

    move-result-object v3

    .line 3051
    :goto_54
    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    invoke-direct {v4, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$1;)V

    .line 3052
    iput-object v3, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    .line 3053
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v2

    iput-object v2, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 3054
    if-eqz v1, :cond_6c

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    invoke-static {v2, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_7c

    :cond_6c
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v5

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->toBitmap([BII)Landroid/graphics/Bitmap;
    invoke-static {v1, v3, v2, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1100(Lde/telekom/epub/ui/activities/NativeReaderActivity;[BII)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_7c
    iput-object v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    .line 3055
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$page0:I

    iput v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    .line 3056
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    iput v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    .line 3057
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    iput v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    .line 3058
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    iput v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    .line 3059
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$t0:J

    sub-long/2addr v1, v5

    iput-wide v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    .line 3060
    const/4 v1, 0x1

    iput-boolean v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->fullRefreshAfter:Z

    .line 3061
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "look refresh renderMs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3062
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postRender(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    invoke-static {v1, v4, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    :try_end_c5
    .catchall {:try_start_2 .. :try_end_c5} :catchall_c6

    .line 3065
    goto :goto_cc

    .line 3063
    :catchall_c6
    move-exception v1

    .line 3064
    const-string v2, "rerender failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3066
    :goto_cc
    return-void
.end method
