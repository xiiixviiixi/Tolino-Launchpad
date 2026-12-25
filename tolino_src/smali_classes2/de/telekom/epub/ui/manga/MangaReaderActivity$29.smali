.class Lde/telekom/epub/ui/manga/MangaReaderActivity$29;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->runNextDownload(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$imported:Ljava/io/File;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1634
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->val$imported:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1637
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_4f

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_4f

    .line 1638
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->val$imported:Ljava/io/File;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1639
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1640
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1641
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1642
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->val$imported:Ljava/io/File;

    const/4 v2, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->switchToChapter(Ljava/io/File;Z)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6500(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;Z)V

    goto :goto_4e

    .line 1644
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1645
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1646
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const-string v1, "Could not save the next episode"

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1647
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 1649
    :goto_4e
    return-void

    .line 1637
    :cond_4f
    :goto_4f
    return-void
.end method
