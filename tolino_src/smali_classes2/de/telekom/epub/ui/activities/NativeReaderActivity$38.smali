.class Lde/telekom/epub/ui/activities/NativeReaderActivity$38;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$p:I

.field final synthetic val$t0:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IJI)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2650
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$p:I

    iput-wide p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$t0:J

    iput p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2654
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 2655
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->batteryState(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setBatteryState(I)V

    .line 2656
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$p:I

    const/4 v1, 0x0

    if-nez v0, :cond_32

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v3

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCoverBitmap(II)Landroid/graphics/Bitmap;
    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$800(Lde/telekom/epub/ui/activities/NativeReaderActivity;II)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_33

    :cond_32
    move-object v0, v1

    .line 2657
    :goto_33
    if-eqz v0, :cond_37

    move-object v2, v1

    goto :goto_43

    :cond_37
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v2

    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$p:I

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->renderPage(I)[B

    move-result-object v2

    .line 2658
    :goto_43
    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    invoke-direct {v3, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$1;)V

    .line 2659
    iput-object v2, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    .line 2660
    if-eqz v0, :cond_53

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_63

    :cond_53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v4

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->toBitmap([BII)Landroid/graphics/Bitmap;
    invoke-static {v0, v2, v1, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1100(Lde/telekom/epub/ui/activities/NativeReaderActivity;[BII)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_63
    iput-object v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    .line 2661
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$p:I

    iput v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    .line 2662
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    iput v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    .line 2663
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    iput v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    .line 2664
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    iput v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    .line 2665
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$t0:J

    sub-long/2addr v0, v4

    iput-wide v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    .line 2666
    const/4 v0, 0x1

    iput-boolean v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pageTurn:Z

    .line 2667
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postRender(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    invoke-static {v0, v3, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    :try_end_94
    .catchall {:try_start_0 .. :try_end_94} :catchall_95

    .line 2671
    goto :goto_bb

    .line 2668
    :catchall_95
    move-exception v0

    .line 2669
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "render failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2670
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Page render failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;->val$gen:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->postError(Ljava/lang/String;I)V
    invoke-static {v1, v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    .line 2672
    :goto_bb
    return-void
.end method
