.class Lde/telekom/epub/ui/manga/MangaActivity$17$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity$17;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 739
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 742
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_4a

    .line 743
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$17;->val$cover:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    return-void

    .line 744
    :cond_2a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->val$cover:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 745
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 746
    :cond_42
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->scheduleCoverRefresh()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 747
    return-void

    .line 742
    :cond_4a
    :goto_4a
    return-void
.end method
