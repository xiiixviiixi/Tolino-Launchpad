.class Lde/telekom/epub/ui/manga/MangaReaderActivity$28;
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

.field final synthetic val$fail:Ljava/lang/String;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1607
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->val$fail:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1610
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_2c

    .line 1611
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1612
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, -0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1613
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->val$fail:Ljava/lang/String;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1614
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 1615
    return-void

    .line 1610
    :cond_2c
    :goto_2c
    return-void
.end method
