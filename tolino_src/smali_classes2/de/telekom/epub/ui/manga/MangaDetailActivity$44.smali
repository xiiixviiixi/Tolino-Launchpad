.class Lde/telekom/epub/ui/manga/MangaDetailActivity$44;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadSourceCover()V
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

    .line 1658
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1661
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->coverUrlForSeries(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/lang/String;

    move-result-object v0

    .line 1662
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1c

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1663
    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/manga/MangaStore;->downloadOriginalCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 1664
    :goto_1d
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;

    invoke-direct {v3, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$44;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1685
    return-void
.end method
