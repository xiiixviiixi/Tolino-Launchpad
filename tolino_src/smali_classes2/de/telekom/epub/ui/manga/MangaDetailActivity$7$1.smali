.class Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$7;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 305
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_48

    .line 309
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 310
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 311
    return-void

    .line 313
    :cond_2f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 315
    :cond_47
    return-void

    .line 308
    :cond_48
    :goto_48
    return-void
.end method
