.class Lde/telekom/epub/ui/activities/NativeReaderActivity$41;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->postSettings(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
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
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2903
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2906
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_f2

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_14

    goto/16 :goto_f2

    .line 2907
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2908
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$702(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2909
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2910
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1702(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2911
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2402(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 2912
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->toc:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->parseToc(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1802(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/util/List;)Ljava/util/List;

    .line 2913
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2200(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    move-result v1

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2102(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2914
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2302(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 2915
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 2916
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->hideLoading()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2917
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_9b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    if-nez v4, :cond_8f

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    if-nez v4, :cond_8f

    const/4 v1, 0x1

    :cond_8f
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    add-int/2addr v4, v2

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    invoke-virtual {v0, v3, v1, v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderView;->setPage(Landroid/graphics/Bitmap;ZII)V

    .line 2918
    :cond_9b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    invoke-static {v0, v1, v3, v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->noteOpenedPage(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;II[B)V

    .line 2919
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveLastStyle(Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V

    .line 2920
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page after settings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NATIVE"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2921
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChromeAndMenu()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2922
    return-void

    .line 2906
    :cond_f2
    :goto_f2
    return-void
.end method
