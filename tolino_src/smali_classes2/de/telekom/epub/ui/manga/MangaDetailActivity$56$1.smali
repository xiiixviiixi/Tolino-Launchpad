.class Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$56;)V
    .registers 2

    .line 1901
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1904
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_56

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_56

    .line 1905
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$102(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 1906
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1907
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1908
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v0, :cond_4e

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4e

    .line 1909
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->finish()V

    .line 1910
    return-void

    .line 1912
    :cond_4e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1913
    return-void

    .line 1904
    :cond_56
    :goto_56
    return-void
.end method
