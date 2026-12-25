.class Lde/telekom/epub/ui/manga/MangaReaderActivity$30;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->switchToChapter(Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$finishOld:Z

.field final synthetic val$nextFile:Ljava/io/File;

.field final synthetic val$oldArchive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field final synthetic val$oldFile:Ljava/io/File;

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;ZLandroid/content/Context;Ljava/io/File;ILjava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1708
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$oldArchive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$finishOld:Z

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$app:Landroid/content/Context;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$oldFile:Ljava/io/File;

    iput p6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$request:I

    iput-object p7, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$nextFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1711
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$oldArchive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-eqz v0, :cond_9

    .line 1713
    :try_start_4
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 1715
    goto :goto_9

    .line 1714
    :catchall_8
    move-exception v0

    .line 1717
    :cond_9
    :goto_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$finishOld:Z

    if-eqz v0, :cond_35

    .line 1719
    :try_start_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$oldFile:Ljava/io/File;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListSync;->onChapterCompleted(Landroid/content/Context;Ljava/io/File;)V

    .line 1720
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$oldFile:Ljava/io/File;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->handleAutoDelete(Landroid/content/Context;Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_1c

    .line 1723
    goto :goto_35

    .line 1721
    :catchall_1c
    move-exception v0

    .line 1722
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chapter completion failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1725
    :cond_35
    :goto_35
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_95

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_48

    goto :goto_95

    .line 1726
    :cond_48
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$nextFile:Ljava/io/File;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object v0

    .line 1727
    if-nez v0, :cond_5f

    .line 1728
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$30;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1736
    return-void

    .line 1738
    :cond_5f
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pageCount()I

    move-result v1

    .line 1739
    if-lez v1, :cond_71

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_72

    :cond_71
    const/4 v2, 0x0

    .line 1740
    :goto_72
    if-nez v2, :cond_86

    .line 1741
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1742
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$30;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1750
    return-void

    .line 1752
    :cond_86
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;

    invoke-direct {v4, p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$3;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$30;Landroid/graphics/Bitmap;Lde/telekom/epub/ui/manga/MangaPages$Archive;I)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1771
    return-void

    .line 1725
    :cond_95
    :goto_95
    return-void
.end method
