.class Lde/telekom/epub/ui/manga/MangaDetailActivity$7;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$ph:Landroid/widget/TextView;

.field final synthetic val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$view:Landroid/widget/ImageView;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ph:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->ensureCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->decodeCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 304
    :goto_14
    if-nez v0, :cond_17

    return-void

    .line 305
    :cond_17
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$7$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$7;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 317
    return-void
.end method
