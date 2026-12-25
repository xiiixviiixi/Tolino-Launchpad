.class Lde/telekom/epub/ui/manga/MangaDetailActivity$25;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListSync$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindSeries()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1133
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Z)V
    .registers 3

    .line 1136
    if-nez p1, :cond_3

    return-void

    .line 1137
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$25;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1146
    return-void
.end method
