.class Lde/telekom/epub/ui/manga/MangaDetailActivity$6;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->val$ctx:Landroid/content/Context;

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 229
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v0

    .line 230
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$6;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 238
    return-void
.end method
