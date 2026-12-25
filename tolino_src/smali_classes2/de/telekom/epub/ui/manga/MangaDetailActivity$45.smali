.class Lde/telekom/epub/ui/manga/MangaDetailActivity$45;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->removeCoverArt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1694
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1697
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->removeOriginalCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    move-result v0

    .line 1698
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$45$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$45$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$45;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1713
    return-void
.end method
