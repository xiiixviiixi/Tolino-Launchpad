.class Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$22;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1114
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1117
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_75

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_75

    .line 1121
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_44

    .line 1122
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot decode page "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V

    .line 1123
    return-void

    .line 1125
    :cond_44
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1126
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILandroid/graphics/Bitmap;Z)V

    .line 1127
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    add-int/lit8 v1, v1, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4600(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    .line 1128
    return-void

    .line 1118
    :cond_75
    :goto_75
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_94

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    iget v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v0, v1, :cond_94

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1119
    :cond_94
    return-void
.end method
