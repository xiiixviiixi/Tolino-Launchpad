.class Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$23;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1155
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1158
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, -0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4802(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1159
    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->val$bmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1b

    return-void

    .line 1160
    :cond_1b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_62

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_30

    goto :goto_62

    .line 1164
    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5c

    .line 1165
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_61

    .line 1167
    :cond_5c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1169
    :goto_61
    return-void

    .line 1161
    :cond_62
    :goto_62
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1162
    return-void
.end method
