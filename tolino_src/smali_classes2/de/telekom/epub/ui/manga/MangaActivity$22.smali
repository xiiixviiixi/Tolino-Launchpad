.class Lde/telekom/epub/ui/manga/MangaActivity$22;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->confirmDeleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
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

    .line 849
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$22;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 852
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$22;->val$series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->deleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    .line 853
    return-void
.end method
