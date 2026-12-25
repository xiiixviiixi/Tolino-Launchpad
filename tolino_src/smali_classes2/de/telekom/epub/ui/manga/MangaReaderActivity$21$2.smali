.class Lde/telekom/epub/ui/manga/MangaReaderActivity$21$2;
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

    .line 945
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 948
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const-string v1, "Cannot decode the pages of this volume."

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V

    .line 949
    :cond_13
    return-void
.end method
