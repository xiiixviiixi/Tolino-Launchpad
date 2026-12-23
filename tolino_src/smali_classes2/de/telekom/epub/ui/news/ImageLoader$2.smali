.class Lde/telekom/epub/ui/news/ImageLoader$2;
.super Ljava/lang/Object;
.source "ImageLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/ImageLoader;->load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$targetWidth:I

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Landroid/widget/ImageView;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$url:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$targetWidth:I

    iput-object p4, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 64
    nop

    .line 66
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$url:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$targetWidth:I

    # invokes: Lde/telekom/epub/ui/news/ImageLoader;->loadBitmap(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/news/ImageLoader;->access$000(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    .line 69
    goto :goto_32

    .line 67
    :catchall_c
    move-exception v0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "image failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 70
    :goto_32
    if-nez v0, :cond_35

    return-void

    .line 71
    :cond_35
    # getter for: Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;
    invoke-static {}, Lde/telekom/epub/ui/news/ImageLoader;->access$100()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    nop

    .line 73
    # getter for: Lde/telekom/epub/ui/news/ImageLoader;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/news/ImageLoader;->access$200()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/news/ImageLoader$2$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/news/ImageLoader$2$1;-><init>(Lde/telekom/epub/ui/news/ImageLoader$2;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 80
    return-void
.end method
