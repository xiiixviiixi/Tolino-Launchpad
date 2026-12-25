.class Lde/telekom/epub/ui/manga/MangaActivity$18;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->showSeriesMenu(Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V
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

    .line 782
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$18;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 785
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 786
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$18;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->confirmRemoveFromLibrary(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    .line 787
    return-void
.end method
