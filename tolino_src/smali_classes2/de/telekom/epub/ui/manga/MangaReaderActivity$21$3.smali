.class Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;

.field final synthetic val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field final synthetic val$page0:I

.field final synthetic val$pages:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$21;Landroid/graphics/Bitmap;Lde/telekom/epub/ui/manga/MangaPages$Archive;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 953
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$bmp:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iput p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$pages:I

    iput p5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$page0:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 956
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 957
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 958
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 959
    return-void

    .line 961
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$opened:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 962
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$pages:I

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4202(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 963
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$page0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 964
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$page0:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$bmp:Landroid/graphics/Bitmap;

    const/4 v3, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILandroid/graphics/Bitmap;Z)V

    .line 965
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->resetNextChapterState()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 966
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$3;->val$page0:I

    add-int/2addr v1, v3

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4600(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    .line 967
    return-void
.end method
