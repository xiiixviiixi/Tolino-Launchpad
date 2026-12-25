.class Lde/telekom/epub/ui/manga/MangaDetailActivity$56;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedVolumes(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

.field final synthetic val$targets:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1889
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$targets:Ljava/util/ArrayList;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1892
    nop

    .line 1893
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$targets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 1894
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$targets:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1895
    if-eqz v2, :cond_25

    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v3, :cond_25

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$ctx:Landroid/content/Context;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaStore;->deleteVolume(Landroid/content/Context;Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1896
    add-int/lit8 v1, v1, 0x1

    .line 1893
    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1899
    :cond_28
    nop

    .line 1900
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete selected volumes="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->val$targets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1901
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$56$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$56;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1915
    return-void
.end method
