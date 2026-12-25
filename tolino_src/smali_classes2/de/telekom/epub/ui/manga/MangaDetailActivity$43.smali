.class Lde/telekom/epub/ui/manga/MangaDetailActivity$43;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListSync$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->refreshAniListMetadata()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 1629
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Z)V
    .registers 4

    .line 1632
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$43;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1649
    return-void
.end method
