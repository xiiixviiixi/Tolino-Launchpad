.class Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$53;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1841
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1844
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_3a

    .line 1845
    :cond_15
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->val$ok:Z

    if-eqz v0, :cond_32

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->finish()V

    goto :goto_39

    .line 1846
    :cond_32
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1847
    :goto_39
    return-void

    .line 1844
    :cond_3a
    :goto_3a
    return-void
.end method
