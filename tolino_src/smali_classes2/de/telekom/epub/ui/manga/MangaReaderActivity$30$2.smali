.class Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$30;)V
    .registers 2

    .line 1742
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1745
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_44

    .line 1746
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1747
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot read the next chapter.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;->val$nextFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V

    .line 1748
    return-void

    .line 1745
    :cond_44
    :goto_44
    return-void
.end method
