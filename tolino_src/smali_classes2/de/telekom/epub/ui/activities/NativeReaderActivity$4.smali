.class Lde/telekom/epub/ui/activities/NativeReaderActivity$4;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->postOpened(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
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

    .line 660
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 663
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_196

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_14

    goto/16 :goto_196

    .line 664
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->w:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$502(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 665
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->h:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 666
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1502(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 667
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 668
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->toc:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->parseToc(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1800(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1702(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/util/List;)Ljava/util/List;

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1902(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z

    .line 670
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I
    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2100(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    move-result v2

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I
    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2002(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 671
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v2, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I
    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2202(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 672
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    invoke-static {v0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2302(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    .line 673
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 674
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    if-nez v4, :cond_90

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    if-nez v4, :cond_90

    const/4 v4, 0x1

    goto :goto_91

    :cond_90
    const/4 v4, 0x0

    :goto_91
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    add-int/2addr v5, v1

    iget-object v6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    invoke-virtual {v0, v3, v4, v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderView;->setPage(Landroid/graphics/Bitmap;ZII)V

    .line 675
    :cond_9d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->pages:I

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v5, v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    iget-object v6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v6, v6, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->rgba:[B

    invoke-static {v0, v3, v4, v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->noteOpenedPage(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;II[B)V

    .line 676
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveLastStyle(Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    invoke-static {v0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "opened TOC entries="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 678
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e7

    const-string v3, ""

    goto :goto_124

    :cond_e7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " first="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "@"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_124
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " view="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 679
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v3

    if-nez v3, :cond_138

    const/4 v3, 0x0

    goto :goto_142

    :cond_138
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NativeReaderView;->getWidth()I

    move-result v3

    :goto_142
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 680
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v3

    if-nez v3, :cond_155

    goto :goto_15f

    :cond_155
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/NativeReaderView;->getHeight()I

    move-result v2

    :goto_15f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 677
    const-string v2, "TOLINO_NATIVE"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->val$r:Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;->page0:I

    if-lez v0, :cond_178

    .line 682
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChromeAndMenu()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    goto :goto_18b

    .line 684
    :cond_178
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->onPageChanged(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 685
    :try_start_17d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChapterPosition()V
    :try_end_182
    .catchall {:try_start_17d .. :try_end_182} :catchall_183

    goto :goto_184

    :catchall_183
    move-exception v0

    .line 686
    :goto_184
    :try_start_184
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setBookmarkForDeliverable()V
    :try_end_189
    .catchall {:try_start_184 .. :try_end_189} :catchall_18a

    goto :goto_18b

    :catchall_18a
    move-exception v0

    .line 688
    :goto_18b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncLastReadToLibrary(Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 690
    return-void

    .line 663
    :cond_196
    :goto_196
    return-void
.end method
