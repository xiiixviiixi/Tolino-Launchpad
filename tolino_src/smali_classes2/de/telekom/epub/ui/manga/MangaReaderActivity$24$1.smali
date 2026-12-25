.class Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

.field final synthetic val$ok:Z

.field final synthetic val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$24;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1290
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1293
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_126

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_126

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_126

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    .line 1294
    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$currentFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto/16 :goto_126

    .line 1295
    :cond_3e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5102(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1296
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v2, 0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1297
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    const/4 v3, 0x0

    if-eqz v0, :cond_ca

    .line 1298
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaTitle:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1299
    if-eqz v0, :cond_7b

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_7b

    .line 1300
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;
    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5302(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;)Ljava/io/File;

    .line 1301
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1302
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5502(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    goto :goto_c9

    .line 1303
    :cond_7b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_b2

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_b2

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    .line 1304
    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaNextChapter;->matchesOnlineChapter(Ljava/io/File;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 1305
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1306
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5502(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    goto :goto_c9

    .line 1309
    :cond_b2
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5302(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;)Ljava/io/File;

    .line 1310
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1311
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5502(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1313
    :goto_c9
    goto :goto_db

    .line 1314
    :cond_ca
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1315
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$ok:Z

    xor-int/2addr v2, v3

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5502(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1317
    :goto_db
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$result:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    if-nez v0, :cond_ea

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->val$ok:Z

    if-nez v0, :cond_ea

    const-string v0, "TOLINO_MANGA"

    const-string v2, "next online lookup unavailable"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1318
    :cond_ea
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 1319
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    move-result-object v0

    if-eqz v0, :cond_114

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_114

    .line 1320
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1321
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->startNextDownload()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    goto :goto_125

    .line 1322
    :cond_114
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    move-result-object v0

    if-nez v0, :cond_125

    .line 1323
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1325
    :cond_125
    :goto_125
    return-void

    .line 1294
    :cond_126
    :goto_126
    return-void
.end method
