.class Lde/telekom/epub/ui/manga/RakuDetailActivity$25;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->toggleLibrary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$adding:Z

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ZLandroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1234
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$adding:Z

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$app:Landroid/content/Context;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 1238
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$adding:Z

    const-string v1, "TOLINO_RAKU"

    if-eqz v0, :cond_5a

    .line 1239
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;
    invoke-static {v5}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v2, v3, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->saveLibraryEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1240
    if-eqz v0, :cond_29

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$title:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveCoverForDownload(Ljava/lang/String;)V
    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1241
    :cond_29
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/RakuClient;->addToLibrary(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v2

    .line 1242
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v3

    if-nez v3, :cond_59

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "online library add failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1243
    :cond_59
    goto :goto_c0

    .line 1244
    :cond_5a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->findLibraryDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1245
    if-nez v0, :cond_74

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$title:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1246
    :cond_74
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_7c

    .line 1247
    const/4 v0, 0x0

    goto :goto_90

    .line 1248
    :cond_7c
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_8f

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    if-eqz v2, :cond_8f

    .line 1249
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$app:Landroid/content/Context;

    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/MangaStore;->removeLibraryEntryByDir(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    goto :goto_90

    .line 1251
    :cond_8f
    const/4 v0, 0x1

    .line 1253
    :goto_90
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/RakuClient;->removeFromLibrary(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v2

    .line 1254
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v3

    if-nez v3, :cond_c0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "online library remove failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1256
    :cond_c0
    :goto_c0
    nop

    .line 1257
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$25;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1274
    return-void
.end method
