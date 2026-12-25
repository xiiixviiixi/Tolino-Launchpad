.class Lde/telekom/epub/ui/activities/NativeReaderActivity$39;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->postRender(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2677
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2680
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 2681
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2682
    :cond_2e
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_39

    return-void

    .line 2683
    :cond_39
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v0

    if-eqz v0, :cond_64

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    if-eqz v0, :cond_64

    .line 2684
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    invoke-static {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->noteOpenedPage(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;II[B)V

    .line 2686
    :cond_64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_94

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    if-nez v3, :cond_85

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    if-nez v3, :cond_85

    const/4 v3, 0x1

    goto :goto_86

    :cond_85
    const/4 v3, 0x0

    :goto_86
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    add-int/2addr v4, v1

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderView;->setPage(Landroid/graphics/Bitmap;ZII)V

    .line 2687
    :cond_94
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-boolean v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pageTurn:Z

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-boolean v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->fullRefreshAfter:Z

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->handlePageDisplay(IZZ)V
    invoke-static {v0, v2, v3, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8100(Lde/telekom/epub/ui/activities/NativeReaderActivity;IZZ)V

    .line 2688
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "page="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " renderMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-wide v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->renderMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NATIVE"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChromeAndMenu()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2690
    return-void
.end method
