.class Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;

.field final synthetic val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field final synthetic val$pages:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$30;Landroid/graphics/Bitmap;Lde/telekom/epub/ui/manga/MangaPages$Archive;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1752
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$bmp:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iput p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$pages:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1755
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_6f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_6f

    .line 1760
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$nextFile:Ljava/io/File;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4002(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;)Ljava/io/File;

    .line 1761
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1762
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$pages:I

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4202(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1763
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6802(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1764
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1765
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$bmp:Landroid/graphics/Bitmap;

    const/4 v3, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILandroid/graphics/Bitmap;Z)V

    .line 1766
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4600(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    .line 1767
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1768
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->resetNextChapterState()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 1769
    return-void

    .line 1756
    :cond_6f
    :goto_6f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1757
    :cond_7c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1758
    return-void
.end method
