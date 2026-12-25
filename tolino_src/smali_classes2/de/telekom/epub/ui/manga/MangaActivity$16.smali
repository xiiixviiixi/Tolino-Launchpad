.class Lde/telekom/epub/ui/manga/MangaActivity$16;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->bindCard(Landroid/view/View;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;

.field final synthetic val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 719
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$16;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .line 722
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$16;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->showSeriesMenu(Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V
    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V

    .line 723
    const/4 p1, 0x1

    return p1
.end method
