.class Lde/telekom/epub/ui/manga/MangaDetailActivity$50;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->removeFromLibrary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$info:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

.field final synthetic val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1777
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$info:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1780
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->removeLibraryEntry(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    move-result v0

    .line 1781
    if-eqz v0, :cond_1f

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$info:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    if-eqz v1, :cond_1f

    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1782
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$info:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$info:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->removeFromLibrary(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1784
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove library "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ok="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_MANGA"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1785
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$50$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$50$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$50;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1793
    return-void
.end method
