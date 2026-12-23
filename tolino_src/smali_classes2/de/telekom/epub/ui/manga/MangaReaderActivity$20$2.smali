.class Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$20;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$20;)V
    .registers 2

    .line 908
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 911
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const-string v1, "Cannot decode the pages of this volume."

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V

    .line 912
    :cond_13
    return-void
.end method
