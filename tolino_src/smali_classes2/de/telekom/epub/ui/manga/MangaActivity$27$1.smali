.class Lde/telekom/epub/ui/manga/MangaActivity$27$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity$27;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaActivity$27;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity$27;)V
    .registers 2

    .line 918
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$27$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 921
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$27$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$27;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$27$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$27;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1d

    .line 922
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$27$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$27;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->scan()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2800(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 923
    return-void

    .line 921
    :cond_1d
    :goto_1d
    return-void
.end method
