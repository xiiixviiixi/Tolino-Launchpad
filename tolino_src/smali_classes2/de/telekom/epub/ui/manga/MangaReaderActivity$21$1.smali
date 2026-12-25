.class Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$21;)V
    .registers 2

    .line 929
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 932
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot open this volume.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V

    .line 933
    :cond_30
    return-void
.end method
