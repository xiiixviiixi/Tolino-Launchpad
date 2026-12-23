.class Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$19;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 848
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 851
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->val$page:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 852
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->val$epoch:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v2

    if-eq v1, v2, :cond_31

    .line 853
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 854
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 855
    :cond_30
    return-void

    .line 857
    :cond_31
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 858
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 859
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_55

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 860
    :cond_55
    return-void

    .line 862
    :cond_56
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    if-nez v1, :cond_66

    .line 863
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 864
    return-void

    .line 866
    :cond_66
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->val$page:I

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v4

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z
    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3500(Lde/telekom/epub/ui/manga/MangaReaderActivity;III)Z

    move-result v1

    if-eqz v1, :cond_c7

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    .line 867
    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_93

    goto :goto_c7

    .line 872
    :cond_93
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 873
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 874
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaReaderView;

    move-result-object v0

    if-eqz v0, :cond_c6

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaReaderView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->val$page:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->addStripPage(ILandroid/graphics/Bitmap;)V

    .line 875
    :cond_c6
    return-void

    .line 868
    :cond_c7
    :goto_c7
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 869
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_df

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 870
    :cond_df
    return-void
.end method
