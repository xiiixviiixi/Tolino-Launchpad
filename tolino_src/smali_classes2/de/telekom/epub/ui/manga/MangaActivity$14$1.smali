.class Lde/telekom/epub/ui/manga/MangaActivity$14$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity$14;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 650
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 653
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_5d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_5d

    .line 654
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$14;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":resume"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$14;->val$cover:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    return-void

    .line 655
    :cond_3d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->val$cover:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 656
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 657
    :cond_55
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->scheduleCoverRefresh()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 658
    return-void

    .line 653
    :cond_5d
    :goto_5d
    return-void
.end method
