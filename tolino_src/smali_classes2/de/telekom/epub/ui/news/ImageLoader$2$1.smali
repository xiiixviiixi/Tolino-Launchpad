.class Lde/telekom/epub/ui/news/ImageLoader$2$1;
.super Ljava/lang/Object;
.source "ImageLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/ImageLoader$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/ImageLoader$2;

.field final synthetic val$out:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/ImageLoader$2;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->this$0:Lde/telekom/epub/ui/news/ImageLoader$2;

    iput-object p2, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->val$out:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->this$0:Lde/telekom/epub/ui/news/ImageLoader$2;

    iget-object v0, v0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->this$0:Lde/telekom/epub/ui/news/ImageLoader$2;

    iget-object v1, v1, Lde/telekom/epub/ui/news/ImageLoader$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->this$0:Lde/telekom/epub/ui/news/ImageLoader$2;

    iget-object v0, v0, Lde/telekom/epub/ui/news/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/news/ImageLoader$2$1;->val$out:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 78
    :cond_1b
    return-void
.end method
